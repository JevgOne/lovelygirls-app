# LovelyGirls Manager App - Návod k sestavení APK

## Co už je hotové ✅

- ✅ Projekt inicializován s Capacitor
- ✅ Android platforma přidána
- ✅ Všechny HTML soubory připraveny v `www/` složce
- ✅ Navigace mezi stránkami funguje
- ✅ Konfigurace Capacitoru dokončena

## Struktura projektu

```
lovelygirls-app/
├── www/
│   ├── index.html      (hlavní menu)
│   ├── calendar.html   (kalendář rezervací)
│   └── girls.html      (správa dívek)
├── android/            (nativní Android projekt)
├── capacitor.config.json
└── package.json
```

## Možnosti jak sestavit APK

### Varianta 1: Android Studio (doporučeno)

1. **Nainstalujte Android Studio**
   - Stáhněte z https://developer.android.com/studio
   - Nainstalujte včetně Android SDK

2. **Otevřete projekt**
   ```bash
   cd /Users/zen/Downloads/lovelygirls-app
   npx cap open android
   ```
   - Tím se otevře Android Studio s projektem

3. **Sestavte APK**
   - V Android Studio: `Build → Build Bundle(s) / APK(s) → Build APK(s)`
   - APK bude v `android/app/build/outputs/apk/debug/app-debug.apk`

### Varianta 2: Příkazová řádka (potřebuje Java JDK)

1. **Nainstalujte Java JDK 17**
   ```bash
   # macOS
   brew install openjdk@17

   # Nebo stáhněte z https://adoptium.net/
   ```

2. **Nastavte JAVA_HOME**
   ```bash
   export JAVA_HOME=/Library/Java/JavaVirtualMachines/temurin-17.jdk/Contents/Home
   ```

3. **Sestavte APK**
   ```bash
   cd /Users/zen/Downloads/lovelygirls-app/android
   ./gradlew assembleDebug
   ```

4. **APK najdete zde:**
   ```
   android/app/build/outputs/apk/debug/app-debug.apk
   ```

### Varianta 3: Online služba (bez instalace)

1. **Použijte Appetize.io nebo BrowserStack** pro testování v prohlížeči
2. **Nebo nahrajte projekt na GitHub** a použijte GitHub Actions pro build

## Testování v prohlížeči

Můžete také aplikaci testovat přímo v prohlížeči:

```bash
cd /Users/zen/Downloads/lovelygirls-app
npx http-server www -p 3000
```

Pak otevřete: http://localhost:3000

## Informace o aplikaci

- **Název:** LovelyGirls Manager
- **Package ID:** cz.lovelygirls.manager
- **Verze:** 1.0.0

## Funkce aplikace

1. **Hlavní menu** (`index.html`)
   - Navigace na Kalendář nebo Správu dívek

2. **Kalendář** (`calendar.html`)
   - Zobrazení týdenního/denního kalendáře
   - Drag & drop rezervace
   - Filtrování podle dívek (barevné kódování)
   - Aktuální časová čára

3. **Správa dívek** (`girls.html`)
   - Seznam dívek s vyhledáváním
   - Detaily profilu (rating, statistiky, služby)
   - Přidávání nových dívek
   - Barevné značení pro kalendář
   - Status management (active/pending/inactive)

## Problémy?

Pokud máte problémy se sestavením:

1. Zkontrolujte že máte nainstalovaný Java JDK 17
2. Zkontrolujte že máte Android SDK (přes Android Studio)
3. Zkuste synchronizovat Gradle: `cd android && ./gradlew sync`
4. Nebo mi napište a pomůžu vám

## Next steps

Po sestavení APK:
- Nainstalujte na Android telefon (povolit instalaci z neznámých zdrojů)
- Pro produkční release: podepište APK pomocí Android Studio
- Pro Google Play: sestavte AAB bundle místo APK
