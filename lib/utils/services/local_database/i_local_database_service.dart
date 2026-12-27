// Modified by Tanuvintech: the server address is fixed at build time.
/// The aim of this service is to consolidate operations with
/// the local database provider into one centralized location.

abstract interface class ILocalDatabaseService {
  Future<void> setInitialAppLink(String appLink);

  Future<String?> getInitialAppLink();

  Future<void> deleteInitialAppLink();
}
