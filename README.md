# 🎬 AI Video Studio — bản cài đặt

> **Tác giả: Nguyễn Tất Kiểm** · 🎁 **Tặng khoá học AI miễn phí:** <https://nguyentatkiem.com.vn/aiplusntk/>

Phần mềm edit video chạy ngay trên máy (**Windows 10/11**, **macOS** và **Linux**), có AI hỗ trợ. Dùng để làm Reels, TikTok, YouTube Shorts và video ngang YouTube.

- 28 gói style, 90 template có video xem trước, khoảng 200 khối hoạt ảnh HyperFrames.
- **Tự lái:** thả video thô vào, khoảng 2 phút sau có video hoàn chỉnh với phụ đề, b-roll, nhạc, SFX, ảnh bìa và caption.
- **Tạo style** bằng cách giải mã bất kỳ video nào bạn thích.
- AI dựng giúp bằng Claude, không cần API key riêng.

![Giao diện AI Video Studio: mẫu tự bám lời thoại trên timeline](anh/01-giao-dien.jpg)

## ⬇️ Tải về

**[Tải bản mới nhất](https://github.com/TakiAcademy-AI/ai-video-studio-releases/releases/latest)**, rồi chọn tệp ở mục **Assets**:

| Hệ điều hành | Tệp |
|---|---|
| Windows 10/11 (64-bit) | `AI-Video-Studio-<phiên bản>-win-x64-setup.exe` |
| macOS (chip Apple M1–M4 và Intel) | `AI-Video-Studio-<phiên bản>-mac.dmg` |
| Linux (Ubuntu, Debian, Fedora, Arch, openSUSE) | `AI-Video-Studio-<phiên bản>-linux.run` |
| Mã nguồn (cài thủ công) | `ai-video-studio-<phiên bản>.zip` |

Cần ổ đĩa còn trống khoảng 3 GB và có mạng trong lúc cài. Bộ cài tự tải thư viện AI và các công cụ còn thiếu (ffmpeg, Node.js, Python). Lần đầu mất khoảng 5–15 phút.

## Cài đặt trên Windows 10/11

1. Mở tệp `.exe` vừa tải về.
2. Nếu Windows hiện **"Windows protected your PC"**, bấm **More info**, rồi **Run anyway**. Cảnh báo này xuất hiện vì bộ cài chưa được ký số.
3. Bấm **Tiếp** tới khi bắt đầu cài. App được cài vào `C:\AI\ai-video-studio`, không cần quyền quản trị.
4. Một **cửa sổ đen** mở ra để cài ffmpeg, Node.js, Python và thư viện AI. Đợi tới khi báo **"Cài xong"**, rồi bấm phím bất kỳ để đóng.
5. Mở bằng lối tắt **AI Video Studio** ngoài Desktop hoặc trong Start Menu. Giữ cửa sổ đen (máy chủ) mở trong lúc dùng.

Cần có Google Chrome hoặc Microsoft Edge (Windows có sẵn Edge). Gỡ cài đặt: **Settings → Apps → AI Video Studio → Uninstall**. Dự án của bạn ở `%USERPROFILE%\.ai-video-studio` được giữ lại.

## Cài đặt trên macOS

1. Mở tệp `.dmg`, bấm đúp **Cài đặt AI Video Studio.command**.
2. Nếu macOS báo không mở được vì *không xác minh được nhà phát triển*: bấm **Xong**, mở **System Settings → Privacy & Security**, kéo xuống bấm **Open Anyway**, nhập mật khẩu rồi bấm **Open**. (macOS 14 trở về trước: bấm chuột phải vào tệp → **Open** → **Open**.)
3. Cửa sổ Terminal tự cài Homebrew, ffmpeg, Node.js, Python, Google Chrome (nếu máy chưa có) và thư viện AI. Khi được hỏi, bấm **Enter** để đồng ý; Homebrew sẽ hỏi mật khẩu đăng nhập Mac.
4. Cài xong, mở app **AI Video Studio** trong Launchpad hoặc `~/Applications`. Kéo video vào icon app là tạo dự án.

**Cách khác, không cần mở .dmg:** dán vào Terminal

```
curl -fsSL https://github.com/TakiAcademy-AI/ai-video-studio-releases/releases/latest/download/setup-unix.sh | bash
```

## Cài đặt trên Linux

```
bash AI-Video-Studio-<phiên bản>-linux.run
```

Bộ cài dùng `apt`, `dnf`, `pacman` hoặc `zypper` để cài ffmpeg, Node.js ≥ 18, Python ≥ 3.10 và Chrome/Chromium nếu còn thiếu (sẽ hỏi mật khẩu `sudo`). App được cài vào `~/ai-video-studio`, có mục **AI Video Studio** trong menu ứng dụng và lệnh `ai-video-studio`. Cũng có thể cài bằng lệnh `curl … | bash` ở mục macOS.

## Bật tính năng AI (nên có)

Cài **Claude Code CLI** theo <https://docs.claude.com/claude-code>, rồi chạy `claude` một lần để đăng nhập. App dùng tài khoản Claude của bạn. Không có Claude thì app vẫn edit, dùng mẫu và render bình thường.

## Cập nhật bản mới

Tải bộ cài mới và chạy lại như lần đầu. Thư viện đã cài được giữ lại nên lần sau nhanh hơn. Dự án và cài đặt của bạn nằm ở `~/.ai-video-studio`, không bị mất.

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
