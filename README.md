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

## Run it
flutter pub get
flutter run

## Tests
flutter test