# Geely OS by Nam Tran — Geely EX2 (Community Free Release)

Ứng dụng nâng cấp màn hình trung tâm cho xe điện **Geely EX2** (thị trường Việt Nam — `IHU629G`, Android 9 / Flyme Auto E 1.8.0, chia sẻ miễn phí cho cộng đồng).

> **Tải trực tiếp bản mới nhất (`v2.2.0`):**  
> - **[Tải GeelyOS-EX2-v2.2.0.apk (39.92 MB)](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/GeelyOS-EX2-v2.2.0.apk)** *(Cài USB hoặc tự động)*  
> - **[Tải Cai_Dat_Tu_Dong_GeelyOS.bat](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/Cai_Dat_Tu_Dong_GeelyOS.bat)** + **[ADB_Setup_EX2Cockpit.ps1](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/ADB_Setup_EX2Cockpit.ps1)** *(Bộ cài tự động 1-Click trên Windows — tự tải ADB, tự tạo USB mở khóa, tự dò IP xe & cài APK)*  
> - **Trang Releases:** https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases  
> - **SHA-256 (`GeelyOS-EX2-v2.2.0.apk`):** `D3495087513AC42989BCCA4F94681EEBE596E2EF2A7FF722DB7266CE0C51DE14`

---

## Cài đặt siêu nhanh (Từ con số 0 chỉ 3 bước — Tự động hóa 1-Click)

1. Tạo một thư mục (VD `C:\GeelyOS`), tải **`Cai_Dat_Tu_Dong_GeelyOS.bat`** và **`ADB_Setup_EX2Cockpit.ps1`** bỏ chung vào đó, rồi **bấm đúp `Cai_Dat_Tu_Dong_GeelyOS.bat`**:
   - Chọn **`[1]`** để tự format USB FAT32, tải & chép gói mở khóa ADB lên USB + xem ngay mã `#*` mở menu ẩn.
   - Cắm USB lên xe → mở app **Điện thoại** nhập mã `#*` → bấm ô chữ **`U`** (`U盘升级`) → đợi `registered_reboot_to_finish` → giữ nút **Lùi bài `⏮`** 15 giây khởi động lại.
   - Cho xe & laptop nối chung Wi-Fi/Hotspot → chọn **`[2]`** để script **tự tải ADB, tự tải APK, tự quét tìm IP xe, tự cài & cấp quyền an toàn**.
2. Xem hướng dẫn đầy đủ từng hình/từng bước tại: **[`Huong_Dan_Setup_EX2_Cockpit.md`](Huong_Dan_Setup_EX2_Cockpit.md)**

---

## Giao diện thực tế (`1920x1080` Landscape)

![Geely OS by Nam Tran - Màn hình chính](docs/images/home.png)

| Đầy đủ 100% Cài đặt Xe Geely EX2 VN & Tự khôi phục khi nổ máy | Chia đôi 70/30 (Vietmap Live + YouTube) & Non-GMS |
| :---: | :---: |
| ![Cài đặt xe Geely EX2](docs/images/vehicle-settings.png) | ![Chia đôi màn hình 70/30](docs/images/split-eq.png) |

---

## Tính năng chính

- **Giao diện OEM Geely EX2:** Deep Navy Bento Grid không giật lag, icon `360°`, sơ đồ xe 3D & áp suất lốp TPMS BLE (`kPa`/`bar`), điều hòa gradient + quạt 8 nấc, phím tắt 3×3 (`Phanh khẩn cấp`, `Auto Hold`, `Đèn viền`, `Mở 4 kính`, `Chia màn hình`, `Tắt màn hình`), thanh điều khiển đáy màn hình tích hợp.
- **Tự động lưu & khôi phục khi tắt máy:** Ghi đồng bộ Chế độ lái, Tái tạo năng lượng, Điều hòa, Độ sáng ngày/đêm, EQ và Giới hạn âm lượng khởi động.
- **Chia đôi màn hình thông minh 70/30:** 70% bên trái dẫn đường (`Vietmap Live` / `Google Maps`), 30% bên phải giải trí (`YouTube ReVanced` / `SmartTube` / `Spotify`), hỗ trợ cài APK trực tiếp từ USB & dọn 6 GB RAM (tự động bảo vệ `MicroG` và hệ thống gốc của xe).
- **Âm thanh EQ 5 băng tần, Trợ lý Tiếng Việt & Phím vô lăng:** Tùy chỉnh EQ + BassBoost, giới hạn âm lượng khi nổ máy, bắt thao tác bấm đúp nút vô lăng `⏮` / `⏭`.
- **An toàn lái xe & Bảo dưỡng:** Cảnh báo quá tốc độ GPS, nhắc nghỉ ngơi lái liên tục, ghim vị trí đỗ xe, bộ lọc dịu mắt đi đêm, **Chế độ xuất xưởng** ẩn app bằng mã PIN khi mang xe ra hãng, kèm **Vehicle HAL Inspector (Read-Only)**.

---

## Kiểm tra an toàn bắt buộc sau khi cài lên xe

1. **Vào số lùi (`R`):** Kiểm tra **Camera 360** gốc của xe phải bật lên tức thì (`< 1 giây`), không bị che hay trễ khung hình.
2. **Thanh điều hòa (`HVAC`) & Cài đặt gốc:** Kiểm tra thao tác điều hòa và các tính năng gốc hoạt động bình thường.
3. Không bao giờ gỡ hoặc đóng băng các gói hệ thống `com.geely.*`, `com.ecarx.*`, `com.flyme.*`, `com.android.systemui`.

---

*Phần mềm độc lập chia sẻ miễn phí cho cộng đồng người dùng Geely EX2 Việt Nam (`Geely OS by Nam Tran`). Người dùng tự chịu trách nhiệm khi cài đặt và vận hành theo quy định an toàn giao thông.*

