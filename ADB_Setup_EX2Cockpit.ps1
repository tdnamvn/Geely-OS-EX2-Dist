param(
    [Parameter(Mandatory = $false)]
    [string]$CarIp = "",

    [string]$AppsDir = "",

    [switch]$EnableOverlay,

    [switch]$Restore
)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$pkg = "com.ex2cockpit.auto"
$apkName = "GeelyOS-EX2-v1.0.apk"
$apkUrl = "https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/GeelyOS-EX2-v1.0.apk"
$platformToolsUrl = "https://dl.google.com/android/repository/platform-tools-latest-windows.zip"
$usbPackUrl = "https://ex2.vn/download/goi-usb-kho-ung-dung-geely-ex2-v12.zip"

$apkPath = Join-Path $PSScriptRoot $apkName
$backupFile = Join-Path $PSScriptRoot "IHU629G_Settings_Backup.json"
$dumpFile = Join-Path $PSScriptRoot "IHU629G_ADB_Dump.txt"
$logFile = Join-Path $PSScriptRoot ("EX2_ADB_Audit_" + (Get-Date -Format "yyyyMMdd_HHmmss") + ".log")

function Log([string]$msg) {
    $line = "[$(Get-Date -Format 'HH:mm:ss')] $msg"
    Write-Host $line
    Add-Content -Path $logFile -Value $line -Encoding UTF8
}

function Get-HiddenMenuCode([datetime]$dt) {
    $m = $dt.Month + 10
    $d = $dt.Day.ToString("00")
    $h12 = $dt.Hour % 12
    if ($h12 -eq 0) { $h12 = 12 }
    $h = $h12.ToString("00")
    return "#*$m$d$h"
}

function Ensure-Adb {
    $cmd = Get-Command adb -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source
    if ($cmd) { return $cmd }

    $sdkAdb = Join-Path $env:LOCALAPPDATA "Android\Sdk\platform-tools\adb.exe"
    if (Test-Path $sdkAdb) { return $sdkAdb }

    $localAdb = Join-Path $PSScriptRoot "tools\platform-tools\adb.exe"
    if (Test-Path $localAdb) { return $localAdb }

    Write-Host "`n>>> May chua co ADB. Dang tu dong tai Android Platform Tools (~8 MB)..." -ForegroundColor Cyan
    $toolsDir = Join-Path $PSScriptRoot "tools"
    New-Item -ItemType Directory -Force -Path $toolsDir | Out-Null
    $zipPath = Join-Path $toolsDir "platform-tools.zip"
    Invoke-WebRequest -Uri $platformToolsUrl -OutFile $zipPath -UseBasicParsing
    Expand-Archive -Path $zipPath -DestinationPath $toolsDir -Force
    Remove-Item $zipPath -Force -ErrorAction SilentlyContinue
    if (-not (Test-Path $localAdb)) {
        throw "Khong giai nen duoc adb.exe tai $localAdb"
    }
    Log "Da tai san adb.exe tai $localAdb"
    return $localAdb
}

function Ensure-MainApk {
    if (Test-Path $apkPath) { return $apkPath }
    Write-Host "`n>>> Dang tu dong tai $apkName tu GitHub Release..." -ForegroundColor Cyan
    Invoke-WebRequest -Uri $apkUrl -OutFile $apkPath -UseBasicParsing
    if (-not (Test-Path $apkPath)) {
        throw "Tai $apkName that bai."
    }
    Log "Da tai $apkName ($([Math]::Round((Get-Item $apkPath).Length / 1MB, 2)) MB)"
    return $apkPath
}

function Find-CarIpOnNetwork {
    Write-Host "`n>>> Dang quet mang Wi-Fi / Hotspot tim xe dang mo cong ADB 5555..." -ForegroundColor Cyan
    $localIps = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue |
        Where-Object { $_.IPAddress -notmatch "^127\." -and $_.IPAddress -notmatch "^169\.254\." -and $_.PrefixOrigin -ne "WellKnown" } |
        Select-Object -ExpandProperty IPAddress -Unique

    $found = @()
    foreach ($lip in $localIps) {
        $parts = $lip.Split(".")
        if ($parts.Length -ne 4) { continue }
        $prefix = "$($parts[0]).$($parts[1]).$($parts[2])"
        Write-Host "  Quet dai mang $prefix.1 .. $prefix.254 ..." -ForegroundColor DarkGray

        $jobs = @()
        for ($i = 1; $i -le 254; $i++) {
            $ip = "$prefix.$i"
            if ($ip -eq $lip) { continue }
            $tcp = New-Object System.Net.Sockets.TcpClient
            $iar = $tcp.BeginConnect($ip, 5555, $null, $null)
            $jobs += [PSCustomObject]@{ Ip = $ip; Tcp = $tcp; Iar = $iar }
        }
        Start-Sleep -Milliseconds 650
        foreach ($j in $jobs) {
            try {
                if ($j.Tcp.Connected) {
                    $found += $j.Ip
                }
            } catch {}
            finally {
                try { $j.Tcp.Close() } catch {}
            }
        }
    }
    return $found | Select-Object -Unique
}

function Prepare-UsbPack {
    Write-Host "`n=== CHUAN BI USB MO KHOA ADB CHO GEELY EX2 ===" -ForegroundColor Cyan
    $usbDrives = Get-Volume | Where-Object { $_.DriveType -eq "Removable" -and $_.DriveLetter } | Sort-Object DriveLetter
    if (-not $usbDrives) {
        Write-Warning "Khong tim thay o USB nao dang cam vao may tinh. Hay cam USB vao roi thu lai!"
        return
    }
    Write-Host "Cac o USB dang cam:" -ForegroundColor Yellow
    foreach ($u in $usbDrives) {
        $gb = [Math]::Round($u.Size / 1GB, 1)
        Write-Host "  [$($u.DriveLetter):] $($u.FileSystemLabel) | $gb GB | Dinh dang: $($u.FileSystem)"
    }
    $letter = (Read-Host "Nhap chu cai o USB muon dung (vi du E)").Trim().TrimEnd(':').ToUpper()
    $targetVol = $usbDrives | Where-Object { $_.DriveLetter -eq $letter }
    if (-not $targetVol) {
        Write-Warning "Chu cai o USB khong hop le."
        return
    }

    if ($targetVol.FileSystem -ne "FAT32") {
        $gb = [Math]::Round($targetVol.Size / 1GB, 1)
        if ($gb -le 32) {
            $ans = Read-Host "USB dang la $($targetVol.FileSystem). Format sang FAT32 ngay (SE XOA HET DU LIEU TREN O $($letter):)? [Y/N]"
            if ($ans -match "^[Yy]") {
                Write-Host "Dang format $($letter): sang FAT32..." -ForegroundColor Cyan
                Format-Volume -DriveLetter $letter -FileSystem FAT32 -NewFileSystemLabel "GEELY_EX2" -Confirm:$false | Out-Null
            } else {
                Write-Warning "Hay format USB sang FAT32 truoc khi chep file."
                return
            }
        } else {
            Write-Warning "USB lon hon 32 GB ($gb GB) va dang la $($targetVol.FileSystem). Windows khong tu format FAT32 cho o >32GB duoc."
            Write-Host "Hay tai fat32format (guiformat) tai https://ridgecrop.co.uk/index.htm?guiformat.htm de format o $($letter): sang FAT32 truoc, roi chay lai muc [1]." -ForegroundColor Yellow
            return
        }
    }

    $localZip = Join-Path $PSScriptRoot "goi-usb-kho-ung-dung-geely-ex2-v12.zip"
    if (-not (Test-Path $localZip)) {
        Write-Host "Dang tai goi USB mo khoa ADB (~4 MB) tu ex2.vn..." -ForegroundColor Cyan
        Invoke-WebRequest -Uri $usbPackUrl -OutFile $localZip -UseBasicParsing -Headers @{"User-Agent"="Mozilla/5.0"}
    }

    $usbRoot = "${letter}:\"
    Write-Host "Dang giai nen goi cai dat vao goc USB $usbRoot ..." -ForegroundColor Cyan
    Expand-Archive -Path $localZip -DestinationPath $usbRoot -Force

    # Neu giai nen tao ra thu muc con goi-usb-kho-ung-dung-geely-ex2-v12 thi doi 3 thu muc con ra ngoai cung USB
    $nested = Join-Path $usbRoot "goi-usb-kho-ung-dung-geely-ex2-v12"
    if (Test-Path $nested) {
        Get-ChildItem $nested -Directory | ForEach-Object {
            $dest = Join-Path $usbRoot $_.Name
            if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
            Move-Item $_.FullName $usbRoot
        }
        Remove-Item -Recurse -Force $nested -ErrorAction SilentlyContinue
    }

    Write-Host "`n>>> DA CHUAN BI USB XONG! Kiem tra 3 thu muc ngoai cung o ${letter}:\ :" -ForegroundColor Green
    Get-ChildItem $usbRoot -Directory | Select-Object -ExpandProperty Name | ForEach-Object { Write-Host "  - $_" }

    $now = Get-Date
    Write-Host "`n>>> MA MO MENU AN TREN XE LUC NAY:  $(Get-HiddenMenuCode $now)" -ForegroundColor Cyan
    Write-Host "    (Neu qua gio tiep theo: $(Get-HiddenMenuCode $now.AddHours(1)))" -ForegroundColor DarkCyan
    Write-Host "Cac buoc tren xe: Cam USB -> Mo app Dien thoai -> Go ma -> Bam o chu 'U' (hang 4 ben phai) -> Doi 'registered_reboot_to_finish' -> Giu nut lui bai 15s." -ForegroundColor Yellow
}

function Run-Rollback([string]$adb, [string]$targetIp) {
    if ($targetIp -ne "") {
        & $adb connect "${targetIp}:5555" | ForEach-Object { Log $_ }
    }
    if (-not (Test-Path $backupFile)) {
        Write-Warning "Khong tim thay file sao luu $backupFile"
        return
    }
    $bak = Get-Content $backupFile -Raw | ConvertFrom-Json
    Log "Dang khoi phuc cau hinh ban dau (Full Rollback)..."
    if ($bak.force_resizable_activities -ne $null -and $bak.force_resizable_activities -ne "null") {
        & $adb shell settings put global force_resizable_activities $bak.force_resizable_activities
    }
    if ($bak.enable_freeform_support -ne $null -and $bak.enable_freeform_support -ne "null") {
        & $adb shell settings put global enable_freeform_support $bak.enable_freeform_support
    }
    if ($bak.enable_non_resizable_multi_window -ne $null -and $bak.enable_non_resizable_multi_window -ne "null") {
        & $adb shell settings put global enable_non_resizable_multi_window $bak.enable_non_resizable_multi_window
    }
    if ($bak.enabled_accessibility_services -ne $null) {
        if ($bak.enabled_accessibility_services -eq "null" -or $bak.enabled_accessibility_services -eq "") {
            & $adb shell settings delete secure enabled_accessibility_services
        } else {
            & $adb shell settings put secure enabled_accessibility_services $bak.enabled_accessibility_services
        }
    }
    if ($bak.enabled_notification_listeners -ne $null) {
        if ($bak.enabled_notification_listeners -eq "null" -or $bak.enabled_notification_listeners -eq "") {
            & $adb shell settings delete secure enabled_notification_listeners
        } else {
            & $adb shell settings put secure enabled_notification_listeners $bak.enabled_notification_listeners
        }
    }
    & $adb shell appops set $pkg SYSTEM_ALERT_WINDOW default
    & $adb shell appops set $pkg WRITE_SETTINGS default
    & $adb shell appops set $pkg REQUEST_INSTALL_PACKAGES default
    & $adb shell dumpsys deviceidle whitelist -$pkg
    Log "ROLLBACK HOAN TAT: Da khoi phuc settings, appops va go whitelist cho $pkg."
}

function Run-Install-Main([string]$adb, [string]$targetIp, [string]$extraAppsDir, [bool]$optOverlay) {
    $apk = Ensure-MainApk
    if ($targetIp -eq "") {
        $detected = Find-CarIpOnNetwork
        if ($detected.Count -eq 1) {
            $targetIp = $detected[0]
            Write-Host ">>> Tim thay xe tai IP: $targetIp" -ForegroundColor Green
        } elseif ($detected.Count -gt 1) {
            Write-Host "Tim thay nhieu thiet bi mo cong 5555: $($detected -join ', ')" -ForegroundColor Yellow
            $targetIp = Read-Host "Nhap IP cua man hinh xe"
        } else {
            $targetIp = Read-Host "Khong tu quet thay (co the khac lop mang). Hay nhap IP man hinh xe trong Cai dat > Wi-Fi (vi du 192.168.1.50)"
        }
    }

    if ($targetIp -ne "") {
        Log "Dang ket noi Wireless ADB toi xe ${targetIp}:5555 ..."
        & $adb connect "${targetIp}:5555" | ForEach-Object { Log $_ }
    }

    Log "Kiem tra thiet bi ADB:"
    $devList = & $adb devices
    $devList | ForEach-Object { Log $_ }
    if (-not ($devList -match "device$")) {
        Write-Warning "Chua ket noi duoc thiet bi ADB nao (hoac tren man xe dang hoi 'Allow debugging' - hay bam Allow roi chay lai!)."
        return
    }

    Log "=== BUOC 1: Khao sat thiet bi (Device Profiling) ==="
    $model = (& $adb shell getprop ro.product.model | Out-String).Trim()
    $device = (& $adb shell getprop ro.product.device | Out-String).Trim()
    $release = (& $adb shell getprop ro.build.version.release | Out-String).Trim()
    $abi = (& $adb shell getprop ro.product.cpu.abi | Out-String).Trim()
    $wmSize = (& $adb shell wm size | Out-String).Trim()
    $wmDensity = (& $adb shell wm density | Out-String).Trim()
    Log "Model=$model | Device=$device | Android=$release | ABI=$abi | $wmSize | $wmDensity"

    Log "=== BUOC 2: Sao luu gia tri he thong truoc khi sua doi ==="
    $curResizable = (& $adb shell settings get global force_resizable_activities | Out-String).Trim()
    $curFreeform = (& $adb shell settings get global enable_freeform_support | Out-String).Trim()
    $curNonRes = (& $adb shell settings get global enable_non_resizable_multi_window | Out-String).Trim()
    $curAcc = (& $adb shell settings get secure enabled_accessibility_services | Out-String).Trim()
    $curNotif = (& $adb shell settings get secure enabled_notification_listeners | Out-String).Trim()

    @{
        backedUpAt = (Get-Date).ToString("o")
        model = $model
        device = $device
        force_resizable_activities = $curResizable
        enable_freeform_support = $curFreeform
        enable_non_resizable_multi_window = $curNonRes
        enabled_accessibility_services = $curAcc
        enabled_notification_listeners = $curNotif
    } | ConvertTo-Json | Set-Content -Path $backupFile -Encoding UTF8
    Log "Da luu ban sao luu: $backupFile"

    Log "=== BUOC 3: Cai dat $apk ==="
    & $adb install -r -g "$apk" 2>&1 | ForEach-Object { Log $_ }

    Log "=== BUOC 4: Cap quyen an toan (User-Space & Resource Guard <= 3) ==="
    $perms = @(
        "android.permission.ACCESS_FINE_LOCATION",
        "android.permission.ACCESS_COARSE_LOCATION",
        "android.permission.RECORD_AUDIO",
        "android.permission.READ_EXTERNAL_STORAGE",
        "android.permission.WRITE_EXTERNAL_STORAGE"
    )
    foreach ($p in $perms) {
        & $adb shell pm grant $pkg $p 2>$null
    }
    & $adb shell pm grant $pkg android.permission.WRITE_SECURE_SETTINGS 2>$null
    & $adb shell appops set $pkg WRITE_SETTINGS allow
    & $adb shell appops set $pkg REQUEST_INSTALL_PACKAGES allow
    & $adb shell settings put global force_resizable_activities 1
    & $adb shell settings put global enable_freeform_support 1
    & $adb shell settings put global enable_non_resizable_multi_window 1

    # Tu dong bat Tro nang (Accessibility) cho Chia doi man hinh & Phim vo lang
    $accComp = "$pkg/$pkg.service.SteeringWheelService"
    if ($curAcc -eq "null" -or $curAcc -eq "") {
        & $adb shell settings put secure enabled_accessibility_services $accComp
    } elseif ($curAcc -notmatch [regex]::Escape($accComp)) {
        & $adb shell settings put secure enabled_accessibility_services "$curAcc`:$accComp"
    }
    & $adb shell settings put secure accessibility_enabled 1
    Log "Da tu dong bat Tro nang (Accessibility) cho Chia doi man hinh & Phim vo lang."

    # Tu dong bat Doc thong bao (Bien bao Vietmap & Nhac)
    $notifComp = "$pkg/$pkg.service.NavNotificationListenerService"
    & $adb shell cmd notification allow_listener $notifComp 2>$null
    Log "Da bat quyen Doc thong bao cho Bien bao Vietmap & Media."

    if ($optOverlay) {
        Log "WARN (Opt-in): Dang bat SYSTEM_ALERT_WINDOW cho $pkg."
        & $adb shell appops set $pkg SYSTEM_ALERT_WINDOW allow
    } else {
        Log "An toan Cam 360: Giu SYSTEM_ALERT_WINDOW o che do opt-in (khong bat tu dong)."
    }

    $wlUser = (& $adb shell dumpsys deviceidle whitelist) | Where-Object { $_ -like "user,*" }
    Log "So app ben thu 3 hien trong deviceidle whitelist: $($wlUser.Count)"
    if ($wlUser.Count -lt 3 -or ($wlUser -match $pkg)) {
        & $adb shell dumpsys deviceidle whitelist +$pkg 2>&1 | ForEach-Object { Log $_ }
        Log "Da them $pkg vao deviceidle whitelist (trong gioi han an toan <= 3 app)."
    } else {
        Log "WARN: Danh sach whitelist da dat gioi han >= 3 app. Bo qua de bao ve 6GB RAM & nhiet do SoC."
    }

    if ($extraAppsDir -ne "" -and (Test-Path $extraAppsDir)) {
        Install-ExtraAppsFolder $adb $extraAppsDir
    }

    Log "=== BUOC 5: Trich xuat thong tin HAL chi-doc ($dumpFile) ==="
    $dumpOut = New-Object System.Text.StringBuilder
    [void]$dumpOut.AppendLine("=== GEELY EX2 READ-ONLY ADB DUMP ===")
    [void]$dumpOut.AppendLine("Timestamp: $((Get-Date).ToString('o'))")
    [void]$dumpOut.AppendLine("Model: $model | Device: $device | Android: $release | ABI: $abi")
    [void]$dumpOut.AppendLine("--- PACKAGES ---")
    (& $adb shell pm list packages) | Where-Object { $_ -match "geely|ecarx|flyme|bicv|car|avm|hvac|camera|beecar" } | ForEach-Object { [void]$dumpOut.AppendLine($_) }
    [void]$dumpOut.AppendLine("`n--- SERVICE LIST ---")
    (& $adb shell service list) | ForEach-Object { [void]$dumpOut.AppendLine($_) }
    [void]$dumpOut.AppendLine("`n--- DUMPSYS CAR_SERVICE ---")
    (& $adb shell dumpsys car_service) | ForEach-Object { [void]$dumpOut.AppendLine($_) }
    $dumpOut.ToString() | Set-Content -Path $dumpFile -Encoding UTF8

    Write-Host "`n>>> HOAN TAT CAI DAT GEELY OS v1.0! <<<`n" -ForegroundColor Green
    Write-Host "KIEM TRA AN TOAN BAT BUOC TREN XE:" -ForegroundColor Yellow
    Write-Host "  1. Vao so lui (R): Camera 360 phai bat len tuc thi (< 1 giay)."
    Write-Host "  2. Thanh dieu hoa (HVAC) & cai dat xe goc hoat dong binh thuong."
    Write-Host "  3. Tro nang (Chia doi man hinh) & Doc thong bao da duoc bat tu dong."
}

function Install-ExtraAppsFolder([string]$adb, [string]$folder) {
    Log "=== CAI BO APP NON-GMS / VN PRO TU $folder ==="
    Get-ChildItem -Path $folder -Filter "*.apk" | ForEach-Object {
        Log "Dang cai $($_.Name) ..."
        & $adb install -r -g "$($_.FullName)" 2>&1 | ForEach-Object { Log $_ }
    }
    Get-ChildItem -Path $folder -Directory | ForEach-Object {
        $splits = Get-ChildItem -Path $_.FullName -Filter "*.apk" | Select-Object -ExpandProperty FullName
        if ($splits.Count -gt 0) {
            Log "Dang cai Split APK trong thu muc $($_.Name) ($($splits.Count) file) ..."
            & $adb install-multiple -r -g @splits 2>&1 | ForEach-Object { Log $_ }
        }
    }
}

# === CLI DIRECT MODE (Neu co tham so -CarIp hoac -Restore) ===
if ($Restore) {
    $adb = Ensure-Adb
    Run-Rollback $adb $CarIp
    exit 0
}
if ($CarIp -ne "") {
    $adb = Ensure-Adb
    Run-Install-Main $adb $CarIp $AppsDir $EnableOverlay.IsPresent
    exit 0
}

# === INTERACTIVE ZERO-PREREQUISITE MENU ===
Clear-Host
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "   GEELY OS BY NAM TRAN (v1.0) - CAI DAT TU DONG 1-CLICK" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "  [1] Chuan bi USB mo khoa ADB cho xe Geely EX2 (Tu tai & chep vao USB)"
Write-Host "  [2] Tu dong quet tim xe qua Wi-Fi & Cai dat Geely OS v1.0"
Write-Host "  [3] Cai them app trong thu muc .\apks\ (MicroG, YouTube, Vietmap...)"
Write-Host "  [4] Khoi phuc nguyen trang cai dat ADB (-Restore)"
Write-Host "  [5] Xem ma mo menu an (#*) theo gio hien tai"
Write-Host "  [0] Thoat"
Write-Host "----------------------------------------------------------"

$choice = (Read-Host "Chon chuc nang [1-5]").Trim()
switch ($choice) {
    "1" { Prepare-UsbPack }
    "2" {
        $adb = Ensure-Adb
        Run-Install-Main $adb "" (Join-Path $PSScriptRoot "apks") $false
    }
    "3" {
        $adb = Ensure-Adb
        $apksFolder = Join-Path $PSScriptRoot "apks"
        if (-not (Test-Path $apksFolder)) { New-Item -ItemType Directory -Force -Path $apksFolder | Out-Null }
        $count = (Get-ChildItem $apksFolder -Filter "*.apk" -Recurse).Count
        if ($count -eq 0) {
            Write-Warning "Thu muc $apksFolder dang trong. Hay chep cac file APK (MicroG, YouTube ReVanced, SmartTube, Vietmap Live, Aurora Store) vao do roi chay lai muc [3]."
        } else {
            $detected = Find-CarIpOnNetwork
            $ip = if ($detected.Count -eq 1) { $detected[0] } else { Read-Host "Nhap IP man hinh xe" }
            & $adb connect "${ip}:5555"
            Install-ExtraAppsFolder $adb $apksFolder
        }
    }
    "4" {
        $adb = Ensure-Adb
        $ip = Read-Host "Nhap IP man hinh xe (bo trong neu da ket noi)"
        Run-Rollback $adb $ip
    }
    "5" {
        $now = Get-Date
        Write-Host "`nMa mo menu an (app Dien thoai tren xe) luc $($now.ToString('HH:mm dd/MM/yyyy')):" -ForegroundColor Green
        Write-Host "  ==>  $(Get-HiddenMenuCode $now)" -ForegroundColor Cyan
        Write-Host "  (Gio ke tiep: $(Get-HiddenMenuCode $now.AddHours(1)))" -ForegroundColor DarkCyan
    }
    default { Write-Host "Da thoat." }
}
