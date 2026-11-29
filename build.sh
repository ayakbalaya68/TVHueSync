#!/bin/zsh
# Builds TvHueSync from smali-project + audio/src and installs it on the TV.
# Usage: ./build.sh [--install]
set -e
cd "${0:A:h}"
SDK=~/Library/Android/sdk
AJ=$SDK/platforms/android-34/android.jar
BT=$SDK/build-tools/35.0.0
export JAVA_HOME=/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home
export PATH=$JAVA_HOME/bin:$PATH
TV=${TV:-192.168.88.5:5555}
VER=$(grep versionName smali-project/apktool.yml | sed -E "s/.*'(.*)'.*/\1/")
rm -rf build && mkdir -p build/classes build/dex
javac -source 8 -target 8 -bootclasspath $AJ -Xlint:-options -d build/classes audio/src/com/tvhuesync/app/*.java
$BT/d8 --release --min-api 24 --lib $AJ --output build/dex $(find build/classes -name '*.class')
apktool b -f smali-project -o build/unsigned.apk
(cd build/dex && mv classes.dex classes6.dex && zip -q -0 ../unsigned.apk classes6.dex)
$BT/zipalign -f -p 4 build/unsigned.apk build/aligned.apk
$BT/apksigner sign --ks ~/.android/debug.keystore --ks-pass pass:android --key-pass pass:android \
  --out apk/TvHueSync-$VER.apk build/aligned.apk
echo "Built apk/TvHueSync-$VER.apk"
if [[ "$1" == "--install" ]]; then
  adb connect $TV >/dev/null
  adb -s $TV install -r apk/TvHueSync-$VER.apk
fi
