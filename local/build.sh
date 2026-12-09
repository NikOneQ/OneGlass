#!/bin/sh
# Local build of OneGlass without Gradle (aapt2 can't run under proot on ARM):
# javac the app sources + an R.java generated from the released APK's public ids, d8, and put the dex into
# the released APK of the same version (dist/OneGlass-<v>.apk, resources unchanged), signed with signing/oneglass.p12.
# Only Java changes are possible this way; resource changes need the GitHub Actions build.
set -e
C=$(cd "$(dirname "$0")/.." && pwd); T=$HOME/.local/share/oneglass-build; AT=$HOME/.local/share/android-tools
AJ=$AT/android-35/android.jar; XP=$T/xposed-api-82.jar
V=$(sed -n 's/.*versionName "\(.*\)"/\1/p' $C/app/build.gradle); BASE=$C/dist/OneGlass-$V.apk
[ -f "$BASE" ] || BASE=$(ls $C/dist/OneGlass-*.apk | tail -1)
W=$(mktemp -d)
java -jar $HOME/.local/share/apktools/apktool.jar d -f -r -s -o $W/apk $BASE >/dev/null 2>&1
java -jar $HOME/.local/share/apktools/apktool.jar d -f -s -o $W/res $BASE >/dev/null 2>&1
mkdir -p $W/gen/com/monotonnoe/oneglass
awk 'BEGIN{print "package com.monotonnoe.oneglass;\npublic final class R {"}
  /<public /{ match($0,/type="[^"]*"/); t=substr($0,RSTART+6,RLENGTH-7); match($0,/name="[^"]*"/); n=substr($0,RSTART+6,RLENGTH-7);
    match($0,/id="[^"]*"/); i=substr($0,RSTART+4,RLENGTH-5); gsub(/[.:]/,"_",n); a[t]=a[t] "    public static final int " n " = " i ";\n" }
  END{for (t in a) print "  public static final class " t " {\n" a[t] "  }"; print "}"}' $W/res/res/values/public.xml > $W/gen/com/monotonnoe/oneglass/R.java
find $C/app/src/main/java $W/gen -name '*.java' > $W/src.txt
if ! javac -nowarn -encoding UTF-8 -source 17 -target 17 -cp $AJ:$XP -d $W/cls @$W/src.txt > $W/javac.log 2>&1; then
  grep -v '^warning\|^Note' $W/javac.log; echo "javac failed"; rm -rf $W; exit 1
fi
mkdir -p $W/dex
java -cp $AT/android-15/lib/d8.jar com.android.tools.r8.D8 --release --min-api 31 --lib $AJ --classpath $XP --output $W/dex $(find $W/cls -name '*.class')
cp $W/dex/classes.dex $W/apk/classes.dex
java -jar $HOME/.local/share/apktools/apktool.jar b -o $W/u.apk $W/apk >/dev/null
P=$(cat $C/signing/password.txt)
java -jar $AT/android-15/lib/apksigner.jar sign --ks $C/signing/oneglass.p12 --ks-type PKCS12 --ks-key-alias oneglass --ks-pass pass:$P --key-pass pass:$P --out $C/local/OneGlass-$V-local.apk $W/u.apk
rm -rf $W; echo built $C/local/OneGlass-$V-local.apk
