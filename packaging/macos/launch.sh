#!/bin/bash
# Chạy bởi "Cài đặt AI Video Studio.app": chép mã nguồn đi kèm ra thư mục tạm (vị trí tạm của app
# bị gỡ khi app thoát), rồi mở Terminal chạy setup-unix.sh để người dùng xem tiến trình và trả lời câu hỏi.
set -e
RES="$(cd "$(dirname "$0")" && pwd)"
[ -f "$RES/payload/setup-unix.sh" ] || { echo "Bộ cài bị thiếu tệp (payload/setup-unix.sh)." >&2; exit 2; }
WORK="$HOME/Library/Caches/AIVideoStudioInstaller"
rm -rf "$WORK"; mkdir -p "$WORK"
ditto "$RES/payload" "$WORK/payload"
C="$WORK/Cài đặt AI Video Studio.command"
cat > "$C" <<EOF
#!/bin/bash
cd "$WORK/payload" || exit 1
AVS_PAYLOAD="$WORK/payload/ai-video-studio" AVS_PAUSE=1 bash ./setup-unix.sh "\$@"
rc=\$?
rm -rf "$WORK/payload"
exit \$rc
EOF
chmod +x "$C" "$WORK/payload/setup-unix.sh"
open -a Terminal "$C"
