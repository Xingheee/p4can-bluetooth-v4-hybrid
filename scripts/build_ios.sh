#!/usr/bin/env bash
# Build the v4.0.07-based iOS app with the official UI update 147 and Wi-Fi data path.
# Usage: scripts/build_ios.sh ["/path/to/P4-CAN-v4.0.07-unsigned.ipa"]
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
IPA="${1:-$HOME/Downloads/P4-CAN-v4.0.07-unsigned.ipa}"
OUTDIR="$ROOT/dist"
WORK="$ROOT/build/ios"
APP="$WORK/Payload/P4Bluetooth.app"
OUT="$OUTDIR/P4CAN-v4.0.09-ui147-wifi-unsigned.ipa"

[[ -f "$IPA" ]] || { echo "missing $IPA"; exit 1; }
"$ROOT/scripts/build_framework.sh"

rm -rf "$WORK"
mkdir -p "$WORK" "$OUTDIR"
/usr/bin/unzip -q "$IPA" -d "$WORK"
[[ -f "$APP/index.html" && -f "$APP/P4Bluetooth" && -f "$APP/Info.plist" ]] || { echo "unexpected IPA"; exit 1; }

[[ "$(shasum -a 256 "$APP/index.html" | awk '{print $1}')" == "5c2c1733f47eddd8fdaa338d085c33dcab1795fe98c24c4bab0d1c8bcb5621cc" ]] || { echo "unexpected base index"; exit 1; }
[[ "$(shasum -a 256 "$APP/P4Bluetooth" | awk '{print $1}')" == "e50d48814ed204a6d5d34dd29efbad4dadfe2ede8c97a0b4bbb0024b8e0fc20d" ]] || { echo "unexpected base binary"; exit 1; }
[[ "$(plutil -extract CFBundleShortVersionString raw "$APP/Info.plist")" == "4.0.07" ]] || { echo "unexpected base version"; exit 1; }

# official UI update 147 + the P4 Wi-Fi data-path row/sheet
python3 "$ROOT/scripts/inject_ui147_wifi.py" "$ROOT/web/ui147.html" "$ROOT/web/index.html"
cp "$ROOT/web/index.html" "$APP/index.html"

mkdir -p "$APP/Frameworks"
rm -rf "$APP/Frameworks/P4WiFiBridge.framework"
cp -R "$ROOT/build/P4WiFiBridge.framework" "$APP/Frameworks/P4WiFiBridge.framework"

PB=/usr/libexec/PlistBuddy
$PB -c "Set :CFBundleShortVersionString 4.0.09" "$APP/Info.plist"
$PB -c "Set :CFBundleVersion 55" "$APP/Info.plist"
$PB -c "Add :NSAppTransportSecurity dict" "$APP/Info.plist"
$PB -c "Add :NSAppTransportSecurity:NSAllowsArbitraryLoads bool true" "$APP/Info.plist"
$PB -c "Add :NSAppTransportSecurity:NSAllowsLocalNetworking bool true" "$APP/Info.plist"
$PB -c "Add :NSLocalNetworkUsageDescription string 通过 P4-CAN 的 Wi-Fi 局域网 API 优先读取仪表与车控数据；Wi-Fi 与蓝牙可同时连接。" "$APP/Info.plist"
$PB -c "Add :P4WiFiBridgeVersion string 1.2" "$APP/Info.plist"
$PB -c "Add :P4UIPatch string ui147+capybara" "$APP/Info.plist"
plutil -lint "$APP/Info.plist" >/dev/null

cp "$APP/P4Bluetooth" "$ROOT/build/P4Bluetooth.4.0.07.original"
python3 - "$APP/P4Bluetooth" <<'PY'
import sys, lief
p=sys.argv[1]
b=lief.MachO.parse(p).at(0)
path='@executable_path/Frameworks/P4WiFiBridge.framework/P4WiFiBridge'
if path not in [l.name for l in b.libraries]:
    b.add_library(path); b.write(p); print('added',path)
PY

/usr/bin/otool -L "$APP/P4Bluetooth" | grep -q 'P4WiFiBridge.framework/P4WiFiBridge'
/usr/bin/dyld_info -dependents "$APP/P4Bluetooth" | grep -q 'P4WiFiBridge.framework/P4WiFiBridge'
file "$APP/P4Bluetooth" "$APP/Frameworks/P4WiFiBridge.framework/P4WiFiBridge"

rm -f "$OUT" "$OUT.sha256"
python3 - "$WORK" "$OUT" <<'PY'
import sys, zipfile
from pathlib import Path
work,out=sys.argv[1],sys.argv[2]
with zipfile.ZipFile(out,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=6) as zf:
    for p in sorted(Path(work,'Payload').rglob('*')):
        if p.is_file(): zf.write(p,p.relative_to(work).as_posix())
PY
/usr/bin/unzip -tq "$OUT" >/dev/null
H=$(shasum -a 256 "$OUT" | awk '{print $1}')
printf '%s  %s\n' "$H" "$(basename "$OUT")" > "$OUT.sha256"
echo "IPA: $OUT"; echo "SHA256: $H"; ls -lh "$OUT"
