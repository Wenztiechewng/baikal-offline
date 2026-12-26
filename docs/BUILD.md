# Rebuild Baikal Offline Plus

The current branch contains the recovered app-specific source structure from v1.5, with legacy classes in Smali and v1.5 features in Java. The signed release APK is used as a reference asset archive, so developers do not need to independently regenerate the 300 MB geospatial/model payload.

The public snapshot omits itinerary phone numbers. The original APK is not included or currently offered for download here. Supply a lawfully obtained copy separately. Reference SHA-256 (312,369,458 bytes):

`26872037e9ced9642ef31334f14e1845e3eec1692b8886fb84450e8c5b185352`

## Required tools

- Java 17 or 21; Python 3; unzip; Bash
- Android SDK API 35 platform and Build Tools 35.0.0 (aapt2, D8, zipalign and apksigner)
- Apktool 2.11.1 jar
- Eclipse ECJ 3.40.0 jar
- Compile-only Vosk Android 0.3.75 and JNA 5.18.1 classes.jar extracted from their AARs (the actual third-party implementation is in the legacy DEX).

Run from the repository root:

```bash
export ANDROID_JAR="$ANDROID_HOME/platforms/android-35/android.jar"
export ANDROID_BUILD_TOOLS="$ANDROID_HOME/build-tools/35.0.0"
export APKTOOL_JAR=/path/to/apktool_2.11.1.jar
export ECJ_JAR=/path/to/ecj-3.40.0.jar
export VOSK_JAR=/path/to/vosk/classes.jar
export JNA_JAR=/path/to/jna/classes.jar
# Use the previously signed v1.5 APK as the model/native-asset source:
./scripts/build.sh /path/to/BaikalOffline-Plus.apk
```

The output is an aligned APK at `dist/BaikalOffline-Plus-unsigned.apk`. To sign, configure your own keystore privately and sign it with `apksigner`, or pass the optional environment variables below.

```bash
export BAIKAL_KEYSTORE=/secure/private/key.jks
export BAIKAL_KEY_ALIAS=baikalplus
export BAIKAL_KEYSTORE_PASSWORD='...'
# Password values are never part of the repository.
./scripts/build.sh /path/to/BaikalOffline-Plus.apk
```

Only the owner's separately preserved signing key can produce a compatible update to the installed v1.5 package. Never commit it, its password, a build-system secret, or any user-specific authentication data.

The build recompiles the v1.5 Java additions with compile-only stubs; it assembles the recovered legacy classes using Apktool, retaining third-party classes from the reference binary. It then combines the two DEX files, fresh resources, reference assets, OCR overlays and unchanged 16 KB aligned native libraries.

## Testing

Verify `apksigner verify --verbose`, run the route-progress and TravelFeatureTest tests, and test install/launch, map tiles, text translation, OCR, voice recognition and GPS on real Android hardware. The development test was on host Java and Chromium, not a complete Android device test.
