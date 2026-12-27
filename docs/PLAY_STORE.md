# Publishing on Google Play

Rules checked on 20 December 2026. Google changes them; the Play Console has the last word.

## Before you start

1. **The server is online with https.** The app is useless to Google's reviewers without it.
2. **Legal check.** The same question as for the website: the ThingsBoard Cloud terms (clause 3.2). See the website project.
3. **Privacy policy page** on your own website. Draft: `store/privacy-policy-draft.md`; have it checked.
4. **Google Play developer account** (one-time fee). Use an *organisation* account for the company.
   Personal accounts created after 13 November 2023 must first run a closed test with 12 testers for 14 days
   ([Google](https://support.google.com/googleplay/android-developer/answer/14151465)).

## Build

1. `powershell -ExecutionPolicy Bypass -File tool\create-upload-key.ps1` (once), then put the password in
   `android/key.properties`. Back up the `.jks` file and the password.
2. Copy `config/production.example.json` to `config/production.json` and put the real addresses in.
3. For every new upload raise the number after `+` in `version:` in `pubspec.yaml` (`1.0.0+1`, `1.0.1+2`, ...).
4. `powershell -ExecutionPolicy Bypass -File tool\build-play-bundle.ps1`. The build stops when the address is not https,
   is still the example, the privacy policy is missing or the key is missing.

## Play Console

| Page | Answer |
|---|---|
| App signing | accept Play App Signing |
| App access | "restricted": give the reviewer a demo customer account (email, password) with one device and dashboard |
| Ads | no |
| Target audience | 18 and over |
| Content rating | utility; no violence, no user-to-user content that is public |
| Privacy policy | the address from `production.json` |
| Store listing | texts in `store/listing.md`, `store/icon-512.png`, `store/feature-graphic-1024x500.png`, screenshots in `store/screenshots/` |

### Data safety form

| Data | Collected | Shared | Purpose | Optional |
|---|---|---|---|---|
| Name, email, phone number (profile) | yes | no | account, app functions | phone: yes |
| Location (precise, approximate) | yes, if a dashboard has a "get location" button; only when pressed | no | app functions | yes |
| Photos | yes, if a dashboard has a "take photo" button; only when pressed | no | app functions | yes |
| Other app activity (audit log: sign-ins, changes) | yes | no | security | no |
| Device or other IDs, app info, diagnostics (QR scanner, Google ML Kit) | yes | no | analytics/diagnostics of the scanner | no |

The last row is our reading of [Google's ML Kit page](https://developers.google.com/ml-kit/android-data-disclosure): ML Kit
sends device and app information, an ID per installation, performance data and error codes to Google. Google does not name
the rows of the form; compare with the form's own help.

Encrypted in transit: yes (the store build allows https only). Deletion: accounts are created by an administrator, not in
the app; describe in the privacy policy how to ask for deletion.

The table describes the app and the server as built. If you later add Firebase, analytics or a map provider, update it.

## Not possible to promise

Google decides about every app. The technical causes of refusal known to us are handled: target Android 16 (API 36,
[required for new apps since 31 August 2026](https://support.google.com/googleplay/android-developer/answer/11926878)),
16 KB pages, own name and icon, few permissions, https only. A reviewer can still ask questions.
