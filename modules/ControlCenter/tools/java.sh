#!/bin/sh
# Compiles classes from patch/*.java into smali/: javac (--release 8) against android.jar, the Xposed API and
# compile-only stubs made from smali/ itself (tools/smali2stubs.py), then d8 --debug and baksmali.
# Usage: tools/java.sh NotifCenter NcLayout ...   (class names; each class's old smali, inner classes too, is replaced)
# Needs: ANDROID_JAR, XPOSED_JAR, D8_JAR (r8/d8), SMALI_JARS (folder with the smali 3.0.9 jars).
set -e
cd "$(dirname "$0")/.."
: "${ANDROID_JAR:=$HOME/.local/share/android-tools/android-35/android.jar}"
: "${XPOSED_JAR:=$HOME/.local/share/oneglass-build/xposed-api-82.jar}"
: "${D8_JAR:=$HOME/.local/share/android-tools/android-15/lib/d8.jar}"
: "${SMALI_JARS:=$HOME/.local/share/smali-3.0.9}"
[ $# -gt 0 ] || { echo "usage: $0 Class..."; exit 1; }
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
P=dev/flexy/controlcenter
skip=""; srcs=""
for n in "$@"; do skip="$skip --skip $P/$n"; srcs="$srcs patch/$n.java"; done
python3 tools/smali2stubs.py smali "$W/stubs" $skip >/dev/null
javac -nowarn -encoding UTF-8 --release 8 -cp "$ANDROID_JAR:$XPOSED_JAR:$W/stubs" -d "$W/cls" $srcs 2>&1 | grep -v '^Note:\|^warning:\|warnings\?$' || true
[ -n "$(find "$W/cls" -name '*.class' 2>/dev/null)" ] || { echo "javac failed"; exit 1; }
for n in "$@"; do [ -f "$W/cls/$P/$n.class" ] || { echo "javac failed ($n)"; exit 1; }; done
mkdir -p "$W/dex"
java -cp "$D8_JAR" com.android.tools.r8.D8 --debug --min-api 26 --lib "$ANDROID_JAR" --classpath "$XPOSED_JAR" \
    --classpath "$W/stubs" --output "$W/dex" $(find "$W/cls" -name '*.class')
java -cp "$SMALI_JARS/*" com.android.tools.smali.baksmali.Main d -o "$W/smali" "$W/dex/classes.dex"
for n in "$@"; do rm -f "smali/$P/$n.smali" smali/$P/"$n"\$*.smali; done
cp "$W/smali/$P/"*.smali "smali/$P/"
echo "compiled: $*"
