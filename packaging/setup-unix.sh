#!/bin/bash
# Trình cài AI Video Studio cho macOS và Linux.
#   macOS : bấm đúp "Cài đặt AI Video Studio.command" trong file .dmg
#   Linux : bash AI-Video-Studio-<phiên bản>-linux.run
#   Một lệnh (cả hai):
#     curl -fsSL https://github.com/TakiAcademy-AI/ai-video-studio-releases/releases/latest/download/setup-unix.sh | bash
# Biến môi trường:
#   AVS_DIR      nơi cài (mặc định ~/ai-video-studio)
#   AVS_PAYLOAD  thư mục mã nguồn đi kèm (.dmg/.run đặt sẵn); không có thì tải bản mới nhất
#   AVS_YES=1    tự đồng ý mọi câu hỏi      AVS_NO_OPEN=1  không mở app khi cài xong
set -eo pipefail

RELEASES="TakiAcademy-AI/ai-video-studio-releases"
DEST="${AVS_DIR:-$HOME/ai-video-studio}"
OS="$(uname -s)"

say()  { printf '\033[1;35m▸\033[0m %s\n' "$*"; }
ok()   { printf '\033[1;32m✓\033[0m %s\n' "$*"; }
die()  { printf '\033[1;31m✗ %s\033[0m\n' "$*"; pause_end; exit 1; }
# Hỏi có/không (mặc định Có). Đọc từ bàn phím kể cả khi chạy qua "curl … | bash".
ask() {
  [ -n "$AVS_YES" ] && return 0
  local a=""
  printf '\033[1;33m?\033[0m %s [Y/n] ' "$1"
  { read -r a </dev/tty; } 2>/dev/null || { echo; return 0; }
  case "$a" in n|N|no|NO|k|K|khong|không) return 1;; esac
  return 0
}
pause_end() {
  [ -n "$AVS_PAUSE" ] || return 0
  printf '\nBấm Enter để đóng cửa sổ này… '
  { read -r _ </dev/tty; } 2>/dev/null || true
}
node_ok() { command -v node >/dev/null && [ "$(node -p 'process.versions.node.split(".")[0]' 2>/dev/null || echo 0)" -ge 18 ]; }
# Thư viện AI (faster-whisper → av, rembg → onnxruntime) chỉ có bản dựng sẵn cho Python 3.10–3.14;
# Python mới hơn (3.14, 3.15…) phải tự biên dịch và thường lỗi. Chọn một python hợp lệ, gắn làm "python3".
py_fit()  { "$1" -c 'import sys; sys.exit(not ((3, 10) <= sys.version_info[:2] <= (3, 14)))' 2>/dev/null; }
SHIM=""
pick_python() {
  local c p
  for c in python3.12 python3.13 python3.11 python3.10 python3 \
    /opt/homebrew/opt/python@3.12/bin/python3.12 /usr/local/opt/python@3.12/bin/python3.12; do
    p="$(command -v "$c" 2>/dev/null)" || continue
    py_fit "$p" || continue
    SHIM="${AVS_HOME:-$HOME/.ai-video-studio}/pybin"; mkdir -p "$SHIM"   # cố định: venv trỏ vào đây
    ln -sf "$p" "$SHIM/python3"; ln -sf "$p" "$SHIM/python"
    case ":$PATH:" in *":$SHIM:"*) ;; *) export PATH="$SHIM:$PATH";; esac
    return 0
  done
  return 1
}
py_ok()   { pick_python && python3 -c 'import ensurepip, venv' 2>/dev/null; }

cat <<'EOF'

  ╭──────────────────────────────────────────────╮
  │   🎬  AI Video Studio — trình cài đặt         │
  │   Tác giả: Nguyễn Tất Kiểm                    │
  │   Tặng khoá học AI: nguyentatkiem.com.vn/aiplusntk
  ╰──────────────────────────────────────────────╯

EOF
say "Sẽ cài vào: $DEST"

# ───────────────────────── 1. Công cụ cần có ─────────────────────────
CHROME=""
find_chrome() {
  local c
  for c in "${CHROME_PATH:-}" \
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" "$HOME/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
    "/Applications/Chromium.app/Contents/MacOS/Chromium" \
    /usr/bin/google-chrome /usr/bin/google-chrome-stable /usr/bin/chromium /usr/bin/chromium-browser /snap/bin/chromium; do
    [ -n "$c" ] && [ -x "$c" ] && { CHROME="$c"; return 0; }
  done
  return 1
}

if [ "$OS" = Darwin ]; then
  say "Kiểm tra công cụ (macOS)"
  if ! command -v brew >/dev/null; then
    for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$("$b" shellenv)" && break; done
  fi
  if ! command -v brew >/dev/null; then
    say "Cần Homebrew (trình cài công cụ miễn phí cho Mac) để cài ffmpeg, Node.js, Python."
    ask "Cài Homebrew bây giờ? Máy sẽ hỏi mật khẩu đăng nhập Mac" || die "Chưa có Homebrew. Cài tại https://brew.sh rồi chạy lại trình cài."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" </dev/tty
    for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$("$b" shellenv)" && break; done
    command -v brew >/dev/null || die "Cài Homebrew chưa xong. Mở lại trình cài để thử lại."
  fi
  PKGS=()
  command -v ffmpeg >/dev/null || PKGS+=(ffmpeg)
  node_ok || PKGS+=(node)
  py_ok || PKGS+=(python@3.12)
  if [ ${#PKGS[@]} -gt 0 ]; then
    say "Cài bằng Homebrew: ${PKGS[*]}"
    brew install "${PKGS[@]}"
    hash -r; pick_python || true
  fi
  if ! find_chrome; then
    say "Chưa có Google Chrome (dùng để render video)."
    if ask "Cài Google Chrome bằng Homebrew?"; then brew install --cask google-chrome; fi
  fi
elif [ "$OS" = Linux ]; then
  say "Kiểm tra công cụ (Linux)"
  SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
  NEED=0
  command -v ffmpeg >/dev/null || NEED=1
  node_ok && command -v npm >/dev/null || NEED=1
  py_ok && python3 -c 'import ensurepip, venv' 2>/dev/null || NEED=1
  if [ "$NEED" = 1 ]; then
    if command -v apt-get >/dev/null; then
      say "Cài ffmpeg, Node.js, Python bằng apt (cần mật khẩu sudo)"
      $SUDO apt-get update -qq
      $SUDO apt-get install -y ffmpeg python3 python3-venv python3-pip nodejs npm curl unzip
      if ! node_ok; then
        say "Node.js của hệ điều hành quá cũ (cần ≥ 18)."
        if ask "Cài Node.js 22 từ NodeSource?"; then
          curl -fsSL https://deb.nodesource.com/setup_22.x | $SUDO -E bash -
          $SUDO apt-get install -y nodejs
        fi
      fi
    elif command -v dnf >/dev/null; then
      say "Cài ffmpeg, Node.js, Python bằng dnf (cần mật khẩu sudo)"
      $SUDO dnf install -y ffmpeg-free nodejs npm python3 curl unzip || $SUDO dnf install -y ffmpeg nodejs npm python3 curl unzip
    elif command -v pacman >/dev/null; then
      say "Cài ffmpeg, Node.js, Python bằng pacman (cần mật khẩu sudo)"
      $SUDO pacman -S --needed --noconfirm ffmpeg nodejs npm python curl unzip
    elif command -v zypper >/dev/null; then
      say "Cài ffmpeg, Node.js, Python bằng zypper (cần mật khẩu sudo)"
      $SUDO zypper --non-interactive install ffmpeg nodejs npm python3 curl unzip
    else
      die "Không nhận ra trình quản lý gói. Tự cài: ffmpeg, Node.js ≥ 18 (kèm npm), Python ≥ 3.10 (kèm venv), rồi chạy lại."
    fi
    hash -r; pick_python || true
  fi
  if ! find_chrome; then
    say "Chưa có Google Chrome / Chromium (dùng để render video)."
    if command -v apt-get >/dev/null && [ "$(uname -m)" = x86_64 ] && ask "Tải và cài Google Chrome?"; then
      T="$(mktemp -d)"; curl -fL -o "$T/chrome.deb" https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
      $SUDO apt-get install -y "$T/chrome.deb"; rm -rf "$T"
    elif command -v dnf >/dev/null && ask "Cài Chromium?"; then $SUDO dnf install -y chromium
    elif command -v pacman >/dev/null && ask "Cài Chromium?"; then $SUDO pacman -S --needed --noconfirm chromium
    fi
  fi
else
  die "Hệ điều hành $OS chưa được hỗ trợ. Windows: dùng file .exe."
fi

command -v ffmpeg >/dev/null || die "Vẫn thiếu ffmpeg."
node_ok || die "Vẫn thiếu Node.js ≥ 18."
py_ok || die "Cần Python 3.10–3.14 (kèm venv). Python mới hơn chưa chạy được thư viện AI. Cài python3.12 rồi chạy lại."
find_chrome || die "Vẫn thiếu Google Chrome hoặc Chromium. Cài tại https://www.google.com/chrome/ rồi chạy lại."
export CHROME_PATH="$CHROME"
ok "ffmpeg · Node.js $(node -v) · $(python3 -V) · trình duyệt: $CHROME"

# ───────────────────────── 2. Chép mã nguồn ─────────────────────────
TMP=""
cleanup() { [ -n "$TMP" ] && rm -rf "$TMP"; return 0; }
trap cleanup EXIT
SRC="${AVS_PAYLOAD:-}"
if [ -z "$SRC" ]; then
  say "Tải bản mới nhất từ github.com/$RELEASES"
  URL="$(curl -fsSL "https://api.github.com/repos/$RELEASES/releases/latest" \
    | grep -o '"browser_download_url": *"[^"]*/ai-video-studio-[^"]*\.zip"' | head -1 | sed 's/.*"\(https[^"]*\)"$/\1/')"
  [ -n "$URL" ] || die "Không tìm thấy bản tải. Kiểm tra mạng rồi thử lại."
  TMP="$(mktemp -d)"
  curl -fL --progress-bar -o "$TMP/avs.zip" "$URL"
  if command -v unzip >/dev/null; then unzip -q "$TMP/avs.zip" -d "$TMP"; else python3 -m zipfile -e "$TMP/avs.zip" "$TMP"; fi
  SRC="$TMP/ai-video-studio"
fi
[ -f "$SRC/install.sh" ] || die "Bộ cài bị thiếu tệp ($SRC/install.sh)."

say "Chép AI Video Studio vào $DEST (giữ nguyên thư viện đã cài nếu là bản cập nhật)"
mkdir -p "$DEST"
if command -v rsync >/dev/null; then rsync -a "$SRC/" "$DEST/"; else cp -R "$SRC/." "$DEST/"; fi
[ "$OS" = Darwin ] && xattr -dr com.apple.quarantine "$DEST" 2>/dev/null || true
chmod +x "$DEST"/*.sh "$DEST"/scripts/*.sh 2>/dev/null || true

# ───────────────────────── 3. Cài thư viện + app ─────────────────────────
# venv cũ dựng bằng Python không hợp lệ (vd 3.15) → dựng lại
VPY="$DEST/scripts/.venv/bin/python"
if [ -e "$VPY" ] && ! py_fit "$VPY"; then say "Dựng lại thư viện Python (bản cũ dùng Python không hợp lệ)"; rm -rf "$DEST/scripts/.venv"; fi
bash "$DEST/install.sh" || die "Cài thư viện lỗi (xem dòng báo lỗi ở trên). Chạy lại trình cài để thử tiếp."

if [ "$OS" = Linux ]; then
  mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications"
  cat > "$HOME/.local/bin/ai-video-studio" <<EOF
#!/bin/bash
export CHROME_PATH="\${CHROME_PATH:-$CHROME}"
exec bash "$DEST/studio.sh" "\$@"
EOF
  chmod +x "$HOME/.local/bin/ai-video-studio"
  cat > "$HOME/.local/share/applications/ai-video-studio.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=AI Video Studio
Comment=Edit video bằng AI chạy trên máy
Exec=$HOME/.local/bin/ai-video-studio
Icon=$DEST/scripts/app/icon_1024.png
Terminal=true
Categories=AudioVideo;Video;AudioVideoEditing;
EOF
  command -v update-desktop-database >/dev/null && update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
  ok "Đã thêm AI Video Studio vào menu ứng dụng và lệnh: ai-video-studio"
fi

echo
ok "Cài xong AI Video Studio."
if [ "$OS" = Darwin ]; then
  echo "   Mở app \"AI Video Studio\" trong Launchpad hoặc ~/Applications. Kéo video vào icon app để tạo dự án."
  if [ -z "$AVS_NO_OPEN" ] && [ -d "$HOME/Applications/AI Video Studio.app" ] && ask "Mở AI Video Studio ngay?"; then
    open "$HOME/Applications/AI Video Studio.app"
  fi
else
  echo "   Mở từ menu ứng dụng (AI Video Studio), hoặc gõ lệnh: ai-video-studio"
  echo "   (Nếu gõ lệnh báo không thấy: đăng xuất rồi đăng nhập lại để nhận ~/.local/bin.)"
fi
echo "   Bật tính năng AI: cài Claude Code (https://docs.claude.com/claude-code) rồi chạy 'claude' một lần để đăng nhập."
pause_end
