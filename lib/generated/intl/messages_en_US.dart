// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en_US locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en_US';

  static String m0(authority) =>
      "Are you sure? You are going to delete your ${authority} account.";

  static String m1(count) =>
      "${Intl.plural(count, one: 'Alarm', other: 'Alarms')}";

  static String m2(version) => "Version ${version}";

  static String m3(providerName) =>
      "Are you sure you want to deactivate ${providerName}?";

  static String m4(link) => "Can\'t launch url: ${link}";

  static String m5(count) =>
      "${Intl.plural(count, one: 'Dashboard', other: 'Dashboards')}";

  static String m6(count) =>
      "${Intl.plural(count, one: 'Delete 1 notification?', other: 'Delete ${count} notifications?')}";

  static String m7(count) =>
      "${Intl.plural(count, one: 'Device', other: 'Devices')}";

  static String m8(count) =>
      "${count}-${Intl.plural(count, one: 'digit', other: 'digits')} code";

  static String m9(contact) =>
      "A security code has been sent to your email address at ${contact}.";

  static String m10(name) => "Enable ${name}";

  static String m11(e) => "Error occurred: ${e}";

  static String m12(error) => "Error sending code: ${error}";

  static String m13(count) =>
      "${Intl.plural(count, one: '1 operation failed', other: '${count} operations failed')}";

  static String m14(count) =>
      "${Intl.plural(count, one: '1 thing needs a look', other: '${count} things need a look')}";

  static String m15(reporting, total) =>
      "${reporting} of ${total} devices are sending data";

  static String m16(count) =>
      "${Intl.plural(count, one: 'Mark 1 notification as read?', other: 'Mark ${count} notifications as read?')}";

  static String m17(count) => "${count} selected";

  static String m18(count) =>
      "${Intl.plural(count, one: 'Notification', other: 'Notifications')}";

  static String m19(time) =>
      "Resend code in ${Intl.plural(time, one: '1 second', other: '${time} seconds')}";

  static String m20(name) => "Route not defined: ${name}";

  static String m21(count) =>
      "${Intl.plural(count, one: 'Search user', other: 'Search users')}";

  static String m22(contact) =>
      "A security code has been sent to your phone at ${contact}.";

  static String m23(version) => "Update to ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "accountDeletionDialogBody": m0,
    "acknowledge": MessageLookupByLibrary.simpleMessage("Acknowledge"),
    "acknowledged": MessageLookupByLibrary.simpleMessage("Acknowledged"),
    "actionData": MessageLookupByLibrary.simpleMessage("Action data"),
    "actionStatusFailure": MessageLookupByLibrary.simpleMessage("Failure"),
    "actionStatusSuccess": MessageLookupByLibrary.simpleMessage("Success"),
    "actionTypeActivated": MessageLookupByLibrary.simpleMessage("Activated"),
    "actionTypeAdded": MessageLookupByLibrary.simpleMessage("Added"),
    "actionTypeAddedComment": MessageLookupByLibrary.simpleMessage(
      "Added Comment",
    ),
    "actionTypeAlarmAck": MessageLookupByLibrary.simpleMessage("Acknowledged"),
    "actionTypeAlarmAssigned": MessageLookupByLibrary.simpleMessage(
      "Alarm Assigned",
    ),
    "actionTypeAlarmClear": MessageLookupByLibrary.simpleMessage("Cleared"),
    "actionTypeAlarmDelete": MessageLookupByLibrary.simpleMessage(
      "Alarm Deleted",
    ),
    "actionTypeAlarmUnassigned": MessageLookupByLibrary.simpleMessage(
      "Alarm Unassigned",
    ),
    "actionTypeAssignedFromTenant": MessageLookupByLibrary.simpleMessage(
      "Assigned from Tenant",
    ),
    "actionTypeAssignedToCustomer": MessageLookupByLibrary.simpleMessage(
      "Assigned to Customer",
    ),
    "actionTypeAssignedToEdge": MessageLookupByLibrary.simpleMessage(
      "Assigned to Edge",
    ),
    "actionTypeAssignedToTenant": MessageLookupByLibrary.simpleMessage(
      "Assigned to Tenant",
    ),
    "actionTypeAttributesDeleted": MessageLookupByLibrary.simpleMessage(
      "Attributes Deleted",
    ),
    "actionTypeAttributesRead": MessageLookupByLibrary.simpleMessage(
      "Attributes read",
    ),
    "actionTypeAttributesUpdated": MessageLookupByLibrary.simpleMessage(
      "Attributes Updated",
    ),
    "actionTypeCredentialsRead": MessageLookupByLibrary.simpleMessage(
      "Credentials read",
    ),
    "actionTypeCredentialsUpdated": MessageLookupByLibrary.simpleMessage(
      "Credentials Updated",
    ),
    "actionTypeDeleted": MessageLookupByLibrary.simpleMessage("Deleted"),
    "actionTypeDeletedComment": MessageLookupByLibrary.simpleMessage(
      "Deleted Comment",
    ),
    "actionTypeLockout": MessageLookupByLibrary.simpleMessage("Lockout"),
    "actionTypeLogin": MessageLookupByLibrary.simpleMessage("Login"),
    "actionTypeLogout": MessageLookupByLibrary.simpleMessage("Logout"),
    "actionTypeProvisionFailure": MessageLookupByLibrary.simpleMessage(
      "Device provisioning was failed",
    ),
    "actionTypeProvisionSuccess": MessageLookupByLibrary.simpleMessage(
      "Device provisioned",
    ),
    "actionTypeRelationAddOrUpdate": MessageLookupByLibrary.simpleMessage(
      "Relation updated",
    ),
    "actionTypeRelationDeleted": MessageLookupByLibrary.simpleMessage(
      "Relation deleted",
    ),
    "actionTypeRelationsDeleted": MessageLookupByLibrary.simpleMessage(
      "All relation deleted",
    ),
    "actionTypeRpcCall": MessageLookupByLibrary.simpleMessage("RPC Call"),
    "actionTypeSmsSent": MessageLookupByLibrary.simpleMessage("SMS Sent"),
    "actionTypeSuspended": MessageLookupByLibrary.simpleMessage("Suspended"),
    "actionTypeTimeseriesDeleted": MessageLookupByLibrary.simpleMessage(
      "Telemetry deleted",
    ),
    "actionTypeTimeseriesUpdated": MessageLookupByLibrary.simpleMessage(
      "Telemetry updated",
    ),
    "actionTypeUnassignedFromCustomer": MessageLookupByLibrary.simpleMessage(
      "Unassigned from Customer",
    ),
    "actionTypeUnassignedFromEdge": MessageLookupByLibrary.simpleMessage(
      "Unassigned from Edge",
    ),
    "actionTypeUpdated": MessageLookupByLibrary.simpleMessage("Updated"),
    "actionTypeUpdatedComment": MessageLookupByLibrary.simpleMessage(
      "Updated Comment",
    ),
    "active": MessageLookupByLibrary.simpleMessage("Active"),
    "activity": MessageLookupByLibrary.simpleMessage("Activity"),
    "addCommentMessage": MessageLookupByLibrary.simpleMessage(
      "Add a comment...",
    ),
    "addVerificationMethod": MessageLookupByLibrary.simpleMessage(
      "Add verification method",
    ),
    "address": MessageLookupByLibrary.simpleMessage("Address"),
    "address2": MessageLookupByLibrary.simpleMessage("Address 2"),
    "adminSettings": MessageLookupByLibrary.simpleMessage("Admin settings"),
    "aiModel": MessageLookupByLibrary.simpleMessage("Ai model"),
    "alarmAcknowledgeText": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to acknowledge Alarm?",
    ),
    "alarmAcknowledgeTitle": MessageLookupByLibrary.simpleMessage(
      "Acknowledge Alarm",
    ),
    "alarmClearText": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to clear Alarm?",
    ),
    "alarmClearTitle": MessageLookupByLibrary.simpleMessage("Clear Alarm"),
    "alarmSeverityList": MessageLookupByLibrary.simpleMessage(
      "Alarm severity list",
    ),
    "alarmStatusList": MessageLookupByLibrary.simpleMessage(
      "Alarm status list",
    ),
    "alarmTypeList": MessageLookupByLibrary.simpleMessage("Alarm type list"),
    "alarmTypes": MessageLookupByLibrary.simpleMessage("Alarm types"),
    "alarms": m1,
    "all": MessageLookupByLibrary.simpleMessage("All"),
    "allDevices": MessageLookupByLibrary.simpleMessage("All devices"),
    "allowAccess": MessageLookupByLibrary.simpleMessage("Allow access"),
    "anyType": MessageLookupByLibrary.simpleMessage("Any type"),
    "apiKey": MessageLookupByLibrary.simpleMessage("Api key"),
    "apiUsageState": MessageLookupByLibrary.simpleMessage("API Usage State"),
    "appTitle": MessageLookupByLibrary.simpleMessage("Tanuvintech"),
    "appVersion": m2,
    "applyChanges": MessageLookupByLibrary.simpleMessage("Apply changes"),
    "areYouSure": MessageLookupByLibrary.simpleMessage("Are you sure?"),
    "areYouSureYouWantToDeactivate": m3,
    "areYouSureYouWantToExit": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to exit?",
    ),
    "asset": MessageLookupByLibrary.simpleMessage("Asset"),
    "assetDetails": MessageLookupByLibrary.simpleMessage("Asset details"),
    "assetName": MessageLookupByLibrary.simpleMessage("Asset name"),
    "assetProfile": MessageLookupByLibrary.simpleMessage("Asset profile"),
    "assets": MessageLookupByLibrary.simpleMessage("Assets"),
    "assignedToCustomer": MessageLookupByLibrary.simpleMessage(
      "Assigned to customer",
    ),
    "assignedToMe": MessageLookupByLibrary.simpleMessage("Assigned to me"),
    "assignee": MessageLookupByLibrary.simpleMessage("Assignee"),
    "auditLogDetails": MessageLookupByLibrary.simpleMessage(
      "Audit log details",
    ),
    "auditLogs": MessageLookupByLibrary.simpleMessage("Audit Logs"),
    "autoUnitSystem": MessageLookupByLibrary.simpleMessage("Auto"),
    "backupCodeAuthDescription": MessageLookupByLibrary.simpleMessage(
      "Please enter one of your backup codes.",
    ),
    "backupCodeAuthPlaceholder": MessageLookupByLibrary.simpleMessage(
      "Backup code",
    ),
    "backupCodeSetupSuccessDescription": MessageLookupByLibrary.simpleMessage(
      "The next time you log in, you will be able to use backup codes to pass two-factor authentication",
    ),
    "backupCodesOnce": MessageLookupByLibrary.simpleMessage(
      "Once you leave this page, these codes cannot be shown again. Store them safely using the options above.",
    ),
    "backupCodesPrint": MessageLookupByLibrary.simpleMessage(
      "Print out the codes so you have them handy when you need to use them to log in to your account. You can use each backup code once.",
    ),
    "calculatedField": MessageLookupByLibrary.simpleMessage("Calculated field"),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cantDeleteUserAccount": MessageLookupByLibrary.simpleMessage(
      "Can\'t delete user account",
    ),
    "cantLaunchUrlLink": m4,
    "changePassword": MessageLookupByLibrary.simpleMessage("Change Password"),
    "city": MessageLookupByLibrary.simpleMessage("City"),
    "clear": MessageLookupByLibrary.simpleMessage("Clear"),
    "cleared": MessageLookupByLibrary.simpleMessage("Cleared"),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "confirmToCloseTheApp": MessageLookupByLibrary.simpleMessage(
      "Confirm to close the app",
    ),
    "connectionError": MessageLookupByLibrary.simpleMessage("Connection error"),
    "copiedToClipboard": MessageLookupByLibrary.simpleMessage(
      "Copied to clipboard",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Copy"),
    "copy32digitsKeyToYourAuthenticationAppOrScanQrcode":
        MessageLookupByLibrary.simpleMessage(
          "Copy 32-digits key to your authentication app or scan QR-code below",
        ),
    "country": MessageLookupByLibrary.simpleMessage("Country"),
    "createAccount": MessageLookupByLibrary.simpleMessage("Create Account"),
    "created": MessageLookupByLibrary.simpleMessage("Created"),
    "critical": MessageLookupByLibrary.simpleMessage("Critical"),
    "currentPassword": MessageLookupByLibrary.simpleMessage("Current password"),
    "currentPasswordRequireText": MessageLookupByLibrary.simpleMessage(
      "Current password is required.",
    ),
    "customer": MessageLookupByLibrary.simpleMessage("Customer"),
    "customerDetails": MessageLookupByLibrary.simpleMessage("Customer details"),
    "customers": MessageLookupByLibrary.simpleMessage("Customers"),
    "dashboards": m5,
    "days": MessageLookupByLibrary.simpleMessage("days"),
    "delete": MessageLookupByLibrary.simpleMessage("Delete"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Delete account"),
    "deleteComment": MessageLookupByLibrary.simpleMessage("Delete comment"),
    "deleteSelectedNotifications": m6,
    "details": MessageLookupByLibrary.simpleMessage("Details"),
    "deviceList": MessageLookupByLibrary.simpleMessage("Device list"),
    "deviceName": MessageLookupByLibrary.simpleMessage("Device name"),
    "deviceProfile": MessageLookupByLibrary.simpleMessage("Device profile"),
    "devices": m7,
    "digitsCode": m8,
    "discardChanges": MessageLookupByLibrary.simpleMessage("Discard changes"),
    "domain": MessageLookupByLibrary.simpleMessage("Domain"),
    "done": MessageLookupByLibrary.simpleMessage("Done"),
    "downloadTxt": MessageLookupByLibrary.simpleMessage("Download (txt)"),
    "duration": MessageLookupByLibrary.simpleMessage("Duration"),
    "edge": MessageLookupByLibrary.simpleMessage("Edge"),
    "edit": MessageLookupByLibrary.simpleMessage("Edit"),
    "editProfile": MessageLookupByLibrary.simpleMessage("Edit profile"),
    "edited": MessageLookupByLibrary.simpleMessage("Edited"),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "emailAuthDescription": m9,
    "emailAuthPlaceholder": MessageLookupByLibrary.simpleMessage("Email code"),
    "emailInvalidText": MessageLookupByLibrary.simpleMessage(
      "Invalid email format.",
    ),
    "emailSetupSuccessDescription": MessageLookupByLibrary.simpleMessage(
      "The next time you log in, you will be prompted to enter the security code that will be sent to your email address",
    ),
    "emailVerificationSentText": MessageLookupByLibrary.simpleMessage(
      "An email with verification details was sent to the specified email address ",
    ),
    "enableProvider": m10,
    "enter6digitsKeyFromYourAppHere": MessageLookupByLibrary.simpleMessage(
      "Enter 6-digits key from your app here:",
    ),
    "enterAPhoneNumberToUseAsYourAuthenticator":
        MessageLookupByLibrary.simpleMessage(
          "Enter a phone number to use as your authenticator",
        ),
    "enterAnEmailToUseAsYourAuthenticator":
        MessageLookupByLibrary.simpleMessage(
          "Enter an email to use as your authenticator.",
        ),
    "entityType": MessageLookupByLibrary.simpleMessage("Entity Type"),
    "entityView": MessageLookupByLibrary.simpleMessage("Entity view"),
    "errorOccured": m11,
    "errorSendingCode": m12,
    "failedToConnectToServer": MessageLookupByLibrary.simpleMessage(
      "Failed to connect to server",
    ),
    "failedToLoadAlarmDetails": MessageLookupByLibrary.simpleMessage(
      "Failed to load alarm details",
    ),
    "failedToLoadTheList": MessageLookupByLibrary.simpleMessage(
      "Failed to load the list",
    ),
    "failedToPerformOperation": m13,
    "failedToSaveImage": MessageLookupByLibrary.simpleMessage(
      "Failed to save image",
    ),
    "failureDetails": MessageLookupByLibrary.simpleMessage("Failure details"),
    "fatalApplicationErrorOccurred": MessageLookupByLibrary.simpleMessage(
      "Fatal application error occurred:",
    ),
    "fatalError": MessageLookupByLibrary.simpleMessage("Fatal error"),
    "filters": MessageLookupByLibrary.simpleMessage("Filters"),
    "firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase":
        MessageLookupByLibrary.simpleMessage(
          "Push notifications are not set up.",
        ),
    "firstName": MessageLookupByLibrary.simpleMessage("First name"),
    "getBackupCode": MessageLookupByLibrary.simpleMessage("Get backup code"),
    "goBack": MessageLookupByLibrary.simpleMessage("Go back"),
    "hideHomeDashboardToolbar": MessageLookupByLibrary.simpleMessage(
      "Hide home dashboard toolbar",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "homeAllAlarms": MessageLookupByLibrary.simpleMessage("All alarms"),
    "homeAllScreens": MessageLookupByLibrary.simpleMessage("All dashboards"),
    "homeAttention": m14,
    "homeClear": MessageLookupByLibrary.simpleMessage("Everything is running"),
    "homeDashboard": MessageLookupByLibrary.simpleMessage("Home dashboard"),
    "homeNew": MessageLookupByLibrary.simpleMessage(
      "Ready for your first device",
    ),
    "homeNoData": MessageLookupByLibrary.simpleMessage("Not sending data"),
    "homeQueue": MessageLookupByLibrary.simpleMessage("Look at these first"),
    "homeQueueEmpty": MessageLookupByLibrary.simpleMessage(
      "Nothing is waiting for you.",
    ),
    "homeReporting": m15,
    "homeScreens": MessageLookupByLibrary.simpleMessage("Your screens"),
    "hours": MessageLookupByLibrary.simpleMessage("hours"),
    "hybridUnitSystem": MessageLookupByLibrary.simpleMessage("Hybrid"),
    "imageSavedToGallery": MessageLookupByLibrary.simpleMessage(
      "Saved to platform \'Image gallery\'",
    ),
    "imperialUnitSystem": MessageLookupByLibrary.simpleMessage("Imperial"),
    "inactive": MessageLookupByLibrary.simpleMessage("Inactive"),
    "indeterminate": MessageLookupByLibrary.simpleMessage("Indeterminate"),
    "isRequiredText": MessageLookupByLibrary.simpleMessage("is required."),
    "job": MessageLookupByLibrary.simpleMessage("Job"),
    "label": MessageLookupByLibrary.simpleMessage("Label"),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "lastName": MessageLookupByLibrary.simpleMessage("Last name"),
    "listIsEmptyText": MessageLookupByLibrary.simpleMessage(
      "The list is currently empty.",
    ),
    "login": MessageLookupByLibrary.simpleMessage("Log In"),
    "loginToApp": MessageLookupByLibrary.simpleMessage("Login to app"),
    "loginToYourAccount": MessageLookupByLibrary.simpleMessage(
      "Login to your account",
    ),
    "loginWith": MessageLookupByLibrary.simpleMessage("Login with"),
    "logout": MessageLookupByLibrary.simpleMessage("Log Out"),
    "major": MessageLookupByLibrary.simpleMessage("Major"),
    "markAllAsRead": MessageLookupByLibrary.simpleMessage("Mark all as read"),
    "markAsRead": MessageLookupByLibrary.simpleMessage("Mark as read"),
    "markSelectedNotificationsAsRead": m16,
    "metricUnitSystem": MessageLookupByLibrary.simpleMessage("Metric"),
    "mfaProviderBackupCode": MessageLookupByLibrary.simpleMessage(
      "Backup code",
    ),
    "mfaProviderEmail": MessageLookupByLibrary.simpleMessage("Email"),
    "mfaProviderSms": MessageLookupByLibrary.simpleMessage("SMS"),
    "mfaProviderTopt": MessageLookupByLibrary.simpleMessage(
      "Authenticator app",
    ),
    "minor": MessageLookupByLibrary.simpleMessage("Minor"),
    "minutes": MessageLookupByLibrary.simpleMessage("minutes"),
    "mobileApp": MessageLookupByLibrary.simpleMessage("Mobile app"),
    "mobileAppBundle": MessageLookupByLibrary.simpleMessage(
      "Mobile app bundle",
    ),
    "mobileDashboardShouldBeConfiguredInDeviceProfile":
        MessageLookupByLibrary.simpleMessage(
          "Mobile dashboard should be configured in device profile!",
        ),
    "more": MessageLookupByLibrary.simpleMessage("More"),
    "nSelected": m17,
    "newPassword": MessageLookupByLibrary.simpleMessage("New password"),
    "newPassword2": MessageLookupByLibrary.simpleMessage(
      "Confirm new password",
    ),
    "newPassword2RequireText": MessageLookupByLibrary.simpleMessage(
      "New password again is required.",
    ),
    "newPasswordRequireText": MessageLookupByLibrary.simpleMessage(
      "New password is required.",
    ),
    "newUserText": MessageLookupByLibrary.simpleMessage("New User?"),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "no": MessageLookupByLibrary.simpleMessage("No"),
    "no2faProvidersFound": MessageLookupByLibrary.simpleMessage(
      "No 2FA providers found",
    ),
    "noAlarmsFound": MessageLookupByLibrary.simpleMessage("No alarms found"),
    "noAssetsFound": MessageLookupByLibrary.simpleMessage("No assets found"),
    "noAuditLogsFound": MessageLookupByLibrary.simpleMessage(
      "No audit logs found",
    ),
    "noCustomersFound": MessageLookupByLibrary.simpleMessage(
      "No customers found",
    ),
    "noDashboardsFound": MessageLookupByLibrary.simpleMessage(
      "No dashboards found",
    ),
    "noDevicesFound": MessageLookupByLibrary.simpleMessage("No devices found"),
    "noNotificationsFound": MessageLookupByLibrary.simpleMessage(
      "No notifications found",
    ),
    "noResultsFound": MessageLookupByLibrary.simpleMessage("No results found"),
    "noTenantsFound": MessageLookupByLibrary.simpleMessage("No tenants found"),
    "notFound": MessageLookupByLibrary.simpleMessage("Not Found"),
    "notImplemented": MessageLookupByLibrary.simpleMessage("Not implemented!"),
    "notificationRequest": MessageLookupByLibrary.simpleMessage(
      "Notification request",
    ),
    "notificationRule": MessageLookupByLibrary.simpleMessage(
      "Notification rule",
    ),
    "notificationTarget": MessageLookupByLibrary.simpleMessage(
      "Notification target",
    ),
    "notificationTemplate": MessageLookupByLibrary.simpleMessage(
      "Notification template",
    ),
    "notifications": m18,
    "oauth2Client": MessageLookupByLibrary.simpleMessage("Oauth2 client"),
    "openSettingsAndGrantAccessToCameraToContinue":
        MessageLookupByLibrary.simpleMessage(
          "Open settings and grant access to camera to continue",
        ),
    "openSourceLicenses": MessageLookupByLibrary.simpleMessage(
      "Open-source licences",
    ),
    "or": MessageLookupByLibrary.simpleMessage("OR"),
    "originator": MessageLookupByLibrary.simpleMessage("Originator"),
    "otaPackage": MessageLookupByLibrary.simpleMessage("OTA package"),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordErrorNotification": MessageLookupByLibrary.simpleMessage(
      "Entered passwords must be same!",
    ),
    "passwordForgotText": MessageLookupByLibrary.simpleMessage(
      "Forgot Password?",
    ),
    "passwordReset": MessageLookupByLibrary.simpleMessage("Reset password"),
    "passwordResetText": MessageLookupByLibrary.simpleMessage(
      "Enter the email associated with your account and we\'ll send an email with password reset link",
    ),
    "passwordSuccessNotification": MessageLookupByLibrary.simpleMessage(
      "Password successfully changed",
    ),
    "phone": MessageLookupByLibrary.simpleMessage("Phone"),
    "phoneIsInvalid": MessageLookupByLibrary.simpleMessage("Phone is invalid"),
    "phoneIsRequired": MessageLookupByLibrary.simpleMessage(
      "Phone is required",
    ),
    "phoneNumberHelperText": MessageLookupByLibrary.simpleMessage(
      "Phone number in E.164 format, ex. +919876543210",
    ),
    "pleaseContactYourSystemAdministrator":
        MessageLookupByLibrary.simpleMessage(
          "Please contact your system administrator",
        ),
    "pleaseScanQrCodeOnYourDevice": MessageLookupByLibrary.simpleMessage(
      "Please scan QR code on your device",
    ),
    "plusAlarmType": MessageLookupByLibrary.simpleMessage("+ Alarm type"),
    "postalCode": MessageLookupByLibrary.simpleMessage("Zip / Postal Code"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "profileSuccessNotification": MessageLookupByLibrary.simpleMessage(
      "Profile successfully updated",
    ),
    "pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator":
        MessageLookupByLibrary.simpleMessage(
          "Push notifications are not configured.\nPlease contact your system administrator.",
        ),
    "queue": MessageLookupByLibrary.simpleMessage("Queue"),
    "queueStats": MessageLookupByLibrary.simpleMessage("Queue stats"),
    "refresh": MessageLookupByLibrary.simpleMessage("Refresh"),
    "requestPasswordReset": MessageLookupByLibrary.simpleMessage(
      "Request password reset",
    ),
    "requestedEntityDoesNotExists": MessageLookupByLibrary.simpleMessage(
      "Requested entity does not exists.",
    ),
    "resend": MessageLookupByLibrary.simpleMessage("Resend"),
    "resendCode": MessageLookupByLibrary.simpleMessage("Resend code"),
    "resendCodeWait": m19,
    "reset": MessageLookupByLibrary.simpleMessage("Reset"),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "routeNotDefined": m20,
    "rpc": MessageLookupByLibrary.simpleMessage("RPC"),
    "ruleChain": MessageLookupByLibrary.simpleMessage("Rule chain"),
    "ruleNode": MessageLookupByLibrary.simpleMessage("Rule node"),
    "scanACode": MessageLookupByLibrary.simpleMessage("Scan a code"),
    "scanQrCode": MessageLookupByLibrary.simpleMessage("Scan QR code"),
    "search": MessageLookupByLibrary.simpleMessage("Search"),
    "searchResults": MessageLookupByLibrary.simpleMessage("Search results"),
    "searchUsers": m21,
    "seconds": MessageLookupByLibrary.simpleMessage("seconds"),
    "security": MessageLookupByLibrary.simpleMessage("Security"),
    "selectAll": MessageLookupByLibrary.simpleMessage("Select all loaded"),
    "selectCountry": MessageLookupByLibrary.simpleMessage("Select country"),
    "selectMethod": MessageLookupByLibrary.simpleMessage("Select method"),
    "selectWayToVerify": MessageLookupByLibrary.simpleMessage(
      "Select a way to verify",
    ),
    "sendCode": MessageLookupByLibrary.simpleMessage("Send code"),
    "setUpAVerificationMethod": MessageLookupByLibrary.simpleMessage(
      "Set up a verification method",
    ),
    "setUpAVerificationMethodToContinueWithYourLogin":
        MessageLookupByLibrary.simpleMessage(
          "Set up a verification method to continue with your login",
        ),
    "setUpVerificationMethod": MessageLookupByLibrary.simpleMessage(
      "Set up verification method",
    ),
    "severity": MessageLookupByLibrary.simpleMessage("Severity"),
    "smsAuthDescription": m22,
    "smsAuthPlaceholder": MessageLookupByLibrary.simpleMessage("SMS code"),
    "smsSetupSuccessDescription": MessageLookupByLibrary.simpleMessage(
      "The next time you log in, you will be prompted to enter the security code that will be sent to the phone number",
    ),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something Went Wrong",
    ),
    "startTime": MessageLookupByLibrary.simpleMessage("Start time"),
    "stateOrProvince": MessageLookupByLibrary.simpleMessage("State / Province"),
    "status": MessageLookupByLibrary.simpleMessage("Status"),
    "systemAdministrator": MessageLookupByLibrary.simpleMessage(
      "System Administrator",
    ),
    "tbResource": MessageLookupByLibrary.simpleMessage("Resource"),
    "tenant": MessageLookupByLibrary.simpleMessage("Tenant"),
    "tenantAdministrator": MessageLookupByLibrary.simpleMessage(
      "Tenant Administrator",
    ),
    "tenantDetails": MessageLookupByLibrary.simpleMessage("Tenant details"),
    "tenantProfile": MessageLookupByLibrary.simpleMessage("Tenant profile"),
    "tenants": MessageLookupByLibrary.simpleMessage("Tenants"),
    "termsOfUse": MessageLookupByLibrary.simpleMessage("Terms of Use"),
    "thisActionCannotBeUndone": MessageLookupByLibrary.simpleMessage(
      "This action cannot be undone",
    ),
    "thisWillMakeYourAccountLessSecure": MessageLookupByLibrary.simpleMessage(
      "This will make your account less secure",
    ),
    "title": MessageLookupByLibrary.simpleMessage("Title"),
    "toggleCamera": MessageLookupByLibrary.simpleMessage("Toggle camera"),
    "toggleFlash": MessageLookupByLibrary.simpleMessage("Toggle flash"),
    "toptAuthPlaceholder": MessageLookupByLibrary.simpleMessage("Code"),
    "totpAuthDescription": MessageLookupByLibrary.simpleMessage(
      "Please enter the security code from your authenticator app.",
    ),
    "totpSetupSuccessDescription": MessageLookupByLibrary.simpleMessage(
      "The next time you log in, you will need to provide a two-factor authentication code",
    ),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Try again"),
    "tryAnotherWay": MessageLookupByLibrary.simpleMessage("Try another way"),
    "tryRefiningYourQuery": MessageLookupByLibrary.simpleMessage(
      "Please try refining your query",
    ),
    "tryRefreshing": MessageLookupByLibrary.simpleMessage(
      "Please try refreshing",
    ),
    "twofactorAuthentication": MessageLookupByLibrary.simpleMessage(
      "Two-factor authentication",
    ),
    "twofactorAuthenticationIsRequired": MessageLookupByLibrary.simpleMessage(
      "Two-factor authentication is required",
    ),
    "twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou":
        MessageLookupByLibrary.simpleMessage(
          "Two-factor authentication protects your account from unauthorized access. All you have to do is enter a security code when you log in.",
        ),
    "type": MessageLookupByLibrary.simpleMessage("Type"),
    "unableToUseCamera": MessageLookupByLibrary.simpleMessage(
      "Unable to use camera",
    ),
    "unacknowledged": MessageLookupByLibrary.simpleMessage("Unacknowledged"),
    "unassigned": MessageLookupByLibrary.simpleMessage("Unassigned"),
    "unexpectedError": MessageLookupByLibrary.simpleMessage("Unexpected error"),
    "unitSystem": MessageLookupByLibrary.simpleMessage("Unit system"),
    "unknownError": MessageLookupByLibrary.simpleMessage("Unknown error."),
    "unread": MessageLookupByLibrary.simpleMessage("Unread"),
    "unsavedChanges": MessageLookupByLibrary.simpleMessage("Unsaved changes"),
    "update": MessageLookupByLibrary.simpleMessage("Update"),
    "updateRequired": MessageLookupByLibrary.simpleMessage("Update required"),
    "updateTo": m23,
    "url": MessageLookupByLibrary.simpleMessage("Url"),
    "user": MessageLookupByLibrary.simpleMessage("User"),
    "users": MessageLookupByLibrary.simpleMessage("Users"),
    "verificationCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "Invalid verification code format",
    ),
    "verificationCodeManyRequest": MessageLookupByLibrary.simpleMessage(
      "Too many requests check verification code",
    ),
    "verificationRequired": MessageLookupByLibrary.simpleMessage(
      "Verification required",
    ),
    "verifyYourIdentity": MessageLookupByLibrary.simpleMessage(
      "Verify your identity",
    ),
    "viewAll": MessageLookupByLibrary.simpleMessage("View all"),
    "viewDashboard": MessageLookupByLibrary.simpleMessage("View Dashboard"),
    "warning": MessageLookupByLibrary.simpleMessage("Warning"),
    "widgetType": MessageLookupByLibrary.simpleMessage("Widget type"),
    "widgetsBundle": MessageLookupByLibrary.simpleMessage("Widgets bundle"),
    "yes": MessageLookupByLibrary.simpleMessage("Yes"),
    "yesDeactivate": MessageLookupByLibrary.simpleMessage("Yes, deactivate"),
    "yesDiscard": MessageLookupByLibrary.simpleMessage("Yes, discard"),
    "youHaveUnsavedChangesAreYouSureYouWantTo":
        MessageLookupByLibrary.simpleMessage(
          "You have unsaved changes. Are you sure you want to leave this page?",
        ),
  };
}
