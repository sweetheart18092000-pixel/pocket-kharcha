# PocketKharcha — Play Store Launch & Auto-Upload Guide

Ye step-by-step guide aapko zero se Google Play Store par apni pehli app live karne aur AdMob se earning start karne mein madad degi.

---

## Step 1: Google AdMob Account Banayein (Free)
1. [admob.google.com](https://admob.google.com) par jayein aur apni Gmail se account banayein.
2. **Apps → Add App** → Android select karein (abhi Play Store par nahi hai, "No" select karein).
3. App ka naam `PocketKharcha` rakhein. Aapko ek **App ID** milegi (`ca-app-pub-XXXX~YYYY`).
4. **Ad Units** mein 2 ad units banayein:
   - **Banner Ad** (ID copy karein)
   - **Interstitial Ad** (ID copy karein)
5. Ab app ke code mein sirf 2 jagah ye IDs paste karein:
   - `android/app/src/main/AndroidManifest.xml` → `com.google.android.gms.ads.APPLICATION_ID`
   - `lib/config/ad_config.dart` → `_prodBannerAdUnitId`, `_prodInterstitialAdUnitId`, aur `useTestAds = false` karein.

---

## Step 2: Google Play Console Account Banayein ($25 One-Time)
1. [play.google.com/console](https://play.google.com/console) par jayein aur **Personal** developer account create karein.
2. One-time **$25 USD** fee pay karein (international Debit/Credit card se, e.g., SadaPay, NayaPay, ya bank card).
3. Apna **CNIC / Passport** aur address verify karwayein (verification mein 2–7 din lag sakte hain).

---

## Step 3: Release Keystore Banayein (Sirf 1 Dafa)
Play Store par `.aab` upload karne ke liye signed release build chahiye hota hai. Antigravity mein hum ye command chala kar aapka keystore bana denge:

```bash
keytool -genkey -v -keystore android/app/upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```
Phir `android/key.properties` file banayein (ise kabhi public GitHub repo mein commit na karein):
```properties
storePassword=YOUR_PASSWORD
keyPassword=YOUR_PASSWORD
keyAlias=upload
storeFile=upload-keystore.jks
```

---

## Step 4: Play Store Par Pehli Dafa App Create Karein
1. Play Console → **Create App** → Name: `PocketKharcha: Budget Tracker`, Free, App.
2. `playstore_assets/` folder se ready-made files use karein:
   - **App Icon:** `playstore_assets/icon_512x512.png`
   - **Feature Graphic:** `playstore_assets/feature_graphic_1024x500.png`
   - **Title & Descriptions:** `playstore_assets/store_listing.md`
   - **Privacy Policy URL:** `playstore_assets/privacy_policy.html` ko GitHub Pages par host kar ke uska link paste karein.
3. **Closed Testing (12 Testers for 14 Days):**
   - Personal accounts par Google ki policy ke mutabiq 12 doston/family members ki Gmail add kar ke unse app install karwayein aur 14 din tak installed rakhein.
   - 14 din baad **Apply for Production** button unlock ho jayega!

---

## Step 5: Automatic Upload (Antigravity / GitHub Actions se)
Ek baar app Play Console par create ho jaye, to aage ke tamam updates automatically upload karne ke liye:
1. Play Console → **Users and permissions** → Google Cloud Service Account JSON key banayein aur usay Release permissions dein.
2. Apni GitHub repo ke **Settings → Secrets and variables → Actions** mein ye secrets add karein:
   - `PLAY_STORE_SERVICE_ACCOUNT_JSON`
   - `ANDROID_KEYSTORE_BASE64`
   - `ANDROID_STORE_PASSWORD`
   - `ANDROID_KEY_PASSWORD`
   - `ANDROID_KEY_ALIAS`
3. Ab jab bhi aap GitHub Actions mein **"Build & Upload to Google Play"** run karenge (ya Antigravity se trigger karwayenge), aapki app build ho kar **khud Play Store par upload** ho jayegi!
