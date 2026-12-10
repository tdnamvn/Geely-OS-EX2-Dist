# Geely OS by Nam Tran — Phiên bản 1.0 (Geely EX2 Việt Nam)

Ứng dụng nâng cấp màn hình trung tâm dành cho xe điện **Geely EX2** (thị trường Việt Nam, chia sẻ miễn phí cho cộng đồng).

> **Tải trực tiếp Phiên bản 1.0 (`v1.0`):**  
> - **[Tải GeelyOS-EX2-v1.0.apk (40.84 MB)](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/GeelyOS-EX2-v1.0.apk)** *(Cài qua USB hoặc tự động)*  
> - **[Tải Cai_Dat_Tu_Dong_GeelyOS.bat](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/Cai_Dat_Tu_Dong_GeelyOS.bat)** + **[ADB_Setup_EX2Cockpit.ps1](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/ADB_Setup_EX2Cockpit.ps1)** *(Bộ cài tự động 1-Click trên Windows — tự tải ADB, tạo USB mở khóa, dò IP xe & cài APK)*  
> - **[Video hướng dẫn chi tiết từng bước (1080p MP4)](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/Huong_Dan_Cai_Dat_GeelyOS_v1.0.mp4)** *(~3 phút 54 giây, Full HD có thuyết minh giọng nữ chi tiết từ Bước 0 tới kiểm tra an toàn)*  
> - **Trang Releases:** https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases  
> - **SHA-256 (`GeelyOS-EX2-v1.0.apk`):** `404D2AFE2DF8E42EE7494E35C446CA296631FF3DAB1713D435910D0DEEE577B3`

---

## Tính năng nổi bật (Phiên bản 1.0)

- **Giao diện trực quan, chữ lớn dễ nhìn:** Bố cục cân đối dành riêng cho màn hình ngang trên xe hơi, logo **Geely OS by Nam Tran** rõ nét kèm mục **About** giới thiệu chi tiết.
- **Thời tiết thực tế qua GPS & Internet:** Tự động cập nhật nhiệt độ ngoài trời và địa điểm theo vị trí xe; chạm vào nhiệt độ để mở bảng dự báo theo giờ và 7 ngày tới.
- **Điều hòa đầy đủ Gió trong / Gió ngoài:** Tích hợp riêng hai nút **Gió trong** và **Gió ngoài** cả trên bảng điều hòa chính lẫn thanh điều khiển nhanh dưới đáy màn hình.
- **Áp suất lốp TPMS 4 bánh cân đối & Hành trình GPS:** Hiển thị thông số từng lốp chính giữa thẻ, đo tốc độ, quãng đường và cảnh báo tốc độ.
- **Tự động ghi nhớ cài đặt xe:** Lưu lại chế độ lái, thu hồi năng lượng, điều hòa và các tùy chọn quen thuộc sau khi tắt máy.
- **Chia đôi màn hình 70 / 30 & An toàn với xe gốc:** Chạy song song bản đồ dẫn đường (Vietmap Live / Google Maps) với YouTube, giữ nguyên phản hồi Camera 360° khi vào số lùi.

---

## Cài đặt siêu nhanh (Từ con số 0 chỉ 3 bước — Tự động hóa 1-Click)

1. Tạo một thư mục (VD `C:\GeelyOS`), tải **`Cai_Dat_Tu_Dong_GeelyOS.bat`** và **`ADB_Setup_EX2Cockpit.ps1`** bỏ chung vào đó, rồi **bấm đúp `Cai_Dat_Tu_Dong_GeelyOS.bat`**:
   - Chọn **`[1]`** để tự format USB FAT32, tải & chép gói mở khóa ADB lên USB + xem ngay mã `#*` mở menu ẩn.
   - Cắm USB lên xe → mở app **Điện thoại** nhập mã `#*` → bấm ô chữ **`U`** (`U盘升级`) → đợi `registered_reboot_to_finish` → giữ nút **Lùi bài `⏮`** 15 giây khởi động lại.
   - Cho xe & laptop nối chung Wi-Fi/Hotspot → chọn **`[2]`** để script **tự tải ADB, tự tải APK, tự quét tìm IP xe, tự cài & cấp quyền an toàn**.
2. Xem hướng dẫn đầy đủ từng bước tại: **[`Huong_Dan_Setup_EX2_Cockpit.md`](Huong_Dan_Setup_EX2_Cockpit.md)**

---

## Giao diện thực tế (`1920x1080` Landscape)

![Geely OS by Nam Tran v1.0 - Màn hình chính](docs/images/home.png)

| Dự báo thời tiết GPS & Internet (7 ngày) | Cửa sổ About `Geely OS by Nam Tran` |
| :---: | :---: |
| ![Thời tiết thực tế GPS & Internet](docs/images/weather.png) | ![About Geely OS v1.0](docs/images/about.png) |

---

## Kiểm tra an toàn bắt buộc sau khi cài lên xe

1. **Vào số lùi (`R`):** Kiểm tra **Camera 360** gốc của xe phải bật lên tức thì (`< 1 giây`), không bị che hay trễ khung hình.
2. **Thanh điều hòa (`HVAC`) & Cài đặt gốc:** Kiểm tra thao tác điều hòa và các tính năng gốc hoạt động bình thường.
3. Không bao giờ gỡ hoặc đóng băng các gói hệ thống `com.geely.*`, `com.ecarx.*`, `com.flyme.*`, `com.android.systemui`.

---

*Phần mềm độc lập chia sẻ miễn phí cho cộng đồng người dùng Geely EX2 Việt Nam (`Geely OS by Nam Tran`).*
