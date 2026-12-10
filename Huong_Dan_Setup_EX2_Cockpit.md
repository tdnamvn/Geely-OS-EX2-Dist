# HƯỚNG DẪN CÀI ĐẶT GEELY OS BY NAM TRAN TỪ A–Z (DỄ NHẤT & TỰ ĐỘNG HÓA 1-CLICK)

> Áp dụng cho xe **Geely EX2 tại Việt Nam** (`IHU629G` — Android 9 / Flyme Auto E 1.8.0)  
> Tổng thời gian thực hiện: **~10 phút** (không cần biết lập trình, không cần tự cài Android SDK)  
> **Video hướng dẫn Full HD có thuyết minh (MP4):** [Tải / Xem `Huong_Dan_Cai_Dat_GeelyOS_v1.0.mp4` (21.3 MB · ~3p54s)](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/Huong_Dan_Cai_Dat_GeelyOS_v1.0.mp4)

---

## Tổng quan quy trình (Chỉ gồm 3 chặng)

1. **Chặng 1 (Trên máy tính Windows — 2 phút):** Bấm đúp file chạy tự động để tạo USB mở khóa ADB cho xe.
2. **Chặng 2 (Ngồi trên xe — 4 phút):** Cắm USB vào xe → gõ mã vào app Điện thoại → bấm Update để mở cổng Wi-Fi ADB `5555` → khởi động lại màn hình.
3. **Chặng 3 (Laptop + Xe cùng Wi-Fi — 3 phút):** Bấm đúp file chạy tự động → máy tính **tự tải ADB, tự tải APK mới nhất, tự quét tìm IP của xe, tự cài đặt & cấp quyền an toàn**.

*(Nếu bạn **không có laptop Windows**, xem **Mục 5** để cài 100% bằng USB trên xe.)*

---

## Bước 0: Tải bộ công cụ cài đặt tự động về máy tính (1 lần duy nhất)

1. Tạo một thư mục trống trên máy tính (ví dụ `C:\GeelyOS`).
2. Tải 2 file sau từ trang Release về bỏ chung vào thư mục `C:\GeelyOS`:
   - **[`Cai_Dat_Tu_Dong_GeelyOS.bat`](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/Cai_Dat_Tu_Dong_GeelyOS.bat)** *(file bấm đúp chạy ngay)*
   - **[`ADB_Setup_EX2Cockpit.ps1`](https://github.com/tdnamvn/Geely-OS-EX2-Dist/releases/latest/download/ADB_Setup_EX2Cockpit.ps1)** *(script tự động hóa)*
   - *(Không cần tải trước `adb.exe` hay `.apk` — script sẽ tự tải luôn giúp bạn nếu thiếu!)*

---

## Bước 1: Tạo USB mở khóa ADB tự động (Bỏ qua nếu xe đã mở ADB sẵn)

1. Cắm **1 chiếc USB** (khuyên dùng **≤ 32 GB**, sao lưu dữ liệu cũ vì sẽ format sạch) vào máy tính Windows.
2. Bấm đúp mở file **`Cai_Dat_Tu_Dong_GeelyOS.bat`**.
3. Chọn phím **`1`** (`Chuẩn bị USB mở khóa ADB cho xe Geely EX2`) rồi bấm **Enter**:
   - Script tự liệt kê ổ USB đang cắm → nhập chữ cái ổ USB của bạn (ví dụ `E`).
   - Nếu USB chưa là `FAT32` (và ≤ 32 GB), bấm **`Y`** để script tự format sang FAT32. *(Nếu USB > 32 GB, script sẽ hiện link tải `guiformat` để format sang FAT32 trước.)*
   - Script **tự tải gói mở khóa USB** và giải nén đúng 3 thư mục firmware ra ngoài cùng gốc USB.
   - Cuối cùng, màn hình sẽ in sẵn **MÃ MỞ MENU ẨN NGAY LÚC NÀY** (ví dụ `#*221002`). Hãy chụp ảnh lại mã này!
4. Chuột phải vào ổ USB trong `This PC` › chọn **Eject** rồi mới rút USB ra.

---

## Bước 2: Cắm USB lên xe Geely EX2 để mở cổng Wi-Fi ADB (`5555`)

> *Trong lúc xe đang cài từ USB, **không tắt máy và không rút USB**.*

1. Đạp phanh bật xe, để xe ở **số P**. Tắt **Bluetooth** trên màn hình xe và không cắm/nối Apple CarPlay.
2. Cắm USB vừa tạo ở Bước 1 vào cổng USB dữ liệu của xe, đợi vài giây thấy báo **`Thiết bị USB đã kết nối`**.
3. Mở **Ứng dụng** ở thanh dưới › mở app **Điện thoại**.
4. Gõ mã mở menu ẩn mà script vừa tính ở Bước 1 (theo **giờ hiện trên màn hình xe**):
   - **Công thức tự tính:** `#*` + `(Tháng + 10)` + `Ngày (2 số)` + `Giờ hệ 12h (2 số)`
   - *Ví dụ:* Ngày `10/12` lúc `2 giờ chiều (14:xx)` → Tháng `12+10 = 22`, Ngày `10`, Giờ `02` → gõ **`#*221002`**.
   - *Mẹo nếu gõ đúng mà menu không hiện:* Vào `Cài đặt xe › Hiển thị › Cài đặt múi giờ`, chọn **`Bangkok (Châu Á)`**, kiểm tra lại giờ xe rồi gõ lại.
5. Menu ẩn (tiếng Trung) hiện ra → bấm vào ô bắt đầu bằng chữ **`U`** (**`U盘升级`**, hàng thứ 4, cột bên phải).
6. Xe chạy màn hình nền đen vài giây rồi dừng lại. Tìm dòng:
   - **`Kho ung dung: registered_reboot_to_finish`** → Thành công!  
   *(Dòng `Installation aborted` ở cuối là bình thường do script dừng chủ động, không ảnh hưởng hay xóa dữ liệu xe.)*
7. Đạp phanh, nhấn giữ nút **Lùi bài (`⏮`)** trên vô lăng (nằm bên trái nút micro) khoảng **15 giây** cho tới khi màn hình tắt đen và khởi động lại (~25 giây), sau đó mới rút USB ra.

---

## Bước 3: Tự động cài `Geely OS by Nam Tran (v1.0)` lên xe (1-Click)

1. Trên màn hình xe, mở **Cài đặt › Wi-Fi**, kết nối vào mạng **Wi-Fi nhà** hoặc **Điểm phát Wi-Fi (Hotspot) từ điện thoại** sao cho **laptop và xe dùng chung một mạng**.
2. Trên laptop Windows, bấm đúp lại **`Cai_Dat_Tu_Dong_GeelyOS.bat`** → chọn phím **`2`** (`Tự động quét tìm xe qua Wi-Fi & Cài đặt Geely OS v1.0`):
   - Script sẽ tự tải **Android Platform Tools (`adb.exe`)** (~8 MB) nếu máy chưa có.
   - Script tự tải **`GeelyOS-EX2-v1.0.apk`** nếu trong thư mục chưa có.
   - Script **tự quét dải mạng Wi-Fi tìm màn hình xe đang mở cổng 5555** (nếu không tự thấy do router chặn quét, bạn chỉ cần gõ IP xem trong mục Wi-Fi của xe, ví dụ `192.168.1.50`).
   - Nếu màn hình xe bật bảng hỏi *"Cho phép gỡ lỗi?"* (*Allow debugging?*), tích **"Luôn cho phép"** rồi bấm **OK**.
3. Script tự động làm sạch toàn bộ phần còn lại:
   - Sao lưu cấu hình gốc của xe (`IHU629G_Settings_Backup.json`).
   - Cài **`GeelyOS-EX2-v1.0.apk`**.
   - Cấp sẵn các quyền an toàn (`Vị trí`, `Micro`, `Lưu trữ`, `Write Settings`, `Cài APK`).
   - Bật `force_resizable_activities 1` để chia đôi màn hình 70/30 mượt mọi app.
   - Thêm vào `deviceidle whitelist` (có chốt kiểm tra **≤ 3 app** bảo vệ 6 GB RAM & nhiệt độ chip).
   - Xuất báo cáo đọc-chỉ `IHU629G_ADB_Dump.txt` để đối chiếu thông số xe khi cần.

---

## Bước 4: Cài thêm YouTube không quảng cáo, Vietmap Live, Zalo (Non-GMS)

Để xem YouTube không quảng cáo, đăng nhập tài khoản Google & chạy nền không bị lỗi thiếu dịch vụ Google trên Geely EX2:

1. Tải các file APK bản **`arm64-v8a`** bỏ vào thư mục `C:\GeelyOS\apks\`:
   - **MicroG Services (`app.revanced.android.gms`)** — giả lập khung Google an toàn ở user-space.
   - **YouTube ReVanced** (hoặc **SmartTube** bản tối ưu màn hình ngang).
   - **Vietmap Live** (cảnh báo tốc độ / camera phạt nguội) + **Aurora Store** (tải Spotify, Zalo, Zing MP3...).
2. Bấm đúp **`Cai_Dat_Tu_Dong_GeelyOS.bat`** → chọn phím **`3`** → Script tự cài hàng loạt toàn bộ APK (kể cả Split APK) vào xe!

---

## Bước 5: Cách cài 100% bằng USB (Nếu không dùng laptop ở Bước 3)

1. Sau khi hoàn thành **Bước 2** (hoặc dùng **Kho ứng dụng** có sẵn sau Bước 2), tải **`GeelyOS-EX2-v1.0.apk`** chép vào USB.
2. Cắm USB vào xe, mở bằng trình quản lý tệp (hoặc Kho ứng dụng) để cài trực tiếp.
3. Mở **Geely OS** trên màn hình xe → bấm mục **`Cài đặt`** ở thanh giữa phía dưới → bấm **Cấp quyền** cho từng mục trong danh sách (Vị trí/Micro/Lưu trữ, Trợ năng Accessibility cho chia đôi 70/30 & phím vô lăng, Đọc thông báo cho biển báo Vietmap & nhạc, Ghi cài đặt hệ thống cho độ sáng Ngày/Đêm).
4. Bấm **`Đặt / Trả màn hình chính`** để chọn **Geely OS** làm màn hình Home (muốn quay lại màn gốc bất kỳ lúc nào chỉ cần bấm lại nút này).

---

## Bước 6: Kiểm tra An toàn lái xe (Bắt buộc sau khi cài) & Khôi phục

| Hạng mục kiểm tra | Yêu cầu đạt chuẩn |
| :--- | :--- |
| **1. Chuyển cần số sang R (Số lùi)** | **Camera 360 gốc** phải bật lên tức thì (`< 1 giây`), không bị che hoặc trễ khung hình. |
| **2. Thanh điều hòa (HVAC) & Cài đặt xe** | Thao tác điều hòa và các tính năng gốc của xe hoạt động bình thường. |
| **3. Chạy song song Vietmap + YouTube** | Mở chia đôi **70/30** (`Chia màn & EQ › Mở chia đôi ngay`), kiểm tra giọng đọc Vietmap chỉ làm nhỏ nhạc nền chứ không ngắt video. |

- **Ẩn toàn bộ app khi đi bảo dưỡng:** Vào `Cài đặt › Chế độ xuất xưởng` › đặt mã PIN › bấm **Lưu & Bật ngay**.
- **Hoàn tác toàn bộ thay đổi ADB về nguyên trạng:** Bấm đúp **`Cai_Dat_Tu_Dong_GeelyOS.bat`** → chọn **`4`** (`-Restore`).
- **Khởi động lại màn hình nhanh khi cần:** Đạp phanh, giữ nút **Lùi bài (`⏮`)** trên vô lăng 15 giây.
