# Secure Wallet (Flutter)

A demo banking wallet showing secure mobile development: biometric login,
secure storage, transfers, bill payments and Apple Pay / Google Pay.
All data is mocked; no real money moves.

> 🚧 Work in progress

## Planned features

- PIN + Face ID / fingerprint login, auto-lock
- Balance and transactions with search, filter and paging
- Money transfer with validation and biometric confirmation
- SADAD-style bill payment, top-up with Apple Pay / Google Pay
- English and Arabic (RTL), light and dark mode

## Architecture

Clean Architecture (data / domain / presentation) with BLoC.

## Security notes

- No secrets are stored in the app. URLs are configured per environment with `--dart-define`.
- PIN is stored as a hash, never in plain text; tokens live in Keychain / Keystore.
- App content is hidden in the app switcher and the app auto-locks in the background.
- Release builds are obfuscated: `flutter build apk --obfuscate --split-debug-info=build/symbols`

## Run it

flutter pub get
flutter run

## Tests

flutter test