#!/bin/sh
# Constrói a Rádio Logos a partir deste repositório.
# Precisa de Java (JDK 11+), curl, unzip e zip.
set -e
cd "$(dirname "$0")/.."
T=tools/bin; mkdir -p $T
[ -f $T/apktool.jar ] || curl -sSL -o $T/apktool.jar https://github.com/iBotPeaches/Apktool/releases/download/v2.10.0/apktool_2.10.0.jar
[ -f $T/signer.jar ]  || curl -sSL -o $T/signer.jar https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/uber-apk-signer-1.3.0.jar
[ -f $T/android.jar ] || curl -sSL -o $T/android.jar https://raw.githubusercontent.com/Sable/android-platforms/master/android-25/android.jar
if [ ! -d $T/d2j ]; then curl -sSL -o $T/d2j.zip https://github.com/pxb1988/dex2jar/releases/download/v2.4/dex-tools-v2.4.zip; unzip -q $T/d2j.zip -d $T/d2j; fi
D=$(ls -d $T/d2j/*/ | head -1)

# 1. Código Java (pt.clovi.*) -> classes2.dex
rm -rf build && mkdir -p build/classes
javac -source 8 -target 8 -bootclasspath $T/android.jar -cp $T/android.jar -d build/classes src/java/pt/clovi/*.java
(cd build/classes && jar cf ../clovi.jar pt)
sh $D/d2j-jar2dex.sh -f -o build/classes2.dex build/clovi.jar

# 2. App de rádio alterada (smali + recursos) -> APK
java -jar $T/apktool.jar b app -o build/unsigned.apk
(cd build && zip -q unsigned.apk classes2.dex)

# 3. Assinar
java -jar $T/signer.jar -a build/unsigned.apk -o build/signed
cp build/signed/*.apk build/Radio_Logos.apk
echo "Pronto: build/Radio_Logos.apk"
