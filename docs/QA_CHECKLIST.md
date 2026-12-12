# MY HOME — Manual QA & Release Checklist

Use this verification checklist before signing off a production release on Android devices (`MASTER_SPEC.md` §§21–22).

## 1. Offline & Airplane Mode
- [ ] Turn on **Airplane Mode** (Wi-Fi and mobile data off).
- [ ] Launch app fresh: confirm Home Dashboard renders `0` counts cleanly with zero fake seed data.
- [ ] Create a Property with photos, video, document, GPS coordinates, and custom category fields.
- [ ] Create Customers and Owners, link properties, verify Matching percentages and `Full matches only`.
- [ ] Search via FTS5 (English + Tamil keywords), filter, sort, and compare 2–5 properties.
- [ ] Generate Customer PDF (verify Owner Contact, Remarks, Negotiation Price, and Brokerage % are stripped) and Internal PDF (`CONFIDENTIAL` watermark).
- [ ] Create, edit, complete, undo, snooze, and delete Reminders; schedule Site Visits and add 1–5 feedback; record Brokerage part-payments and filter by month/year.
- [ ] Create a password-encrypted `.mhb`/`.myhome` backup, delete records, restore the backup, and verify full data & media recovery.

## 2. Persistence & Process Death
- [ ] Force-stop the app from Android System Settings after creating Properties, Customers, Reminders, and Settings changes.
- [ ] Reopen MY HOME and verify all records, theme, language (English/Tamil), PIN lock setting, and scheduled reminders remain intact.
- [ ] Reboot the Android device and confirm pending reminder alarms still fire via `ScheduledNotificationBootReceiver`.

## 3. Permissions & Edge Cases
- [ ] **Android 13+ (`POST_NOTIFICATIONS`)**: Deny notification permission -> verify in-app notice appears without crash; re-enable in Settings -> reschedule succeeds.
- [ ] **Android 12+ (`SCHEDULE_EXACT_ALARM`)**: Revoke Alarms & Reminders exact alarm access -> verify fallback to inexact scheduling displays the user warning toast cleanly.
- [ ] **Camera / Photos / Location**: Deny camera/storage/GPS permissions -> verify graceful fallback message with zero crashes; grant permission and retry.
- [ ] **Low Storage**: Attempt media copy or backup under low disk conditions -> verify `Storage low` / safe failure message leaves existing database untouched.
- [ ] **Corrupted / Wrong-Password Restore**: Pick a tampered ZIP or enter wrong password -> verify checksum/auth rejection leaves live database & media completely untouched.

## 4. Security & Privacy
- [ ] Enable App Lock (try both **4-digit** and **6-digit** PIN + Fingerprint unlock).
- [ ] Verify `'1234'` is rejected once a custom PIN is saved.
- [ ] Trigger 3 wrong PINs -> verify `30s` lockout; 3 more wrong PINs -> verify `60s` progressive lockout.
- [ ] Open Android Recents switcher while App Lock is enabled -> verify screen preview is blacked out (`FLAG_SECURE`).
- [ ] Background app for the configured lock delay (`Immediately`, `1 minute`, `5 minutes`) -> verify return prompts PIN/Biometric lock.
- [ ] Verify `/dev/gallery` is inaccessible in release builds (`kDebugMode` only).

## 5. Accessibility, Localization & Display
- [ ] Test **Tamil (`தமிழ்`)** UI across all screens, PDF exports (`NotoSansTamil`), and FTS5 Tamil search.
- [ ] Toggle **Dark Mode** and verify contrast on cards, forms, and PDF previews.
- [ ] Set Android system **Font Scale to 200%** -> verify zero text clipping or button overflows.
- [ ] Rotate device (Portrait <-> Landscape) on lists, forms, media viewers, and compare tables.

## 6. Android OS & Performance Matrix
- [ ] Test on Android **10**, **12**, **13**, and **14+** (emulator or physical devices).
- [ ] Confirm smooth scrolling with 1,000+ properties and cold start `< 2 seconds` on release APK.
