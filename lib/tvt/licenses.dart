// SPDX-FileCopyrightText: Copyright Tanuvintech
// Tanuvintech code, not derived from flutter_thingsboard_app.
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Adds the licence of the open-source app this one is based on to the licence page.
/// The packages add their own licences through Flutter.
void registerTvtLicenses() {
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(
      ['flutter_thingsboard_app'],
      await rootBundle.loadString('LICENSE-flutter_thingsboard_app.txt'),
    );
  });
}
