#!/bin/sh
# Local build without Android build-tools: smali -> dex, pack.py, tools/align.py, apksigner.jar; key signing/oneglass.p12.
set -e
cd "$(dirname "$0")/.."
: "${SMALI_JARS:=$HOME/.local/share/smali-3.0.9}"
: "${APKSIGNER_JAR:=$HOME/.local/share/android-tools/android-15/lib/apksigner.jar}"
K=../../signing; P=$(cat $K/password.txt)
mkdir -p out
rm -f out/classes.dex
# smali exits 0 even when a file fails: its errors look like "file.smali[line,col] message"
log=$(java -cp "$SMALI_JARS/*" com.android.tools.smali.smali.Main a --api 26 -o out/classes.dex smali 2>&1) || true
if printf '%s\n' "$log" | grep -q '\.smali\['; then printf '%s\n' "$log" | grep '\.smali\['; echo "smali failed"; exit 1; fi
[ -s out/classes.dex ] || { echo "no classes.dex"; exit 1; }
python3 pack.py base out/classes.dex out/unsigned.apk
python3 tools/align.py out/unsigned.apk out/aligned.apk >/dev/null
java -jar "$APKSIGNER_JAR" sign --ks $K/oneglass.p12 --ks-type PKCS12 --ks-key-alias oneglass --ks-pass pass:$P --key-pass pass:$P --out out/ControlCenter.apk out/aligned.apk
echo out/ControlCenter.apk
