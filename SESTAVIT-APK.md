# 📦 Jak sestavit APK

## 🚀 RYCHLÝ NÁVOD (5 minut)

### 1️⃣ Nainstalujte Javu (pokud nemáte):

```bash
# Stáhněte a nainstalujte z webu:
open https://adoptium.net/temurin/releases/?version=17

# Nebo pomocí Homebrew (pokud máte):
brew install openjdk@17
```

### 2️⃣ Sestavte APK:

```bash
cd /Users/zen/Downloads/lovelygirls-app
./build-apk.sh
```

### 3️⃣ APK najdete zde:

```
/Users/zen/Downloads/lovelygirls-app/android/app/build/outputs/apk/debug/app-debug.apk
```

---

## 📱 Jak nainstalovat APK do mobilu:

1. Zkopírujte `app-debug.apk` do telefonu
2. Otevřete soubor na telefonu
3. Povolte "Instalaci z neznámých zdrojů"
4. Klikněte "Nainstalovat"
5. ✅ **Máte aplikaci s ikonou!**

---

## 🔧 Pokud to nefunguje:

### Chyba: "Java not found"
→ Nainstalujte Javu z https://adoptium.net/

### Chyba: Permission denied
→ Spusťte: `chmod +x build-apk.sh`

### APK se nesestav
í
→ Zkontrolujte že máte Java 17 (ne 18, ne 11)
→ Spusťte: `java -version`

---

## ☁️ ALTERNATIVA - Online Build:

Pokud nechcete instalovat Javu, použijte:

1. **Appetize.io** - Build APK online
2. **GitHub Actions** - Automatické buildy
3. **Netlify/Vercel** - PWA verze (není APK, ale funguje stejně)

---

**PWA verze je JUŽ dostupná:**
```
https://inspiring-sorbet-474c57.netlify.app
```

Po "Přidat na plochu" to vypadá a funguje úplně stejně jako APK!
