# Geely OS by Nam Tran — Geely EX2 (Community Free Release)

Ứng dụng nâng cấp màn hình trung tâm cho xe điện **Geely EX2** (thị trường Việt Nam — `IHU629G`, Android 9 / Flyme Auto E 1.8.0, chia sẻ miễn phí cho cộng đồng).

> **Tải trực tiếp bản mới nhất (`v2.1.0`):**  
> **[Tải GeelyOS-EX2-v2.1.0.apk (39.9 MB)](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/GeelyOS-EX2-v2.1.0.apk)**  
> **Trang Releases:** https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases  
> **SHA-256:** `0F7854DF7AA0720DBFFDE753C129A28C318D4695AC8AD11406BB8D9DE31BEA41`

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

## Hướng dẫn cài đặt nhanh

Xem hướng dẫn chi tiết từng bước tại: **[Huong_Dan_Setup_EX2_Cockpit.md](Huong_Dan_Setup_EX2_Cockpit.md)**

### Cách 1 — Cài qua Wireless ADB bằng script tự động (Khuyên dùng)
1. Bật Wireless ADB (cổng `5555`) trên màn hình Geely EX2, nối laptop và xe cùng Wi-Fi, xem IP xe trong `Cài đặt › Wi-Fi`.
2. Tải về **`GeelyOS-EX2-v2.1.0.apk`** và **[`ADB_Setup_EX2Cockpit.ps1`](ADB_Setup_EX2Cockpit.ps1)** đặt cùng một thư mục.
3. Mở **PowerShell** trên Windows và chạy:
   ```powershell
   .\ADB_Setup_EX2Cockpit.ps1 -CarIp <IP_MAN_HINH_XE>
   ```
   *(Để hoàn tác toàn bộ cài đặt về nguyên trạng: `.\ADB_Setup_EX2Cockpit.ps1 -CarIp <IP_MAN_HINH_XE> -Restore`)*

### Cách 2 — Cài trực tiếp bằng USB
Chép **`GeelyOS-EX2-v2.1.0.apk`** vào USB, cắm vào xe, mở bằng trình quản lý tệp để cài đặt rồi cấp quyền trong mục **Cài đặt** của ứng dụng.

---

## Kiểm tra an toàn bắt buộc sau khi cài lên xe

1. **Vào số lùi (`R`):** Kiểm tra **Camera 360** gốc của xe phải bật lên tức thì (`< 1 giây`), không bị che hay trễ khung hình.
2. **Thanh điều hòa (`HVAC`) & Cài đặt gốc:** Kiểm tra thao tác điều hòa và các tính năng gốc hoạt động bình thường.
3. Không bao giờ gỡ hoặc đóng băng các gói hệ thống `com.geely.*`, `com.ecarx.*`, `com.flyme.*`, `com.android.systemui`.

---

*Phần mềm độc lập chia sẻ miễn phí cho cộng đồng người dùng Geely EX2 Việt Nam (`Geely OS by Nam Tran`). Người dùng tự chịu trách nhiệm khi cài đặt và vận hành theo quy định an toàn giao thông.*
