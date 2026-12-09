# 🎬 AI Video Studio — bản cài đặt

> **Tác giả: Nguyễn Tất Kiểm** · 🎁 **Tặng khoá học AI miễn phí:** <https://nguyentatkiem.com.vn/aiplusntk/>

Phần mềm edit video chạy ngay trên máy (**Windows 10/11** và **macOS**), có AI hỗ trợ. Dùng để làm Reels, TikTok, YouTube Shorts và video ngang YouTube.

- 28 gói style, 90 template có video xem trước, khoảng 200 khối hoạt ảnh HyperFrames.
- **Tự lái:** thả video thô vào, khoảng 2 phút sau có video hoàn chỉnh với phụ đề, b-roll, nhạc, SFX, ảnh bìa và caption.
- **Tạo style** bằng cách giải mã bất kỳ video nào bạn thích.
- AI dựng giúp bằng Claude, không cần API key riêng.

![Giao diện AI Video Studio: mẫu tự bám lời thoại trên timeline](anh/01-giao-dien.jpg)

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

Bấm vào ảnh để xem cỡ lớn. Video trong ảnh là clip mẫu đi kèm bộ cài.

| [![Chi tiết mẫu: xem trước trên clip rồi bấm Dùng mẫu này](anh/02-chi-tiet-mau.jpg)](anh/02-chi-tiet-mau.jpg) | [![AI dựng giúp và kiểm tra chất lượng bằng Claude](anh/03-ai-dung-giup.jpg)](anh/03-ai-dung-giup.jpg) |
|---|---|
| **Thư viện 90 mẫu**: xem trước ngay trên clip, chọn là tự bám lời thoại | **AI dựng giúp**: Claude đọc lời thoại, đặt graphic, nhạc, SFX; tự kiểm tra lỗi |
| [![Tự lái: thả video thô, nhận video hoàn chỉnh](anh/04-tu-lai.jpg)](anh/04-tu-lai.jpg) | [![Tạo style: clone phong cách từ video bất kỳ](anh/05-tao-style.jpg)](anh/05-tao-style.jpg) |
| **Tự lái**: thả video thô hoặc dùng thư mục tự động | **Tạo style**: clone phong cách từ video bất kỳ hoặc từ mô tả |

[![Xuất video 1080p, 720p, 4K, kèm khổ 1:1 và 16:9](anh/06-xuat-video.jpg)](anh/06-xuat-video.jpg)

**Xuất video** 720p, 1080p, 4K; xuất thêm khổ vuông 1:1 và ngang 16:9 cùng lúc, kèm ảnh bìa và phụ đề .srt.

## Bản quyền

Giấy phép MIT, © Nguyễn Tất Kiểm. Khi sao chép, sửa hoặc phát hành lại, giữ nguyên ghi công tác giả. Hướng dẫn sử dụng đầy đủ nằm trong tệp `README.md` bên trong gói cài.
