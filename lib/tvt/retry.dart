// SPDX-FileCopyrightText: Copyright Tanuvintech
// Tanuvintech code, not derived from flutter_thingsboard_app.

/// Reads something and tries once more after a short wait: a phone that changes from Wi-Fi to mobile data
/// drops the requests that are under way. Only for reading, never for changes.
Future<T> readWithRetry<T>(
  Future<T> Function() read, {
  Duration wait = const Duration(milliseconds: 1500),
}) async {
  try {
    return await read();
  } catch (_) {
    await Future<void>.delayed(wait);
    return read();
  }
}
