#!/bin/bash
# Bấm đúp để cài AI Video Studio (mã nguồn đi kèm trong thư mục ẩn .payload của ổ đĩa này).
cd "$(dirname "$0")/.payload" || exit 1
AVS_PAYLOAD="$PWD/ai-video-studio" AVS_PAUSE=1 exec bash ./setup-unix.sh "$@"
