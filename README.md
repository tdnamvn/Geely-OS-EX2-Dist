# Geely OS by Nam Tran — Geely EX2 (v3.0.0 Windows 11 Fluent Edition)

Ứng dụng nâng cấp màn hình trung tâm cho xe điện **Geely EX2** (thị trường Việt Nam — `IHU629G`, Android 9 / Flyme Auto E 1.8.0, chia sẻ miễn phí cho cộng đồng).

> **Tải trực tiếp bản mới nhất (`v3.0.0`):**  
> - **[Tải GeelyOS-EX2-v3.0.0.apk (40.79 MB)](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/GeelyOS-EX2-v3.0.0.apk)** *(Cài USB hoặc tự động)*  
> - **[Tải Cai_Dat_Tu_Dong_GeelyOS.bat](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/Cai_Dat_Tu_Dong_GeelyOS.bat)** + **[ADB_Setup_EX2Cockpit.ps1](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/ADB_Setup_EX2Cockpit.ps1)** *(Bộ cài tự động 1-Click trên Windows — tự tải ADB, tự tạo USB mở khóa, tự dò IP xe & cài APK)*  
> - **Trang Releases:** https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases  
> - **SHA-256 (`GeelyOS-EX2-v3.0.0.apk`):** `F0C3B71E912F023DE084ECD8F80757D4BB826FA3D602A81FC8A129153377E4A6`

---

## Điểm mới ở v3.0.0 (Windows 11 Fluent 2 Redesign)

- **Giao diện Windows 11 Fluent 2 (Mica & Acrylic) hoàn toàn mới:** Thiết kế độc lập 100%, viền ánh sáng Acrylic tinh tế, sử dụng **Taskbar căn giữa kiểu Windows 11** và **cỡ chữ lớn (`12.5sp–36sp`)** dễ quan sát khi lái xe.
- **Logo `Geely OS by Nam Tran` cỡ lớn & Hộp thoại About:** Phóng to logo chữ ký cất điệu trên thanh tiêu đề; bấm vào logo hoặc nút **About** để xem phiên bản lớn, thông tin bản dựng (`v3.0.0`), danh sách tính năng và tác giả **Nam Tran**.
- **Bảo toàn & nâng cấp toàn bộ lõi ổn định:** Giữ nguyên khả năng chia đôi màn hình 70/30 không cần Root (hỗ trợ Android 9), áp suất lốp TPMS chuẩn trục 4 bánh, ghi nhớ 100% cài đặt xe khi tắt/nổ máy và kiểm định an toàn Camera 360° / CAN-bus.

---

## Cài đặt siêu nhanh (Từ con số 0 chỉ 3 bước — Tự động hóa 1-Click)

1. Tạo một thư mục (VD `C:\GeelyOS`), tải **`Cai_Dat_Tu_Dong_GeelyOS.bat`** và **`ADB_Setup_EX2Cockpit.ps1`** bỏ chung vào đó, rồi **bấm đúp `Cai_Dat_Tu_Dong_GeelyOS.bat`**:
   - Chọn **`[1]`** để tự format USB FAT32, tải & chép gói mở khóa ADB lên USB + xem ngay mã `#*` mở menu ẩn.
   - Cắm USB lên xe → mở app **Điện thoại** nhập mã `#*` → bấm ô chữ **`U`** (`U盘升级`) → đợi `registered_reboot_to_finish` → giữ nút **Lùi bài `⏮`** 15 giây khởi động lại.
   - Cho xe & laptop nối chung Wi-Fi/Hotspot → chọn **`[2]`** để script **tự tải ADB, tự tải APK, tự quét tìm IP xe, tự cài & cấp quyền an toàn**.
2. Xem hướng dẫn đầy đủ từng bước tại: **[`Huong_Dan_Setup_EX2_Cockpit.md`](Huong_Dan_Setup_EX2_Cockpit.md)**

---

## Giao diện thực tế (`1920x1080` Landscape)

![Geely OS by Nam Tran v3.0.0 - Windows 11 Fluent Home](docs/images/home.png)

| Hộp thoại About & Logo lớn `Geely OS by Nam Tran` | Cài đặt 100% Xe Geely EX2 VN & Tự khôi phục |
| :---: | :---: |
| ![About Geely OS v3.0.0](docs/images/about.png) | ![Cài đặt xe Geely EX2](docs/images/vehicle-settings.png) |

---

## Kiểm tra an toàn bắt buộc sau khi cài lên xe

1. **Vào số lùi (`R`):** Kiểm tra **Camera 360** gốc của xe phải bật lên tức thì (`< 1 giây`), không bị che hay trễ khung hình.
2. **Thanh điều hòa (`HVAC`) & Cài đặt gốc:** Kiểm tra thao tác điều hòa và các tính năng gốc hoạt động bình thường.
3. Không bao giờ gỡ hoặc đóng băng các gói hệ thống `com.geely.*`, `com.ecarx.*`, `com.flyme.*`, `com.android.systemui`.

---

*Phần mềm độc lập chia sẻ miễn phí cho cộng đồng người dùng Geely EX2 Việt Nam (`Geely OS by Nam Tran`).*
