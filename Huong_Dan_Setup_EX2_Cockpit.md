# HƯỚNG DẪN CÀI ĐẶT & SỬ DỤNG GEELY OS BY NAM TRAN (v2.1.0 — STEP-BY-STEP)

> **Tài liệu chuẩn hóa Gatekeeper, UI/UX Pro Max & Solutions Architect** cho màn hình trung tâm **Geely EX2 (`IHU629G` — Android 9 / Flyme Auto E 1.8.0 — 6 GB RAM — Non-GMS)**  
> Phiên bản ứng dụng: **`Geely OS by Nam Tran (v2.1.0)`** (`com.ex2cockpit.auto`, **100% tính năng Geely EX2 VN + Tự động lưu & khôi phục cấu hình khi tắt máy**)

---

## 1. Chuẩn bị & Quy tắc an toàn bắt buộc

### 1.1. Danh sách tệp cần có (`c:\Users\Administrator\Downloads\Geely\`)
1. **`goi-usb-kho-ung-dung-geely-ex2-v12.zip`** (hoặc thư mục đã giải nén gồm 3 thư mục `3C6025_SW0E22H...`) — để kích hoạt Wireless ADB cổng `5555` qua menu ẩn.
2. **`GeelyOS-EX2-v2.1.0.apk`** — ứng dụng Geely OS by Nam Tran chuẩn OEM (tích hợp đủ 100% cài đặt xe Geely EX2 VN, lưu đồng bộ không mất khi tắt máy, chia đôi 70/30, an toàn Camera 360).
3. **`ADB_Setup_EX2Cockpit.ps1`** — script cài đặt sạch có kiểm tra giới hạn `whitelist ≤ 3 app`, ghi log kiểm định (`EX2_ADB_Audit_*.log`) và hỗ trợ `-Restore` hoàn tác toàn diện.
4. *(Khuyên dùng cho Non-GMS)* Bộ APK kiến trúc **`arm64-v8a`**:
   - **MicroG Services (`app.revanced.android.gms`)** + **YouTube ReVanced** (hoặc **SmartTube** bản tối ưu màn hình ngang).
   - **Aurora Store** (tải Zalo, Spotify, Zing MP3, Netflix... không cần GMS nặng nề).
   - **Vietmap Live** + **Kiki Auto** (trợ lý giọng nói tiếng Việt) / **MacroDroid** (tự động hóa rảnh tay).

### 1.2. Chốt chặn an toàn tuyệt đối (Không vi phạm)
- **KHÔNG BAO GIỜ** chạy `pm uninstall`, `pm disable`, `pm clear`, `rm -rf`, `adb root`, `adb remount` lên các gói `com.geely.*`, `com.ecarx.*`, `com.flyme.*`, `com.android.systemui`, `com.android.settings`, BMS, HVAC, ADAS hoặc Camera 360.
- **Giới hạn tài nguyên:** Không đặt quá **3 app bên thứ ba** vào `dumpsys deviceidle whitelist` để tránh tràn 6 GB RAM và nóng chip màn hình.
- **Bảo vệ độ trễ Camera 360:** Quyền *Overlay nổi* (`SYSTEM_ALERT_WINDOW`) được giữ ở chế độ **tùy chọn tắt mặc định** (vì thanh điều hòa/điều hướng đã tích hợp thẳng vào đáy màn hình của EX2 Cockpit v2.0).

---

## 2. Bước 1: Mở Wireless ADB (cổng `5555`) bằng USB

> *Nếu xe đã bật sẵn Wireless ADB từ trước, bỏ qua bước này và sang **Bước 2**.*

1. **Format USB sang FAT32:**
   - Windows (USB ≤ 32 GB): `This PC` › chuột phải USB › `Format` › **FAT32**.
   - Windows (USB > 32 GB): Dùng `guiformat` (`https://ridgecrop.co.uk/index.htm?guiformat.htm`) › chọn đúng ổ USB › `Quick Format` › `Start`.
   - macOS: `Disk Utility` › `Erase` › **MS-DOS (FAT)** + **Master Boot Record**.
2. Giải nén `goi-usb-kho-ung-dung-geely-ex2-v12.zip`, chép **nguyên cả 3 thư mục** `3C6025_SW0E22H...` ra **ngoài cùng gốc USB** (không giải nén `OS/update.zip`), rồi **Eject** an toàn.
3. Lên xe (số **P**, tắt Bluetooth & CarPlay), cắm USB vào xe đợi báo **`Thiết bị USB đã kết nối`**.
4. Mở **Ứng dụng › Điện thoại**, nhập mã theo **giờ trên màn hình xe**:
   - Công thức: `#*` + `(Tháng + 10)` + `Ngày (2 số)` + `Giờ hệ 12h (2 số)` (nếu không lên menu, kiểm tra múi giờ xe phải là `Bangkok (Châu Á)`).
5. Bấm ô chữ **`U`** (**`U盘升级`** — hàng 4, bên phải) → đợi dòng **`Kho ung dung: registered_reboot_to_finish`** *(dòng `Installation aborted` ở cuối là bình thường, không xóa dữ liệu)*.
6. Đạp phanh, nhấn giữ nút **Lùi bài (`⏮`)** trên vô lăng ~15 giây để khởi động lại màn hình (~25 giây), rồi rút USB.

---

## 3. Bước 2: Cài đặt `EX2 Cockpit v2.0` & Bộ App Non-GMS (YouTube / Vietmap / Aurora)

### Cách A — Dùng Script PowerShell an toàn qua Wireless ADB (Khuyên dùng)
1. Cho xe và laptop nối cùng Wi-Fi (hoặc phát Hotspot từ điện thoại). Xem IP xe trong `Cài đặt › Wi-Fi` (ví dụ `192.168.1.50`).
2. *(Tùy chọn)* Tạo thư mục `c:\Users\Administrator\Downloads\Geely\apks` bỏ sẵn các file `microg.apk`, `youtube-revanced-arm64.apk` (hoặc `smarttube.apk`), `aurora-store.apk`, `vietmap-live.apk`.
3. Chạy lệnh trên laptop:
   ```powershell
   cd c:\Users\Administrator\Downloads\Geely
   .\ADB_Setup_EX2Cockpit.ps1 -CarIp 192.168.1.50 -AppsDir .\apks
   ```
   *(Script tự động sao lưu trạng thái gốc, cài APK, cấp quyền an toàn, bật `force_resizable_activities 1` cho phép đa nhiệm/cửa sổ nổi, giữ `whitelist ≤ 3`, hỗ trợ cả Split APK `.apkm`/`.xapk` giải nén thành thư mục qua `adb install-multiple -r -g`, và dump HAL đọc-chỉ ra `IHU629G_ADB_Dump.txt`.)*

### Cách B — Cài thủ công Split APK (`.apkm` / `.xapk`) hoặc USB
- Với các gói Split APK đã giải nén thành thư mục gồm `base.apk` + `split_config.*.apk`:
  ```powershell
  adb install-multiple -r -g base.apk split_config.arm64_v8a.apk split_config.vi.apk
  ```
- Hoặc chép `GeelyOS-EX2-v2.1.0.apk` + `microg.apk` + `youtube-revanced.apk` vào USB và cài qua trình quản lý file / tab **Chia màn & EQ › Chia đôi 70/30 & App USB**.

---

## 4. Bước 3: Thiết lập Giao diện OEM, YouTube Non-GMS & Tính năng Pro Việt Nam

1. **YouTube không quảng cáo & đồng bộ tài khoản (User-Space Isolation):**
   - Mở **MicroG Settings** → đăng nhập tài khoản Google (chỉ chạy trong user-space, không động `/system`).
   - Mở **YouTube ReVanced** → vào `Cài đặt › ReVanced › Phát nền` chọn **Luôn bật** để nghe nhạc khi quay lại Vietmap Live. *(Hoặc dùng **SmartTube** nếu thích giao diện TV tối giản nhẹ RAM.)*
2. **Chia đôi màn hình thông minh 70/30 (`Tab 2 › Chia đôi 70/30`):**
   - Chọn **70% Bên trái:** `Vietmap Live` (cảnh báo tốc độ/camera phạt nguội) hoặc `Google Maps`.
   - Chọn **30% Bên phải:** `YouTube ReVanced` hoặc `Spotify`.
   - Bật **AudioFocus Ducking** trong Vietmap Live (giảm nhẹ âm lượng nhạc khi có giọng đọc cảnh báo thay vì ngắt video).
3. **Trợ lý Tiếng Việt & Phím vô lăng (`Tab 3 › EQ & Trợ lý`):**
   - Chọn app Dẫn đường mặc định (`Vietmap Live`), app Nhạc mặc định (`YouTube ReVanced` / `Spotify`), và gán bấm đúp phím `⏮` (Cam 360) / `⏭` (Chia màn 70/30).
   - Có thể cài thêm **Kiki Auto** để ra lệnh giọng nói tiếng Việt tự nhiên.
4. **Tự động hóa rảnh tay (Zero-Touch với MacroDroid):**
   - *Kịch bản lên xe:* Trigger `Kết nối Bluetooth xe` → Bật `Vietmap Live` + `Phát tiếp Media` + chỉnh sáng ngày/đêm.
   - *Kịch bản xuống xe:* Trigger `Ngắt Bluetooth xe` → Gửi phím `Media Pause` + dọn RAM app bên thứ ba trong tab `Quản lý RAM` (tuyệt đối chừa lại `MicroG`, `com.geely.*`, `com.ecarx.*`, `com.flyme.*`).
5. **Tối ưu âm thanh loa xe (`In-Car Audio Tuning`):**
   - Vào `Tab 3 › EQ & Trợ lý`: bật **Equalizer 5 dải** (gợi ý preset *Giọng hát rõ* hoặc *Tăng Bass* +25% BassBoost), đặt **Giới hạn âm lượng khi nổ máy 40–45%**. Nếu dùng **Wavelet**, bật chế độ *Legacy mode* cho đầu phát AOSP.

---

## 5. Bước 4: Kiểm tra An toàn lái xe bắt buộc (Sau khi cài)

Ngay sau khi hoàn tất cấu hình, khi xe đang đỗ an toàn, kiểm tra đủ 3 điểm:

| Hạng mục kiểm tra | Yêu cầu đạt chuẩn |
| :--- | :--- |
| **1. Chuyển cần số sang R (Số lùi)** | **Camera 360 gốc** phải bật lên tức thì (`< 1 giây`), không giật, không bị che khuất. |
| **2. Thanh điều hòa (HVAC) & Cài đặt xe gốc** | Chỉnh nhiệt độ, quạt gió, hướng gió trên thanh HVAC gốc hoạt động bình thường. |
| **3. Đa nhiệm Vietmap + YouTube** | Mở chia đôi 70/30 chạy đồng thời, giọng đọc Vietmap chỉ làm nhỏ nhạc nền rồi tự to lại, không bị Flyme Auto đóng ngầm. |

---

## 6. Bước 5: Quét Vehicle HAL (`IHU629G`) & Rollback nguyên trạng

- **Quét HAL đọc-chỉ cho Phase 2:** Vào `Tab 4 (Cài đặt) › Vehicle HAL Inspector` › bấm **`Quét hệ thống IHU629G`** → **`Xuất JSON`** (lưu tại `/sdcard/Download/EX2_IHU629G_HAL_Report.json`).
- **Ẩn nhanh khi đi bảo dưỡng hãng:** Vào `Tab 4 › Chế độ xuất xưởng` › nhập PIN bí mật › bấm **Lưu & Bật ngay** để trả về màn hình gốc Geely.
- **Hoàn tác toàn bộ thay đổi ADB về nguyên bản:**
  ```powershell
  cd c:\Users\Administrator\Downloads\Geely
  .\ADB_Setup_EX2Cockpit.ps1 -CarIp 192.168.1.50 -Restore
  ```
- **Khởi động lại màn hình nhanh khi cần:** Đạp phanh giữ nút **Lùi bài (`⏮`)** trên vô lăng 15 giây.
