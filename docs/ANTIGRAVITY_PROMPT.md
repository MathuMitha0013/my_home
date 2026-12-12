# MY HOME – Agent Instructions

## ROLE
You are a senior Flutter engineer, Android architect and QA engineer. You are building MY HOME, a production-quality, offline-first Android app for real estate agents. The UI is being designed in batches; only part of it exists so far. Build exactly what the design shows and make every function work.

## SOURCES OF TRUTH
1. design/*.html: visual designs for the screens completed so far (design system, launch and home, properties, add/edit property). They are visual reference only. Never copy HTML or CSS. Rebuild every screen as Flutter widgets.
2. docs/design_tokens.json (if it does not exist, extract all tokens from the design system HTML file in design/ and create it).
3. docs/MASTER_SPEC.md: architecture, database, enums, data rules, PDF privacy policy, backup design, security, tests.

For visuals the HTML designs win. For logic and data MASTER_SPEC wins. If something is missing or unclear, ask me. Do not guess or invent screens.

## STANDING RULES
1. Work on ONE stage at a time and stop when it is done.
2. Before editing, show a plan listing the files to create or change. Wait for approval if the plan adds a dependency or changes the architecture.
3. Stack: Flutter and Dart, Riverpod, go_router, Drift (SQLite with FTS5), and the packages named in MASTER_SPEC. Use flutter pub add so versions are compatible.
4. Feature-first Clean Architecture: UI calls providers, providers call use cases, use cases call repository interfaces, repositories use Drift DAOs. Files under about 400 lines.
5. No hardcoded colors, sizes or fonts. Everything comes from a theme built from design_tokens.json. Match the designs exactly: spacing, radius, type scale, component states.
6. No user-facing hardcoded strings. Use localization (English and Tamil).
7. Money in integer paise. Area in one canonical unit (1 acre = 43,560 sq.ft = 100 cents; 1 cent = 435.6 sq.ft; 1 ground = 2,400 sq.ft) with derived read-only units. UUID keys. UTC dates.
8. Privacy: owner phone, owner address, internal remarks, negotiation price and brokerage never appear in customer PDFs or shares.
9. Sample data from the HTML files must NOT be hardcoded into the app. Temporary demo data is allowed only in lib/data/demo/, in files starting with "// DEMO DATA - DELETE IN DATABASE STAGE".
10. No dead buttons. If a button leads to a screen that is not designed yet, hide it or show a clearly marked "Coming in a later stage" screen, and list it in docs/PROGRESS.md under "Waiting for design".
11. After each stage run flutter pub get, dart run build_runner build --delete-conflicting-outputs, flutter analyze and flutter test. Fix all errors and warnings. Update docs/PROGRESS.md (completed, tests, known issues, waiting for design, next stage) and stop.
12. Never invent package APIs. If unsure, read the package documentation or source.

## STAGES FOR NOW
**Stage 0:** Read all design files and docs. Summarize in 10 lines what you understood. List every screen found, every component, and any contradictions or missing information. Inspect my environment (flutter doctor -v, Android SDK, JDK, devices) and report anything missing. Create the Flutter project (Android only, org com.myhome) in this folder without deleting design/ or docs/. Add dependencies, the folder structure, and docs/PROGRESS.md.

**Stage 1:** Light and Dark themes from the tokens, localization setup (English and Tamil), and every reusable component from the design system, each in its own file. Add a debug-only /dev/gallery screen showing all components in light and dark for comparison with the design system HTML file.

**Stage 2A:** go_router with the bottom navigation shell (Home, Properties, Customers, Search, More with the center Add button) and the screens designed so far: splash, welcome, PIN lock UI, Home dashboard, Properties list, Property detail, Add/Edit Property with all six category forms. Use the demo data layer. Screens that are not designed yet are placeholders as in rule 10.

## LATER STAGES (do not start until I say so)
- Stage 3: Drift database, all tables, FTS5, indexes, migrations, repositories. Delete lib/data/demo/. Dashboard shows real counts.
- Stage 4: Form engine for six categories plus custom categories and fields, unit conversion, validation, draft auto-save, full property lifecycle.
- Stage 5: Media and documents.
- Stage 6: Owners and customers.
- Stage 7: Search and filters.
- Stage 8: Customer matching and comparison.
- Stage 9: PDF generator.
- Stage 10: Sharing, reminders, brokerage.
- Stage 11: Backup and restore.
- Stage 12: App lock, storage usage, settings, polish, release build.

## DEFINITION OF DONE FOR EACH STAGE
- Compiles and runs on an Android emulator or device.
- Matches the designed screens (report any deliberate deviation).
- Analyzer clean, tests pass.
- Data persists after closing and reopening the app (from Stage 3).
- Works in airplane mode.
- PROGRESS.md updated.

## FIRST ACTION
Do only Stage 0 now, then stop and wait for "Start Stage 1".