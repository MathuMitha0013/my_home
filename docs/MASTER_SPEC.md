# MY HOME – Technical Master Spec

## 1. Product
- Name: MY HOME. Tagline: Your Property. Your Records. Your Business.
- Offline-first real estate property organizer and customer manager for individual agents, brokers and small agencies in India (Tamil Nadu).
- Platform: Android only. minSdk 24. targetSdk and compileSdk at the latest stable level Flutter supports.
- Languages: English and Tamil. Default currency INR with lakh/crore grouping (configurable).
- No login, no cloud, no Firebase. No internet needed for any core feature. Internet is only used by external apps (sharing, map links).
- Visual design (colors, spacing, components, screen layouts) comes from design/*.html and docs/design_tokens.json, not from this file.

## 2. Tech stack (fixed)
| Purpose | Package |
|---|---|
| State | flutter_riverpod |
| Navigation | go_router |
| Database | drift, drift_flutter (or sqlite3_flutter_libs), drift_dev, build_runner |
| IDs | uuid |
| Files | path_provider, path |
| Photos and videos | image_picker (capture and gallery), file_picker (PDF documents), video_player, video_thumbnail |
| Image processing | image |
| GPS | geolocator |
| Permissions | permission_handler |
| PDF | pdf, printing |
| Sharing | share_plus |
| Links | url_launcher |
| Notifications | flutter_local_notifications, timezone, flutter_timezone |
| Secure storage | flutter_secure_storage |
| App lock | local_auth |
| Backup | archive, cryptography, crypto |
| Formatting | intl, flutter_localizations |
| Testing | flutter_test, integration_test, mocktail |

Use flutter pub add so versions resolve compatibly. Add no other dependency without approval.

## 3. Architecture
Feature-first Clean Architecture:

    lib/
      core/        (theme, constants, errors, utils, widgets, l10n, router)
      data/        (drift database, DAOs, repository implementations, file storage service, demo/)
      domain/      (entities, repository interfaces, use cases, value objects)
      features/
        dashboard/ properties/ property_form/ media/ owners/ customers/
        search/ matching/ comparison/ pdf/ sharing/ reminders/
        brokerage/ backup/ settings/ security/
      main.dart
    test/  integration_test/  docs/

Rules: UI never touches Drift directly. UI calls Riverpod providers, providers call use cases, use cases call repository interfaces, repositories use DAOs. Every repository method returns a typed result or throws a typed AppException. No print; use a small logger. All user-facing errors are friendly and localized. Files stay under about 400 lines.

## 4. Data rules (critical)
- IDs: UUID v4 primary keys. Also a human-readable property code (MH-2026-00001), generated inside a transaction from a counter in app_settings, unique and never reused.
- Money: integer paise (int64). Display with Indian grouping. Never use double for money.
- Area: stored in one canonical unit, square feet x 100 as integer (or Decimal).
  - 1 acre = 43,560 sq.ft = 100 cents
  - 1 cent = 435.6 sq.ft
  - 1 ground = 2,400 sq.ft
  - 1 sq.m = 10.7639 sq.ft
- The user picks one primary input unit per property. All other units are derived and read-only, recalculated from the canonical value, so they can never contradict each other. Unit tests must cover round trips.
- Dates: UTC (ISO-8601 or epoch ms), displayed in local time.
- Archive uses an archived_at column. Real delete removes the row and its media files (rows in one transaction, then file cleanup).
- PRAGMA foreign_keys = ON, explicit ON DELETE rules, indexes on every searched or joined column, schemaVersion with tested migrations.
- Seed data: the six default categories and their field definitions only. No demo properties in production.

## 5. Database tables
properties, property_categories, property_locations, property_measurements, property_prices, property_owners, property_owner_links, property_media, property_documents, property_features, custom_fields, custom_field_values, customers, customer_requirements, property_visits, customer_property_links, reminders, brokerage_records, app_settings, price_history, property_notes, and an FTS5 virtual table property_search_fts kept in sync by triggers.

One-to-one tables (location, measurements, prices) have a unique foreign key to properties. Brokerage supports multiple part-payments per record.

## 6. Enums (use exactly these)
- Status: available, reserved, sold, rented, on_hold, withdrawn
- Purpose: sale, rent, lease
- Facing: north, south, east, west, north_east, north_west, south_east, south_west
- Legal verification: not_checked, in_progress, verified, issue_found
- Reminder type: owner_followup, customer_followup, site_visit, legal_document, payment
- Brokerage payment: pending, partial, received. Commission type: fixed, percentage
- Customer-property interest: interested, shortlisted, visited, rejected
- Shortlisted is a flag on the property, not a status.

## 7. Categories and forms
Implement ONE schema-driven form engine. Each category is a list of sections and field definitions (key, label in en and ta, type, validation, unit, visibility rule). Field types: text, multiline, number, decimal, money, area (with unit), date, dropdown, multi-select chips, checkbox, phone, yes/no/unknown. The same engine renders user-created custom fields and custom categories.

Shared sections: Basic information (auto Property ID, name, category, purpose, status, description, added date); Location (state, district, taluk, city, village, street/area, pincode, landmark, GPS with "Use my location", map link); Pricing; Facilities; Documents; Owner; Internal remarks (private); Media; Notes.

Category-specific fields:
- Land: acres, cents, sq.ft, grounds, facing, road width, road access, land shape; guideline value, market value, asking price, negotiable price, price per cent and per sq.ft (auto, read-only), advance, brokerage; water, borewell, electricity, drainage, compound wall, nearby facilities; Patta, Chitta, Adangal, EC, FMB sketch, parent document, sale deed, approvals, legal verification status; bank loan availability, bank name, loan notes.
- Plots: plot number, layout name, area, dimensions, facing, road width, approval details, price, Patta, EC.
- Independent Houses: land area, built-up area, floors, BHK, bedrooms, bathrooms, parking, construction year, furnishing, facilities.
- Apartments: apartment name, flat number, floor, total floors, BHK, carpet area, built-up area, UDS, lift, parking, amenities, builder, RERA number.
- Rental Houses: BHK, monthly rent, deposit, maintenance, availability date, furnishing, lease duration, owner details.
- Commercial: commercial type, commercial area, carpet area, built-up area, floor, parking, electricity, sale price, rental price.

Validation: required fields marked; asking price greater than zero; phone 10 digits (optional +91); pincode 6 digits; latitude -90 to 90, longitude -180 to 180; negotiable price not above asking price; construction year between 1900 and the current year. Show errors at the field and scroll to the first error.

## 8. Property management
Paged list, detail view, edit, delete with confirmation, duplicate (copies data, not media, new code), favorite, shortlist, archive and unarchive, status change with history entry, price change recorded automatically in price_history, notes, visit history, media gallery.

## 9. Media and documents
- Capture photo, pick multiple photos, record video, pick video, pick PDF documents (with a document type label), captions, preview, delete.
- On import: copy into app-private storage files/properties/<propertyId>/{photos,videos,documents}/. Resize photos (max 2048 px long edge, JPEG quality about 85), create a 400 px thumbnail, create a video thumbnail.
- Store only the relative path, size, MIME type, caption, sort order and cover flag in the database. No binary files in the database.
- Handle gracefully: permission denied (explain and offer Settings), missing file (placeholder and remove-record action), low storage (check free space first), cancelled pickers, large videos (warn above 200 MB).

## 10. Owners and customers
- Owners: full name, phone, WhatsApp, address, notes, linked properties (one owner can have many). Call and WhatsApp open external apps. Phones are masked in lists (98******10) until tapped.
- Customers: name, phone, email, budget min and max, preferred category, district, village, required area with unit, facing preference, bank loan requirement, additional requirements, follow-up notes, visit history, linked properties with interest status.

## 11. Search
One search box queries SQLite (FTS5 plus indexed columns): property name, code, category, district, city, village, owner name, phone, price and area text. Debounce 300 ms. Filters: category, location, budget range, area range with unit, facing, loan availability, legal documents available, status, added-date range. Sorting: newest, oldest, price low-high, price high-low, area, name. Recent searches stored locally, result count, paging. Must stay fast with 10,000 properties (add a test).

## 12. Customer matching
1. Mandatory criteria (defaults: category, budget max, district). A property failing any mandatory criterion is never a "Full match"; it is a "Partial match" with the failed criteria shown, or hidden by a toggle.
2. Weighted score 0-100 over budget, location, category, area, facing, bank loan, additional requirements. Default weights configurable in Settings and per customer; weights are normalized to total 100.
3. Budget tolerance configurable (default 10% above maximum counts as near match).
4. Every result shows match reasons as chips.
5. Only available properties are matched by default.
Unit-test each criterion, mandatory failure and weight normalization.

## 13. Comparison
Select 2-5 properties (enforce limits with a clear message). Side-by-side table: location, category, area, asking price, price per unit, facing, road width, water, electricity, bank loan, legal documents. Highlight best value and differences. Export to PDF under the same privacy rules as customer PDFs.

## 14. PDF generator
Types: Single Property Report, Comparison Report, Professional Brochure (customer-facing) and Internal Report (agent only, marked CONFIDENTIAL).

Flow: choose type, select fields with grouped checkboxes (plus "reset to safe defaults"), select photos and the cover, preview (printing PdfPreview), then share, save or print.

Selectable fields: property name, location, city, village, area, guideline value, market value, asking price, owner contact, bank loan, legal documents, photos, video thumbnail, Google Maps link, additional notes.

Privacy policy (one central class with unit tests):
- Customer PDFs never include owner phone, owner address, internal remarks, negotiation price, brokerage or other customers, even if saved settings or code paths try to include them. The owner contact option is disabled with an explanation for customer PDFs. Only the agent's own business contact from PDF Branding is printed.
- The Internal Report may include everything, shows a warning before sharing, and carries a watermark.
- Videos are never embedded. Show the thumbnail and share video files separately.

Layout: MY HOME branding, agent name, phone and logo from settings, cover image, clear price block in Indian format, page numbers "Page X of N", generation date, proper page breaks, undistorted images, bundled Noto Sans and Noto Sans Tamil fonts so the rupee symbol and Tamil render. Generate in a background isolate with a progress indicator.

## 15. Sharing
Use share_plus for PDF, images, videos and multiple files. For WhatsApp use the share sheet, or https://wa.me/<number> through url_launcher for a message to a number. Never claim a message was sent. Treat a share as successful only if ShareResult.status is success. Before sharing, show the exact list of files.

## 16. Reminders and visits
Create, edit, complete, snooze and delete. Local notifications with flutter_local_notifications and timezone. Request the notification permission on Android 13+. Handle the exact-alarm permission on Android 12+ (fall back to inexact and tell the user). Reschedule all pending reminders after device reboot, app update and backup restore. Visits store date, time, property, customer, notes and feedback (rating 1-5 plus text). The dashboard shows upcoming and overdue reminders.

## 17. Brokerage
Per property: commission amount or percentage (calculated from the deal price), type, payment status, received amount, pending amount (auto, never negative), payment date, notes. Multiple part-payments. Summary with expected, received and pending totals, filterable by month and year.

## 18. Backup and restore
- Format .myhome (ZIP): manifest.json (app version, schema version, created date, device, file list with SHA-256 per file, encrypted flag), database/myhome.sqlite (created with VACUUM INTO for consistency), media/..., settings.json (including custom categories and fields).
- Optional encryption: password, PBKDF2 or Argon2 key derivation, AES-256-GCM. The password is never stored. Warn that a forgotten password cannot be recovered.
- Restore: pick file, read manifest, verify checksums, check schema version (reject if newer than the app, migrate if older), show summary (property count, media size, date) and require explicit confirmation, restore into a temporary directory, validate the database (PRAGMA integrity_check), then atomically swap it in and keep the previous data as a rollback copy until success. On any failure the current data stays untouched.
- Use the system file picker or share sheet, show progress, support cancel, stream large files. Reschedule reminders after restore.

## 19. Settings and security
Settings: theme, language, default currency, default measurement unit, custom categories, custom fields, PDF branding, matching weights, backup and restore, app lock, storage usage (photos, videos, documents, database, clear cache), notification settings, About.

Security: optional PIN (4-6 digits) stored as a salted hash; biometric unlock via local_auth with PIN fallback; lock after a configurable delay when the app goes to background; progressive lockout after wrong PINs; keys in flutter_secure_storage; hide app preview in recents when lock is enabled (FLAG_SECURE); disable Android auto-backup of app data (android:allowBackup="false" or exclusion rules); input validation everywhere; confirmation before destructive actions.

## 20. Dashboard
All values come from live database streams (total, available, sold, shortlisted properties, total customers, recently added, upcoming reminders). A fresh install shows zeros and a first-run guide with no fake data.

## 21. Testing and quality
- Unit tests: unit conversion, money formatting, validators, property code generation, matching, privacy policy, backup manifest, encryption round trip.
- Database tests with in-memory Drift: CRUD for every table, cascade rules, transactions, migrations.
- Widget tests: forms, validation, field selection screen, empty states.
- Integration tests: create a property with media, search, compare, generate a PDF, back up, wipe, restore, verify.
- Manual checklist in docs/QA_CHECKLIST.md: airplane mode on all core features; force-stop and reopen to verify persistence; low storage; permission denied and revoked; rotation; dark mode; Tamil UI; font scale 200%; Android 10, 12, 13 and 14+ devices.
- Performance: smooth scrolling with 1,000 properties; cold start under 2 seconds on a mid-range device.

## 22. Build and release
App name, icon and splash screen. Enable R8 shrinking. Release keystore kept out of version control. Build with flutter build apk --release and flutter build appbundle. Provide docs/PROGRESS.md and a short user guide.