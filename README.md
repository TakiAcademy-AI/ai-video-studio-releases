# 🎬 AI Video Studio — bản cài đặt

> **Tác giả: Nguyễn Tất Kiểm** · 🎁 **Tặng khoá học AI miễn phí:** <https://nguyentatkiem.com.vn/aiplusntk/>

Phần mềm edit video chạy ngay trên máy (**Windows 10/11** và **macOS**), có AI hỗ trợ. Dùng để làm Reels, TikTok, YouTube Shorts và video ngang YouTube.

- 28 gói style, 90 template có video xem trước, khoảng 200 khối hoạt ảnh HyperFrames.
- **Tự lái:** thả video thô vào, khoảng 2 phút sau có video hoàn chỉnh với phụ đề, b-roll, nhạc, SFX, ảnh bìa và caption.
- **Tạo style** bằng cách giải mã bất kỳ video nào bạn thích.
- AI dựng giúp bằng Claude, không cần API key riêng.

![Giao diện AI Video Studio](anh/01-giao-dien.jpg)

## ⬇️ Tải về

**[Tải bản mới nhất](https://github.com/TakiAcademy-AI/ai-video-studio-releases/releases/latest)**, rồi chọn tệp ở mục **Assets**:

| Hệ điều hành | Tệp |
|---|---|
| Windows 10/11 và macOS | `ai-video-studio-<phiên bản>.zip` |

Cần ổ đĩa còn trống khoảng 3 GB (gồm thư viện AI tải về lúc cài) và có mạng trong lúc cài.

## Cài đặt trên Windows 10/11

1. Giải nén tệp `.zip`, ví dụ vào `C:\AI\` (nên để đường dẫn ngắn, không dấu).
2. Mở thư mục `ai-video-studio`, **bấm đúp `install.cmd`**.
3. Nếu Windows hiện **"Windows protected your PC"**, bấm **More info**, rồi **Run anyway**.
4. Thiếu ffmpeg, Node.js hay Python thì trình cài hỏi *"Cài tự động bằng winget? (Y/n)"*. Bấm **Y** rồi Enter. Nếu cài xong vẫn báo thiếu, đóng cửa sổ rồi bấm đúp `install.cmd` lần nữa.
5. Cài xong, mở bằng lối tắt **AI Video Studio** trên Desktop.

Cần có Google Chrome hoặc Microsoft Edge (dùng để render video).

## Cài đặt trên macOS

1. Cài công cụ (bỏ qua nếu đã có). Chưa có Homebrew thì cài tại <https://brew.sh>, rồi mở **Terminal** chạy:
   ```
   brew install ffmpeg node python
   brew install --cask google-chrome
   ```
2. Giải nén tệp `.zip` vào thư mục Home.
3. Trong Terminal chạy:
   ```
   cd ~/ai-video-studio && bash install.sh
   ```
4. Mở app **AI Video Studio** trong `~/Applications`. Kéo video vào icon app là tạo dự án.

## Bật tính năng AI (nên có)

Cài **Claude Code CLI** theo <https://docs.claude.com/claude-code>, rồi chạy `claude` một lần để đăng nhập. App dùng tài khoản Claude của bạn. Không có Claude thì app vẫn edit, dùng mẫu và render bình thường.

## Cập nhật bản mới

Tải zip mới, giải nén **đè lên** thư mục cũ, rồi chạy lại `install.cmd` (Windows) hoặc `bash install.sh` (macOS). Dự án và cài đặt của bạn nằm ở `~/.ai-video-studio`, không bị mất.

## Ảnh chụp ứng dụng

| [![Thư viện mẫu](anh/02-thu-vien-mau.jpg)](anh/02-thu-vien-mau.jpg) | [![Tạo style](anh/06-tao-style.jpg)](anh/06-tao-style.jpg) |
|---|---|
| [![AI dựng giúp](anh/04-ai-dung-giup.jpg)](anh/04-ai-dung-giup.jpg) | [![Tự động](anh/05-tu-dong.jpg)](anh/05-tu-dong.jpg) |

![Xuất video](anh/11-xuat.jpg)

## Bản quyền

Giấy phép MIT, © Nguyễn Tất Kiểm. Khi sao chép, sửa hoặc phát hành lại, giữ nguyên ghi công tác giả. Hướng dẫn sử dụng đầy đủ nằm trong tệp `README.md` bên trong gói cài.
