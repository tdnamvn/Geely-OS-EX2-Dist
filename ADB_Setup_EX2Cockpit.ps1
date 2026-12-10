param(
    [Parameter(Mandatory = $false)]
    [string]$CarIp = "",

    [string]$AppsDir = "",

    [switch]$EnableOverlay,

    [switch]$Restore
)

$ErrorActionPreference = "Stop"

$adb = Get-Command adb -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source
if (-not $adb) {
    $sdkAdb = Join-Path $env:LOCALAPPDATA "Android\Sdk\platform-tools\adb.exe"
    if (Test-Path $sdkAdb) {
        $adb = $sdkAdb
    } else {
        Write-Error "Khong tim thay adb.exe. Hay cai Android Platform Tools hoac them adb vao PATH."
    }
}

$pkg = "com.ex2cockpit.auto"
$apkPath = Join-Path $PSScriptRoot "GeelyOS-EX2-v2.1.0.apk"
$backupFile = Join-Path $PSScriptRoot "IHU629G_Settings_Backup.json"
$dumpFile = Join-Path $PSScriptRoot "IHU629G_ADB_Dump.txt"
$logFile = Join-Path $PSScriptRoot ("EX2_ADB_Audit_" + (Get-Date -Format "yyyyMMdd_HHmmss") + ".log")

function Log([string]$msg) {
    $line = "[$(Get-Date -Format 'HH:mm:ss')] $msg"
    Write-Host $line
    Add-Content -Path $logFile -Value $line -Encoding UTF8
}

if ($CarIp -ne "") {
    Log "Dang ket noi Wireless ADB toi xe ${CarIp}:5555 ..."
    & $adb connect "${CarIp}:5555" | ForEach-Object { Log $_ }
}

Log "Kiem tra thiet bi ADB:"
& $adb devices | ForEach-Object { Log $_ }

if ($Restore) {
    if (-not (Test-Path $backupFile)) {
        Write-Warning "Khong tim thay file sao luu $backupFile"
        exit 1
    }
    $bak = Get-Content $backupFile -Raw | ConvertFrom-Json
    Log "Dang khoi phuc cau hinh ban dau (Full Rollback)..."
    if ($bak.force_resizable_activities -ne $null -and $bak.force_resizable_activities -ne "null") {
        & $adb shell settings put global force_resizable_activities $bak.force_resizable_activities
    }
    if ($bak.enabled_accessibility_services -ne $null -and $bak.enabled_accessibility_services -ne "null") {
        & $adb shell settings put secure enabled_accessibility_services $bak.enabled_accessibility_services
    }
    if ($bak.enabled_notification_listeners -ne $null -and $bak.enabled_notification_listeners -ne "null") {
        & $adb shell settings put secure enabled_notification_listeners $bak.enabled_notification_listeners
    }
    & $adb shell appops set $pkg SYSTEM_ALERT_WINDOW default
    & $adb shell appops set $pkg WRITE_SETTINGS default
    & $adb shell appops set $pkg REQUEST_INSTALL_PACKAGES default
    & $adb shell dumpsys deviceidle whitelist -$pkg
    Log "ROLLBACK HOAN TAT: Da khoi phuc settings, appops va go whitelist cho $pkg."
    exit 0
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
$curAcc = (& $adb shell settings get secure enabled_accessibility_services | Out-String).Trim()
$curNotif = (& $adb shell settings get secure enabled_notification_listeners | Out-String).Trim()

@{
    backedUpAt = (Get-Date).ToString("o")
    model = $model
    device = $device
    force_resizable_activities = $curResizable
    enabled_accessibility_services = $curAcc
    enabled_notification_listeners = $curNotif
} | ConvertTo-Json | Set-Content -Path $backupFile -Encoding UTF8
Log "Da luu ban sao luu: $backupFile"

if (Test-Path $apkPath) {
    Log "=== BUOC 3: Cai dat $apkPath ==="
    & $adb install -r -g "$apkPath" 2>&1 | ForEach-Object { Log $_ }
} else {
    Log "WARN: Khong thay $apkPath - bo qua cai APK chinh."
}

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
& $adb shell appops set $pkg WRITE_SETTINGS allow
& $adb shell appops set $pkg REQUEST_INSTALL_PACKAGES allow
& $adb shell settings put global force_resizable_activities 1

if ($EnableOverlay) {
    Log "WARN (Opt-in): Dang bat SYSTEM_ALERT_WINDOW cho $pkg. Hay kiem tra Camera 360 so R < 1s sau khi bat."
    & $adb shell appops set $pkg SYSTEM_ALERT_WINDOW allow
} else {
    Log "An toan Cam 360: Giu SYSTEM_ALERT_WINDOW o che do opt-in (khong bat tu dong)."
}

# Resource & Thermal Guard: Khong dat qua 3 app ben thu 3 trong deviceidle whitelist
$wlUser = (& $adb shell dumpsys deviceidle whitelist) | Where-Object { $_ -like "user,*" }
Log "So app ben thu 3 hien trong deviceidle whitelist: $($wlUser.Count)"
if ($wlUser.Count -lt 3 -or ($wlUser -match $pkg)) {
    & $adb shell dumpsys deviceidle whitelist +$pkg 2>&1 | ForEach-Object { Log $_ }
    Log "Da them $pkg vao deviceidle whitelist (trong gioi han an toan <= 3 app)."
} else {
    Log "WARN: Danh sach whitelist da dat gioi han >= 3 app. Bo qua de bao ve 6GB RAM & nhiet do SoC."
}

# Tuy chon cai bo app Non-GMS & Vietmap tu thu muc -AppsDir (ho tro ca Split APKs)
if ($AppsDir -ne "" -and (Test-Path $AppsDir)) {
    Log "=== BUOC 4B: Cai bo app Non-GMS / VN Pro tu $AppsDir ==="
    Get-ChildItem -Path $AppsDir -Filter "*.apk" | ForEach-Object {
        Log "Dang cai $($_.Name) ..."
        & $adb install -r -g "$($_.FullName)" 2>&1 | ForEach-Object { Log $_ }
    }
    Get-ChildItem -Path $AppsDir -Directory | ForEach-Object {
        $splits = Get-ChildItem -Path $_.FullName -Filter "*.apk" | Select-Object -ExpandProperty FullName
        if ($splits.Count -gt 0) {
            Log "Dang cai Split APK trong thu muc $($_.Name) ($($splits.Count) file) ..."
            & $adb install-multiple -r -g @splits 2>&1 | ForEach-Object { Log $_ }
        }
    }
}

Log "=== BUOC 5: Trich xuat thong tin HAL chi-doc ($dumpFile) ==="
$dumpOut = New-Object System.Text.StringBuilder
[void]$dumpOut.AppendLine("=== GEELY EX2 READ-ONLY ADB DUMP ===")
[void]$dumpOut.AppendLine("Timestamp: $((Get-Date).ToString('o'))")
[void]$dumpOut.AppendLine("Model: $model | Device: $device | Android: $release | ABI: $abi")
[void]$dumpOut.AppendLine("--- PACKAGES (geely/ecarx/flyme/bicv/car) ---")
(& $adb shell pm list packages) | Where-Object { $_ -match "geely|ecarx|flyme|bicv|car|avm|hvac|camera|beecar" } | ForEach-Object { [void]$dumpOut.AppendLine($_) }
[void]$dumpOut.AppendLine("`n--- SERVICE LIST ---")
(& $adb shell service list) | ForEach-Object { [void]$dumpOut.AppendLine($_) }
[void]$dumpOut.AppendLine("`n--- DUMPSYS CAR_SERVICE ---")
(& $adb shell dumpsys car_service) | ForEach-Object { [void]$dumpOut.AppendLine($_) }
$dumpOut.ToString() | Set-Content -Path $dumpFile -Encoding UTF8

Log "HOAN TAT! Hay kiem tra an toan bat buoc tren xe:"
Log "  1. Vao so lui (R): Camera 360 phai bat len tuc thi (< 1 giay)."
Log "  2. Thanh dieu hoa (HVAC) & cai dat xe hoat dong binh thuong."
Log "  3. Neu can hoan tac toan bo, chay: .\ADB_Setup_EX2Cockpit.ps1 -CarIp $CarIp -Restore"
