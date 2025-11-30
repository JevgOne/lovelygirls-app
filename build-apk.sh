#!/bin/bash

echo "🔨 LovelyGirls Manager - Build APK"
echo "================================="
echo ""

# Check if Java is installed
if ! command -v java &> /dev/null; then
    echo "❌ Java není nainstalovaná!"
    echo ""
    echo "📥 Nainstalujte Java JDK 17:"
    echo "   macOS:  brew install openjdk@17"
    echo "   Web:    https://adoptium.net/"
    echo ""
    exit 1
fi

echo "✅ Java: $(java -version 2>&1 | head -1)"
echo ""

# Navigate to android directory
cd android || exit 1

# Make gradlew executable
chmod +x gradlew

# Build APK
echo "🏗️  Sestavuji APK..."
echo ""
./gradlew assembleDebug

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ APK úspěšně sestavena!"
    echo ""
    echo "📦 Soubor najdete zde:"
    echo "   $(pwd)/app/build/outputs/apk/debug/app-debug.apk"
    echo ""
    echo "📱 Jak nainstalovat:"
    echo "   1. Zkopírujte APK do telefonu"
    echo "   2. Otevřete soubor na telefonu"
    echo "   3. Povolte 'Instalaci z neznámých zdrojů'"
    echo "   4. Nainstalujte"
    echo ""

    # Open the folder
    open app/build/outputs/apk/debug/
else
    echo ""
    echo "❌ Chyba při sestavování APK"
    echo ""
    exit 1
fi
