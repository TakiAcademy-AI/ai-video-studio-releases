#!/bin/bash
# Dựng AI-Video-Studio-<phiên bản>-mac.dmg đã ký Developer ID + Apple notarize.
# DMG chứa "Cài đặt AI Video Studio.app" (mã nguồn nằm trong app) và tệp hướng dẫn.
#
# usage: bash packaging/macos/build-signed-dmg.sh --src <thư mục chứa ai-video-studio/> --version 2026.12.09
#          [--out out] [--identity "Developer ID Application: …"] [--profile AVS_NOTARY] [--no-notarize]
#   --src       thư mục đã giải nén ai-video-studio-<tag>.zip (có ai-video-studio/install.sh)
#   --profile   hồ sơ notarytool (một lần: xcrun notarytool store-credentials AVS_NOTARY --apple-id … --team-id …)
#               Trên CI có thể dùng biến NOTARY_KEY_PATH/NOTARY_KEY_ID/NOTARY_ISSUER (API key App Store Connect).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; PKG="$(cd "$HERE/.." && pwd)"
SRC=""; VER=""; OUT="out"; IDENTITY=""; PROFILE="${AVS_NOTARY_PROFILE:-AVS_NOTARY}"; NOTARIZE=1
while [ $# -gt 0 ]; do case "$1" in
  --src) SRC="$2"; shift 2;; --version) VER="${2#v}"; shift 2;; --out) OUT="$2"; shift 2;;
  --identity) IDENTITY="$2"; shift 2;; --profile) PROFILE="$2"; shift 2;; --no-notarize) NOTARIZE=0; shift;;
  -h|--help) sed -n 2,10p "$0"; exit 0;; *) echo "không hiểu tham số: $1" >&2; exit 1;; esac; done
say() { printf '\033[1;35m▸\033[0m %s\n' "$*"; }
die() { printf '\033[1;31m✗ %s\033[0m\n' "$*" >&2; exit 1; }

[ -f "$SRC/ai-video-studio/install.sh" ] || die "--src phải chứa ai-video-studio/install.sh"
[ -n "$VER" ] || die "thiếu --version"
[ -n "$IDENTITY" ] || IDENTITY="$(security find-identity -v -p codesigning | sed -n 's/.*"\(Developer ID Application:[^"]*\)".*/\1/p' | head -1)"
[ -n "$IDENTITY" ] || die "Không thấy chứng chỉ 'Developer ID Application' trong keychain"
notary() {
  if [ -n "${NOTARY_KEY_PATH:-}" ]; then xcrun notarytool "$@" --key "$NOTARY_KEY_PATH" --key-id "$NOTARY_KEY_ID" --issuer "$NOTARY_ISSUER"
  else xcrun notarytool "$@" --keychain-profile "$PROFILE"; fi
}
say "Chứng chỉ: $IDENTITY"

mkdir -p "$OUT"; OUT="$(cd "$OUT" && pwd)"
STAGE="$(mktemp -d)"; ENT="$(mktemp -t avs-ent).plist"; trap 'rm -rf "$STAGE" "$ENT"' EXIT
APP="$STAGE/dmg/Cài đặt AI Video Studio.app"; mkdir -p "$STAGE/dmg"

# 1) App cài đặt: applet AppleScript + launch.sh + mã nguồn
say "Dựng app cài đặt"
osacompile -o "$APP" "$HERE/installer.applescript"
R="$APP/Contents/Resources"
install -m 755 "$HERE/launch.sh" "$R/launch.sh"
mkdir -p "$R/payload"
ditto "$SRC/ai-video-studio" "$R/payload/ai-video-studio"
install -m 755 "${AVS_SETUP_SCRIPT:-$PKG/setup-unix.sh}" "$R/payload/setup-unix.sh" # AVS_SETUP_SCRIPT: chỉ để thử
PNG="$SRC/ai-video-studio/scripts/app/icon_1024.png"
if [ -f "$PNG" ]; then
  IS="$STAGE/AppIcon.iconset"; mkdir -p "$IS"
  for s in 16 32 128 256 512; do
    sips -z $s $s "$PNG" --out "$IS/icon_${s}x${s}.png" >/dev/null
    sips -z $((s * 2)) $((s * 2)) "$PNG" --out "$IS/icon_${s}x${s}@2x.png" >/dev/null
  done
  iconutil -c icns "$IS" -o "$R/applet.icns"; rm -f "$R/Assets.car"
fi
PB=/usr/libexec/PlistBuddy; PL="$APP/Contents/Info.plist"
$PB -c "Set :CFBundleName 'Cài đặt AI Video Studio'" "$PL"
$PB -c "Delete :CFBundleIdentifier" "$PL" 2>/dev/null || true; $PB -c "Add :CFBundleIdentifier string vn.taki.aivideostudio.installer" "$PL"
$PB -c "Delete :CFBundleIconName" "$PL" 2>/dev/null || true
$PB -c "Set :CFBundleIconFile applet" "$PL" 2>/dev/null || $PB -c "Add :CFBundleIconFile string applet" "$PL"
$PB -c "Add :CFBundleShortVersionString string $VER" "$PL" 2>/dev/null || $PB -c "Set :CFBundleShortVersionString $VER" "$PL"
$PB -c "Add :CFBundleVersion string ${VER//./}" "$PL" 2>/dev/null || $PB -c "Set :CFBundleVersion ${VER//./}" "$PL"
xattr -cr "$APP"

# 2) Ký: hardened runtime + timestamp
cat > "$ENT" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>com.apple.security.automation.apple-events</key><true/>
</dict></plist>
EOF
say "Ký app cài đặt"
codesign --force --timestamp --options runtime --entitlements "$ENT" -s "$IDENTITY" "$APP"
codesign --verify --deep --strict "$APP"

# 3) Notarize + staple app (để app vẫn qua Gatekeeper khi bị chép ra khỏi DMG)
if [ "$NOTARIZE" = 1 ]; then
  say "Notarize app cài đặt…"
  ditto -c -k --keepParent "$APP" "$STAGE/app.zip"
  notary submit "$STAGE/app.zip" --wait --output-format json > "$STAGE/n1.json" || true
  cat "$STAGE/n1.json"; echo
  grep -q '"status" *: *"Accepted"' "$STAGE/n1.json" || {
    id="$(sed -n 's/.*"id" *: *"\([^"]*\)".*/\1/p' "$STAGE/n1.json" | head -1)"; [ -n "$id" ] && notary log "$id" || true
    die "Apple từ chối notarize app"; }
  xcrun stapler staple "$APP"
fi

# 4) DMG
cp "$HERE/HUONG-DAN.txt" "$STAGE/dmg/Đọc trước khi cài.txt"
DMG="$OUT/AI-Video-Studio-$VER-mac.dmg"; rm -f "$DMG"
say "Đóng gói $DMG"
hdiutil create -quiet -volname "AI Video Studio" -srcfolder "$STAGE/dmg" -ov -format UDZO -fs HFS+ "$DMG"
codesign --force --timestamp -s "$IDENTITY" "$DMG"
if [ "$NOTARIZE" = 1 ]; then
  say "Notarize DMG…"
  notary submit "$DMG" --wait
  xcrun stapler staple "$DMG"
  spctl -a -t open --context context:primary-signature -vv "$DMG"
fi
say "Xong: $DMG"
