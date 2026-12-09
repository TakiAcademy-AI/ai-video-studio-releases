#!/bin/bash
# Điểm vào của tệp .run (makeself giải nén vào thư mục tạm rồi chạy tệp này).
cd "$(dirname "$0")" || exit 1
AVS_PAYLOAD="$PWD/ai-video-studio" exec bash ./setup-unix.sh "$@"
