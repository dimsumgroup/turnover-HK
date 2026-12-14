#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# TurnOver (繁體中文版) macOS 編譯與打包腳本
#
# 用法：
#   ./build-mac.sh [選項]
#
# 選項：
#   --universal     編譯 Apple Silicon (arm64) + Intel (x86_64) 通用二進位檔
#   --strip         移除除錯符號以縮小檔案體積（適合發佈）
#   --skip-tests    跳過單元測試（加快本地打包速度）
#   --developer     建置為 TurnOver Developer.app（預設為 TurnOver.app）
#   --output <目錄> 輸出打包檔案的目錄（預設：./dist）
#   --help          顯示說明
#
# 環境變數：
#   TURNOVER_BUILD     建置暫存目錄（預設：~/Library/Developer/TurnOver/build）
#   TURNOVER_IDENTITY  程式碼簽署憑證名稱（預設："-" 即臨時簽署 ad-hoc）
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

UNIVERSAL=0
STRIP=0
SKIP_TESTS=0
DEVELOPER=0
OUTDIR="$ROOT/dist"

while [ $# -gt 0 ]; do
  case "$1" in
    --universal)  UNIVERSAL=1 ;;
    --strip)      STRIP=1 ;;
    --skip-tests) SKIP_TESTS=1 ;;
    --developer)  DEVELOPER=1 ;;
    --output)
      shift
      [ $# -gt 0 ] || { echo "build-mac.sh: --output 需要指定目錄路徑" >&2; exit 2; }
      OUTDIR="$1"
      ;;
    -h|--help)
      sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "build-mac.sh: 不支援的選項：${1}（使用 --help 查看說明）" >&2
      exit 2
      ;;
  esac
  shift
done

if [ "$(uname -s)" != "Darwin" ]; then
  echo "錯誤：此腳本必須在 macOS（含 Xcode 27 / macOS 27 SDK）上執行。" >&2
  exit 1
fi

export TURNOVER_BUILD="${TURNOVER_BUILD:-$HOME/Library/Developer/TurnOver/build}"
export TURNOVER_IDENTITY="${TURNOVER_IDENTITY:--}"
export TURNOVER_DEVELOPER="${DEVELOPER}"
export TURNOVER_DISABLE_UPDATES=1
if [ "${UNIVERSAL}" = 1 ]; then export TURNOVER_UNIVERSAL=1; fi
if [ "${STRIP}" = 1 ]; then export TURNOVER_STRIP=1; fi
if [ "${SKIP_TESTS}" = 1 ]; then export TURNOVER_SKIP_TESTS=1; fi

APPNAME="TurnOver"
if [ "${DEVELOPER}" = 1 ]; then APPNAME="TurnOver Developer"; fi
APP="${TURNOVER_BUILD}/${APPNAME}.app"

echo "==> 開始編譯 ${APPNAME}（universal=${UNIVERSAL}, strip=${STRIP}, skip_tests=${SKIP_TESTS}）"
./build.sh --no-install

if [ ! -d "${APP}" ]; then
  echo "錯誤：找不到編譯完成的應用程式：${APP}" >&2
  exit 1
fi

echo "==> 驗證繁體中文語系資源（zh-Hant.lproj）"
for required in \
  "$APP/Contents/Resources/zh-Hant.lproj/Localizable.strings" \
  "$APP/Contents/Resources/zh-Hant.lproj/InfoPlist.strings" \
  "$APP/Contents/Resources/zh-Hant.lproj/TurnOver Guide.txt"; do
  if [ ! -f "$required" ]; then
    echo "錯誤：缺少繁體中文語系檔案：$required" >&2
    exit 1
  fi
done
echo "    繁體中文語系資源驗證通過。"

VERSION=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$APP/Contents/Info.plist" 2>/dev/null || echo "2.0")
BUILDNUM=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleVersion' "$APP/Contents/Info.plist" 2>/dev/null || echo "dev")
ARCH_LABEL="arm64"
if [ "$UNIVERSAL" = 1 ]; then
  ARCH_LABEL="universal"
else
  ARCH_LABEL="$(uname -m)"
fi

BASENAME="TurnOver-${VERSION}-build${BUILDNUM}-macOS-${ARCH_LABEL}-zh-Hant"
mkdir -p "$OUTDIR"
OUTDIR="$(cd "$OUTDIR" && pwd)"

ZIP_PATH="$OUTDIR/${BASENAME}.zip"
DMG_PATH="$OUTDIR/${BASENAME}.dmg"
CHECKSUM_PATH="$OUTDIR/SHA256SUMS.txt"

rm -f "$ZIP_PATH" "$DMG_PATH" "$CHECKSUM_PATH"

echo "==> 打包 ZIP：$ZIP_PATH"
ditto -c -k --sequesterRsrc --keepParent "$APP" "$ZIP_PATH"

echo "==> 打包 DMG：$DMG_PATH"
STAGE="$(mktemp -d "${TMPDIR:-/tmp}/turnover-dmg.XXXXXX")"
trap 'rm -rf "$STAGE"' EXIT
ditto "$APP" "$STAGE/$APPNAME.app"
ln -s /Applications "$STAGE/Applications"
if [ -f "$ROOT/Resources/TurnOver Guide zh-Hant.txt" ]; then
  cp "$ROOT/Resources/TurnOver Guide zh-Hant.txt" "$STAGE/使用指南（繁體中文）.txt"
fi

hdiutil create \
  -volname "$APPNAME $VERSION" \
  -srcfolder "$STAGE" \
  -ov \
  -format UDZO \
  "$DMG_PATH"

echo "==> 產生 SHA-256 校驗碼：$CHECKSUM_PATH"
(
  cd "$OUTDIR"
  shasum -a 256 "$(basename "$ZIP_PATH")" "$(basename "$DMG_PATH")" > "$CHECKSUM_PATH"
)

echo ""
echo "==> 編譯與打包完成！"
ls -lh "$ZIP_PATH" "$DMG_PATH" "$CHECKSUM_PATH"
echo ""
echo "安裝說明："
echo "  1. 開啟 $(basename "${DMG_PATH}") 並將「${APPNAME}.app」拖曳至「應用程式 (Applications)」資料夾。"
echo "  2. 如為臨時簽署（ad-hoc）版本，首次開啟前請在終端機執行："
echo "     xattr -cr \"/Applications/${APPNAME}.app\""
echo "  3. 開啟 ${APPNAME} 並依歡迎畫面授予「輔助使用」與「輸入監控」權限。"
