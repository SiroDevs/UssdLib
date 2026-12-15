# UssdLib

Ussd made simpler

## Layout

- `core/` di, router, theme (colors, glass tokens, theme/font-scale cubits)
- `data/models/` Froom entities (`ussd/`) and platform models; `data/sources/local/` database, DAOs, seeding; `data/sources/platform/` native channel
- `domain/repos/` `UssdCodeRepo`, `UssdHistoryRepo`, `UssdRepo`, `ContactsRepo`, `PermissionsRepo`, `PrefsRepo`
- `features/<name>/cubit | ui | screens | utils`
- `common/widgets/glass` glass components, `common/widgets/input/glass_keyboard.dart`

## Setup

1. `flutter create --org com --project-name ussdlib --platforms android ussdlib_shell`, then copy `lib/`, `pubspec.yaml`, `l10n.yaml`, `assets/` into it.
2. Copy `android_overlay/app/src/main/*` into `android/app/src/main/` and set `minSdk = 26` in `android/app/build.gradle(.kts)`.
3. Put licensed `TrebuchetMS.ttf` and `TrebuchetMS-Bold.ttf` in `assets/fonts/`.
4. Generate code:
   `flutter pub get`
   `dart run build_runner build --delete-conflicting-outputs` (Froom `app_database.g.dart`, injectable `injection.config.dart`)
   `flutter gen-l10n`
5. Run a flavor: `flutter run -t lib/main.dart` (dev), `lib/main_staging.dart`, `lib/main_prod.dart`.

## How USSD runs

- Accessibility service on: dialed through the system dialer; the service reads each USSD dialog and sends replies, so menus work end to end.
- Accessibility service off: falls back to `TelephonyManager.sendUssdRequest` (one response, no replies).
- Replies and PINs are never stored; history keeps only code, SIM, time and outcome.
