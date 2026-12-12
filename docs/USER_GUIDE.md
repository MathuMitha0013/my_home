# MY HOME — Agent User Guide

**MY HOME** is a 100% offline-first real estate brokerage assistant designed for agents and brokers. Every property, client, photo, document, PDF brochure, reminder, and brokerage record stays privately on your phone with zero internet connection required.

---

## 1. Quick Start
1. **Launch & Onboarding**: Review the 3 quick slides (or tap **Skip**) and unlock with the default demo PIN (`1234`) until you configure your own App Lock in **More → App lock**.
2. **Switch Language / Theme**: Go to **More → Settings** to choose **English** or **தமிழ்**, **Light / Dark / System** theme, currency grouping (`₹12,50,000` vs plain digits), and default area unit (`Cents`, `Sq.ft`, `Acres`, `Grounds`).

## 2. Managing Properties
- **Add a Property**: Tap the **`+`** center button on the bottom navigation bar (or **Add property** on Home), choose a built-in category (**Land**, **Plots**, **Independent houses**, **Apartments**, **Rental houses**, **Commercial**) or create your own custom category with custom fields under **More → Settings → Custom categories**.
- **Units & Pricing**: Area converts automatically between Cents, Sq.ft, Acres, and Grounds (`1 cent = 435.6 sq.ft`). Private fields marked with a lock badge (**Owner contact**, **Internal remarks**, **Negotiation price**, **Brokerage %**) are strictly excluded from customer PDFs.
- **Media & GPS**: Attach compressed site photos, site videos (with automatic thumbnail preview), legal documents (Patta, Chitta, EC, Deed), and offline GPS coordinates.

## 3. Customers, Owners & Smart Matching
- Manage buyers/tenants (**Customers**) and sellers/landlords (**Owners**) in the **Customers** tab.
- Every Customer shows ranked matching properties (`0–100%` score) across Category, Budget, Location, Area, Facing, Bank loan, and Additional requirements. Adjust global weights or per-customer overrides using the **Matching weights** sheet, or filter with **Full matches only**.

## 4. Search, Filter & Compare
- Search offline across property codes (`MH-YYYY-NNNNN`), villages, cities, owners, notes, and Tamil keywords in **Search**.
- Filter by Category, District, Location/Village, Area range, Price, Facing, Bank loan, Legal docs, or Date added.
- Select **2 to 5 properties** to compare side-by-side (`Differences only` highlights only differing attributes).

## 5. PDF Brochures & WhatsApp Sharing
- Open **PDF Wizard** from a property or the Compare screen and select **Single property**, **Compare sheet**, **Brochure**, or **Internal sheet**.
- Customize your business name, tagline, phone, and logo in **More → Settings → PDF branding**.
- Customer reports always redact private owner/brokerage fields; **Internal** reports add a `CONFIDENTIAL` watermark.

## 6. Reminders, Site Visits & Brokerage
- Open **More → Reminders and visits** (or **Brokerage**) for the 3-tab Schedule hub:
  - **Reminders**: Swipe right to mark Done (with Undo), swipe left to Snooze/Delete, or tap any reminder to edit.
  - **Site Visits**: Schedule visits linked to a property & customer, mark visited, rate **1–5 stars**, and record outcome feedback.
  - **Brokerage**: Track percentage or fixed commissions, record multiple part-payments (pending amount updates automatically), and filter expected/received/pending totals by year and month.

## 7. Security, Storage & Backup
- **App Lock (`More → App lock`)**: Set a **4-digit** or **6-digit PIN**, enable Fingerprint unlock, choose auto-lock delay (`Immediately`, `1 minute`, `5 minutes`), and automatically hide your app screen in Android Recents (`FLAG_SECURE`).
- **Storage Usage (`More → Storage usage`)**: View disk breakdown for Photos, Videos, Documents, Database, and Temporary Cache, and clear cache safely.
- **Encrypted Backup & Restore (`More → Backup and restore`)**:
  - Export a `.mhb` / `.myhome` ZIP containing a consistent `VACUUM INTO` database snapshot, settings/custom categories, and property media.
  - Optionally protect backups with a **password** (AES-256-GCM). *Keep your password safe—forgotten passwords cannot be recovered.*
  - Restoring verifies checksums and `PRAGMA integrity_check` in a temporary staging area and automatically rolls back if anything fails.

---

## 8. Release Signing Setup (For Play Store / Production Builds)
To sign release APKs/AABs with your own upload keystore (never commit keys to Git):
1. Generate a keystore with `keytool -genkey -v -keystore android/myhome-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias myhome`.
2. Create `android/key.properties` (already ignored by `.gitignore`):
   ```properties
   storePassword=YOUR_STORE_PASSWORD
   keyPassword=YOUR_KEY_PASSWORD
   keyAlias=myhome
   storeFile=../myhome-release.jks
   ```
3. Build R8-shrunk release outputs:
   ```sh
   flutter build apk --release
   flutter build appbundle
   ```
