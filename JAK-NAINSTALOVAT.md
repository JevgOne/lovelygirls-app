# 📱 Jak nainstalovat LovelyGirls Manager App

## ✅ DVĚ MOŽNOSTI instalace

---

## 🌐 VARIANTA 1: PWA (DOPORUČENO - bez APK!)

**Progressive Web App - instaluje se přímo z webu, funguje jako nativní aplikace**

### Krok 1: Nahrát na web

Nahrajte celou složku `www/` na jakýkoliv webhosting:

**A) Vercel (ZDARMA, nejjednodušší):**
```bash
cd /Users/zen/Downloads/lovelygirls-app
npm install -g vercel
vercel --prod
```

**B) Netlify Drop:**
- Jděte na https://app.netlify.com/drop
- Přetáhněte složku `www/` do okna
- Hotovo! Dostanete URL jako `https://xxxxx.netlify.app`

**C) GitHub Pages:**
```bash
cd /Users/zen/Downloads/lovelygirls-app
git init
git add .
git commit -m "Initial commit"
gh repo create lovelygirls-manager --public --source=. --push
# Pak v Settings → Pages zapněte GitHub Pages
```

### Krok 2: Instalace do mobilu

1. **Otevřete URL v mobilu** (např. https://lovelygirls-manager.vercel.app)
2. **Android Chrome:**
   - Klikněte na menu (⋮)
   - "Přidat na plochu" nebo "Install app"
3. **iPhone Safari:**
   - Klikněte na "Sdílet" (⎙)
   - "Přidat na plochu"

✅ **Hotovo!** Aplikace se nainstaluje jako normální aplikace

---

## 📦 VARIANTA 2: APK (klasická Android aplikace)

### Předpoklady:
- Java JDK 17
- Android Studio

### Krok 1: Nainstalujte Android Studio
- Stáhněte z https://developer.android.com/studio
- Nainstalujte včetně Android SDK

### Krok 2: Otevřete projekt
```bash
cd /Users/zen/Downloads/lovelygirls-app
npx cap open android
```

### Krok 3: Sestavte APK
V Android Studio:
1. `Build → Build Bundle(s) / APK(s) → Build APK(s)`
2. Počkejte na dokončení
3. APK najdete v: `android/app/build/outputs/apk/debug/app-debug.apk`

### Krok 4: Sdílení APK

**A) Nahrajte na Google Drive/Dropbox:**
```bash
# APK je v:
/Users/zen/Downloads/lovelygirls-app/android/app/build/outputs/apk/debug/app-debug.apk

# Nahrajte ho na Google Drive a sdílejte link
```

**B) Pošlete přímo:**
- AirDrop (macOS → iPhone)
- Email
- WhatsApp

### Krok 5: Instalace na Android
1. Stáhněte APK na telefon
2. Otevřete soubor
3. Povolte "Instalaci z neznámých zdrojů"
4. Klikněte "Nainstalovat"

---

## 🚀 RYCHLÝ START (PWA za 2 minuty)

### 1. Nahrajte na Vercel:
```bash
cd /Users/zen/Downloads/lovelygirls-app
npx vercel --prod
```

### 2. Otevřete URL v mobilu a nainstalujte

**To je vše!** 🎉

---

## ❓ Porovnání

| Vlastnost | PWA | APK |
|-----------|-----|-----|
| Instalace | ✅ Jednoduchá (přes web) | ⚠️ Složitější (Android Studio) |
| Velikost | ✅ ~500 KB | ⚠️ ~5-10 MB |
| Aktualizace | ✅ Automatické | ⚠️ Ruční |
| Offline | ✅ Ano | ✅ Ano |
| Vzhled | ✅ Jako nativní | ✅ Nativní |
| iOS podpora | ✅ Ano | ❌ Ne |
| Android | ✅ Ano | ✅ Ano |

**→ Doporučuji PWA (Varianta 1)!**

---

## 🆘 Potřebujete pomoc?

### Pro PWA:
1. Zkontrolujte že máte HTTPS (Vercel/Netlify to mají automaticky)
2. Otevřete DevTools (F12) → Console → zkontrolujte chyby

### Pro APK:
1. Zkontrolujte Java: `java -version` (potřebujete JDK 17)
2. Zkontrolujte Android SDK v Android Studio

---

## 📧 Kontakt

Pokud máte problémy, napište mi a pomůžu vám!
