# Tanuvintech mobile app (Android)

Flutter 3.29.3. App id `com.tanuvintech.app`. Works with the Tanuvintech server in `../tanuvintech-iot`.

Home (what needs a look now), alarms (acknowledge, clear, assign, comment), devices, customers, assets, audit log, notifications, dashboards,
profile, password change and two-factor sign-in, in English and Tamil.

| File | For |
|---|---|
| `config/local.json` | test builds against the server on this PC (`10.0.2.2` is this PC seen from the Android emulator) |
| `config/production.json` | the real addresses; copy `production.example.json`; not in git |
| `tool/env.ps1` | paths of the build tools |
| `tool/create-upload-key.ps1` | creates the signing key, once |
| `tool/build-play-bundle.ps1` | tests, then builds the file for Google Play |
| `docs/PLAY_STORE.md` | publishing, step by step |
| `docs/PROVENANCE.md` | origin and licences |

Push notifications (a message while the app is closed) are **not active**: they need a Firebase project
(`firebaseApiKey`, `firebaseAppId`, `firebaseSenderId`, `firebaseProjectId` in the config) and a server change, because
the Tanuvintech server sends only to the website bell and email. The notification list in the app works.

Test build on this PC:

```powershell
. .\tool\env.ps1
flutter build apk --release --target-platform android-x64 --dart-define-from-file=config/local.json
```
