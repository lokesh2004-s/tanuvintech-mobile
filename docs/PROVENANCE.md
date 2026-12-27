# Where the code comes from

- Base: `thingsboard/flutter_thingsboard_app`, tag `v.1.8.1`, commit `63bc93420c87188352a27e5d87fce04a222e9e42`,
  BSD 3-Clause (`LICENSE-flutter_thingsboard_app.txt`). The licence is also shown in the app: More > Open-source
  licences, as BSD asks for binary copies. Do not remove either.
- v2.0.0 is not used: it needs server 4.4 or later; the Tanuvintech server is based on 4.3.1.
- Files changed from the base start with `// Modified by Tanuvintech:` where the format allows a comment.
- Tanuvintech code: `lib/tvt/` (home page, menu bar, cards), `lib/core/auth/login/widgets/login_page_background.dart`,
  `lib/modules/more/widgets/ce_more_page_footer.dart`, `test/`, `tool/`, `config/`,
  `store/`, the Tamil texts (`lib/l10n/intl_ta_IN.arb`), the logo, icons, splash screen
  and all pictures in `assets/images` except the sign-in logos of Google, GitHub, Facebook and Apple (shown only when
  the server offers that sign-in) and the QR frame (`scan_rectangle.svg`, `scaner.svg`, recoloured).
- The Dart package is still called `thingsboard_app`. Users never see this name; keeping it makes later security
  fixes of the base easy to merge.

## Own design (December 2026)

The screens do not follow the layout of the base any more. The functions are the same.

| Screen | Tanuvintech layout |
|---|---|
| Sign-in | picture with a form sheet over it |
| Home | what needs a look now (alarms by severity, devices without data), share of reporting devices, dashboards |
| Menu | rounded navy bar; the open page is an amber pill |
| Lists | cards with a name strip, state pill and labelled values; no coloured line at the left |
| Devices | overview card with a ring; one card per device profile |
| Details | labelled values in a card |
| More | profile card and one grouped list |

## Removed from the base

| Removed | Why |
|---|---|
| ESP32 set-up over Bluetooth and Wi-Fi | needs Bluetooth, Wi-Fi and location permissions, and cannot be tested without such devices |
| Server region list, sign-in by QR code or link | the app talks to the Tanuvintech server only; a foreign QR code could have switched it to another server |
| Microphone, storage, Bluetooth, Wi-Fi, system-settings permissions | not used |
| Download of fonts from Google | the phone's own font is used; it has Tamil |
| iOS project | not asked for; take it from the base tag when an iPhone app is wanted |
| 12 languages | the website has English and Tamil |

## Faults of the base that are fixed here

| Fault | Fix |
|---|---|
| Error and success messages vanished at once (also "wrong password") | `overlay_service.dart` |
| Back inside a dashboard asked to close the app | `lib/tvt/dashboard_back.dart` |
| Android 16: Back on Home closed the app without asking after a visit to another tab | `thingsboard_app_ce.dart` |
| Start without a connection: endless loading circle; an expired token meant a sign-out | `tb_client_service.dart` |
| Start while the server restarts (502) did the same | `tb_client_service.dart`, `Utils.isServerUnavailable` |
| The dashboard button of an alarm opened an empty page (two navigators); Back from a device's dashboard skipped the device list | `*_routes.dart`, `devices_base.dart` |
| Every dashboard loaded all script files again | `dashboard_widget.dart` (`clearCache`) |
| A failed request on a details page said "does not exist"; a failed list said "first page error" | `entity_details_page.dart`, `entities_grid.dart`, `entities_list.dart`: translated message with a Try again button |
| A connection that dropped for a moment (Wi-Fi to mobile data) showed an error at once | `lib/tvt/retry.dart`: reading is tried once more |
