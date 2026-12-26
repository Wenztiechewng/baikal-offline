#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
input="$(realpath "${1:?Usage: scripts/build.sh REFERENCE_APK}")"
: "${ANDROID_JAR:?Set ANDROID_JAR}" "${ANDROID_BUILD_TOOLS:?Set ANDROID_BUILD_TOOLS}" "${APKTOOL_JAR:?Set APKTOOL_JAR}" "${ECJ_JAR:?Set ECJ_JAR}" "${VOSK_JAR:?Set VOSK_JAR}" "${JNA_JAR:?Set JNA_JAR}"
mkdir -p work dist
rm -rf work/decoded work/stubclasses work/classes work/dex
mkdir -p work/stubclasses work/classes work/dex
java -jar "$APKTOOL_JAR" d -f -r "$input" -o work/decoded
# Use the legacy app and third-party classes from the reference, replacing our app-specific classes.
rm -rf work/decoded/smali/com/baikal/offline
mkdir -p work/decoded/smali/com/baikal
cp -a android/legacy-smali/com/baikal/offline work/decoded/smali/com/baikal/
rm -rf work/decoded/smali_classes2
cp -a assets-overlay/. work/decoded/assets/
java -jar "$APKTOOL_JAR" b -f work/decoded -o work/legacy.apk
java -jar "$ECJ_JAR" -source 1.8 -target 1.8 -proc:none -encoding UTF-8 -classpath "$ANDROID_JAR" -d work/stubclasses $(find android/stubs -name '*.java')
java -jar "$ECJ_JAR" -source 1.8 -target 1.8 -proc:none -encoding UTF-8 -classpath "$ANDROID_JAR:work/stubclasses:$VOSK_JAR:$JNA_JAR" -d work/classes $(find android/src -name '*.java')
"$ANDROID_BUILD_TOOLS/d8" --lib "$ANDROID_JAR" --classpath work/stubclasses --classpath "$VOSK_JAR" --classpath "$JNA_JAR" --min-api 24 --output work/dex $(find work/classes -name '*.class')
"$ANDROID_BUILD_TOOLS/aapt2" compile --dir android/res -o work/resources.zip
"$ANDROID_BUILD_TOOLS/aapt2" link -o work/base.apk -I "$ANDROID_JAR" --manifest android/AndroidManifest.xml work/resources.zip
cp work/base.apk work/unsigned.apk
python3 - <<'PY'
from pathlib import Path
from zipfile import ZipFile, ZIP_STORED, ZIP_DEFLATED
root=Path('work/decoded/assets')
with ZipFile('work/unsigned.apk','a') as z, ZipFile('work/legacy.apk') as legacy:
    z.writestr('classes.dex',legacy.read('classes.dex'),compress_type=ZIP_DEFLATED,compresslevel=1)
    z.write('work/dex/classes.dex','classes2.dex',compress_type=ZIP_DEFLATED,compresslevel=1)
    for p in sorted(root.rglob('*')):
        if p.is_file():
            z.write(p,'assets/'+p.relative_to(root).as_posix(),compress_type=ZIP_STORED if p.suffix=='.zip' else ZIP_DEFLATED,compresslevel=1)
    for p in Path('work/decoded/lib').rglob('*.so'):
        z.write(p,'lib/'+p.relative_to(Path('work/decoded/lib')).as_posix(),compress_type=ZIP_STORED)
PY
"$ANDROID_BUILD_TOOLS/zipalign" -P 16 -f 4 work/unsigned.apk dist/BaikalOffline-Plus-unsigned.apk
if [ -n "${BAIKAL_KEYSTORE:-}" ]; then
  : "${BAIKAL_KEY_ALIAS:?Set BAIKAL_KEY_ALIAS}" "${BAIKAL_KEYSTORE_PASSWORD:?Set BAIKAL_KEYSTORE_PASSWORD}"
  "$ANDROID_BUILD_TOOLS/apksigner" sign --ks "$BAIKAL_KEYSTORE" --ks-pass env:BAIKAL_KEYSTORE_PASSWORD --ks-key-alias "$BAIKAL_KEY_ALIAS" --out dist/BaikalOffline-Plus.apk dist/BaikalOffline-Plus-unsigned.apk
  "$ANDROID_BUILD_TOOLS/apksigner" verify --verbose dist/BaikalOffline-Plus.apk
fi
