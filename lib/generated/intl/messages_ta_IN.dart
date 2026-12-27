// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ta_IN locale. All the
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
  String get localeName => 'ta_IN';

  static String m0(authority) =>
      "உறுதியாகவா? உங்கள் ${authority} கணக்கு அழிக்கப்படும்.";

  static String m1(count) =>
      "${Intl.plural(count, one: 'அலாரம்', other: 'அலாரங்கள்')}";

  static String m2(version) => "பதிப்பு ${version}";

  static String m3(providerName) => "${providerName} முறையை நிறுத்தவா?";

  static String m4(link) => "இணைப்பைத் திறக்க முடியவில்லை: ${link}";

  static String m5(count) =>
      "${Intl.plural(count, one: 'டாஷ்போர்டு', other: 'டாஷ்போர்டுகள்')}";

  static String m6(count) =>
      "${Intl.plural(count, one: '1 அறிவிப்பை அழிக்கவா?', other: '${count} அறிவிப்புகளை அழிக்கவா?')}";

  static String m7(count) =>
      "${Intl.plural(count, one: 'சாதனம்', other: 'சாதனங்கள்')}";

  static String m8(count) =>
      "${Intl.plural(count, one: '${count} இலக்கக் குறியீடு', other: '${count} இலக்கக் குறியீடு')}";

  static String m9(contact) =>
      "${contact} என்ற மின்னஞ்சலுக்குப் பாதுகாப்புக் குறியீடு அனுப்பப்பட்டது.";

  static String m10(name) => "${name} இயக்கு";

  static String m11(e) => "பிழை ஏற்பட்டது: ${e}";

  static String m12(error) => "குறியீட்டை அனுப்புவதில் பிழை: ${error}";

  static String m13(count) =>
      "${Intl.plural(count, one: '1 செயல் தோல்வி', other: '${count} செயல்கள் தோல்வி')}";

  static String m14(count) =>
      "${Intl.plural(count, one: '1 விஷயத்தைக் கவனியுங்கள்', other: '${count} விஷயங்களைக் கவனியுங்கள்')}";

  static String m15(reporting, total) =>
      "${total} சாதனங்களில் ${reporting} தரவை அனுப்புகின்றன";

  static String m16(count) =>
      "${Intl.plural(count, one: '1 அறிவிப்பைப் படித்ததாகக் குறிக்கவா?', other: '${count} அறிவிப்புகளைப் படித்ததாகக் குறிக்கவா?')}";

  static String m17(count) => "${count} தேர்ந்தெடுக்கப்பட்டது";

  static String m18(count) =>
      "${Intl.plural(count, one: 'அறிவிப்பு', other: 'அறிவிப்புகள்')}";

  static String m19(time) =>
      "${Intl.plural(time, one: '1 வினாடியில் மீண்டும் அனுப்பலாம்', other: '${time} வினாடிகளில் மீண்டும் அனுப்பலாம்')}";

  static String m20(name) => "பக்கம் இல்லை: ${name}";

  static String m21(count) =>
      "${Intl.plural(count, one: 'பயனரைத் தேடு', other: 'பயனர்களைத் தேடு')}";

  static String m22(contact) =>
      "${contact} என்ற எண்ணுக்குப் பாதுகாப்புக் குறியீடு அனுப்பப்பட்டது.";

  static String m23(version) => "${version} பதிப்புக்குப் புதுப்பி";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "accountDeletionDialogBody": m0,
    "acknowledge": MessageLookupByLibrary.simpleMessage("ஒப்புக்கொள்"),
    "acknowledged": MessageLookupByLibrary.simpleMessage(
      "ஒப்புக்கொள்ளப்பட்டது",
    ),
    "actionData": MessageLookupByLibrary.simpleMessage("செயல் தரவு"),
    "actionStatusFailure": MessageLookupByLibrary.simpleMessage("தோல்வி"),
    "actionStatusSuccess": MessageLookupByLibrary.simpleMessage("வெற்றி"),
    "actionTypeActivated": MessageLookupByLibrary.simpleMessage(
      "செயல்படுத்தப்பட்டது",
    ),
    "actionTypeAdded": MessageLookupByLibrary.simpleMessage("சேர்க்கப்பட்டது"),
    "actionTypeAddedComment": MessageLookupByLibrary.simpleMessage(
      "கருத்து சேர்க்கப்பட்டது",
    ),
    "actionTypeAlarmAck": MessageLookupByLibrary.simpleMessage(
      "ஒப்புக்கொள்ளப்பட்டது",
    ),
    "actionTypeAlarmAssigned": MessageLookupByLibrary.simpleMessage(
      "அலாரம் ஒதுக்கப்பட்டது",
    ),
    "actionTypeAlarmClear": MessageLookupByLibrary.simpleMessage(
      "அழிக்கப்பட்டது",
    ),
    "actionTypeAlarmDelete": MessageLookupByLibrary.simpleMessage(
      "அலாரம் அழிக்கப்பட்டது",
    ),
    "actionTypeAlarmUnassigned": MessageLookupByLibrary.simpleMessage(
      "அலாரம் ஒதுக்கீடு நீக்கப்பட்டது",
    ),
    "actionTypeAssignedFromTenant": MessageLookupByLibrary.simpleMessage(
      "டெனன்ட்டிடமிருந்து ஒதுக்கப்பட்டது",
    ),
    "actionTypeAssignedToCustomer": MessageLookupByLibrary.simpleMessage(
      "வாடிக்கையாளருக்கு ஒதுக்கப்பட்டது",
    ),
    "actionTypeAssignedToEdge": MessageLookupByLibrary.simpleMessage(
      "Edge-க்கு ஒதுக்கப்பட்டது",
    ),
    "actionTypeAssignedToTenant": MessageLookupByLibrary.simpleMessage(
      "டெனன்ட்டுக்கு ஒதுக்கப்பட்டது",
    ),
    "actionTypeAttributesDeleted": MessageLookupByLibrary.simpleMessage(
      "பண்புகள் அழிக்கப்பட்டன",
    ),
    "actionTypeAttributesRead": MessageLookupByLibrary.simpleMessage(
      "பண்புகள் படிக்கப்பட்டன",
    ),
    "actionTypeAttributesUpdated": MessageLookupByLibrary.simpleMessage(
      "பண்புகள் புதுப்பிக்கப்பட்டன",
    ),
    "actionTypeCredentialsRead": MessageLookupByLibrary.simpleMessage(
      "அடையாளத் தகவல் படிக்கப்பட்டது",
    ),
    "actionTypeCredentialsUpdated": MessageLookupByLibrary.simpleMessage(
      "அடையாளத் தகவல் புதுப்பிக்கப்பட்டது",
    ),
    "actionTypeDeleted": MessageLookupByLibrary.simpleMessage("அழிக்கப்பட்டது"),
    "actionTypeDeletedComment": MessageLookupByLibrary.simpleMessage(
      "கருத்து அழிக்கப்பட்டது",
    ),
    "actionTypeLockout": MessageLookupByLibrary.simpleMessage(
      "கணக்குப் பூட்டு",
    ),
    "actionTypeLogin": MessageLookupByLibrary.simpleMessage("உள்நுழைவு"),
    "actionTypeLogout": MessageLookupByLibrary.simpleMessage("வெளியேற்றம்"),
    "actionTypeProvisionFailure": MessageLookupByLibrary.simpleMessage(
      "சாதனப் பதிவு தோல்வியடைந்தது",
    ),
    "actionTypeProvisionSuccess": MessageLookupByLibrary.simpleMessage(
      "சாதனம் பதிவு செய்யப்பட்டது",
    ),
    "actionTypeRelationAddOrUpdate": MessageLookupByLibrary.simpleMessage(
      "உறவு புதுப்பிக்கப்பட்டது",
    ),
    "actionTypeRelationDeleted": MessageLookupByLibrary.simpleMessage(
      "உறவு அழிக்கப்பட்டது",
    ),
    "actionTypeRelationsDeleted": MessageLookupByLibrary.simpleMessage(
      "அனைத்து உறவுகளும் அழிக்கப்பட்டன",
    ),
    "actionTypeRpcCall": MessageLookupByLibrary.simpleMessage("RPC அழைப்பு"),
    "actionTypeSmsSent": MessageLookupByLibrary.simpleMessage(
      "SMS அனுப்பப்பட்டது",
    ),
    "actionTypeSuspended": MessageLookupByLibrary.simpleMessage(
      "இடைநிறுத்தப்பட்டது",
    ),
    "actionTypeTimeseriesDeleted": MessageLookupByLibrary.simpleMessage(
      "டெலிமெட்ரி அழிக்கப்பட்டது",
    ),
    "actionTypeTimeseriesUpdated": MessageLookupByLibrary.simpleMessage(
      "டெலிமெட்ரி புதுப்பிக்கப்பட்டது",
    ),
    "actionTypeUnassignedFromCustomer": MessageLookupByLibrary.simpleMessage(
      "வாடிக்கையாளரிடமிருந்து நீக்கப்பட்டது",
    ),
    "actionTypeUnassignedFromEdge": MessageLookupByLibrary.simpleMessage(
      "Edge-இலிருந்து நீக்கப்பட்டது",
    ),
    "actionTypeUpdated": MessageLookupByLibrary.simpleMessage(
      "புதுப்பிக்கப்பட்டது",
    ),
    "actionTypeUpdatedComment": MessageLookupByLibrary.simpleMessage(
      "கருத்து புதுப்பிக்கப்பட்டது",
    ),
    "active": MessageLookupByLibrary.simpleMessage("செயலில்"),
    "activity": MessageLookupByLibrary.simpleMessage("செயல்பாடு"),
    "addCommentMessage": MessageLookupByLibrary.simpleMessage(
      "கருத்தைச் சேர்க்கவும்...",
    ),
    "addVerificationMethod": MessageLookupByLibrary.simpleMessage(
      "சரிபார்ப்பு முறையைச் சேர்",
    ),
    "address": MessageLookupByLibrary.simpleMessage("முகவரி"),
    "address2": MessageLookupByLibrary.simpleMessage("முகவரி 2"),
    "adminSettings": MessageLookupByLibrary.simpleMessage("நிர்வாக அமைப்புகள்"),
    "aiModel": MessageLookupByLibrary.simpleMessage("AI மாதிரி"),
    "alarmAcknowledgeText": MessageLookupByLibrary.simpleMessage(
      "இந்த அலாரத்தை ஒப்புக்கொள்ளவா?",
    ),
    "alarmAcknowledgeTitle": MessageLookupByLibrary.simpleMessage(
      "அலாரத்தை ஒப்புக்கொள்",
    ),
    "alarmClearText": MessageLookupByLibrary.simpleMessage(
      "இந்த அலாரத்தை அழிக்கவா?",
    ),
    "alarmClearTitle": MessageLookupByLibrary.simpleMessage("அலாரத்தை அழி"),
    "alarmSeverityList": MessageLookupByLibrary.simpleMessage(
      "அலாரம் தீவிரங்கள்",
    ),
    "alarmStatusList": MessageLookupByLibrary.simpleMessage("அலாரம் நிலைகள்"),
    "alarmTypeList": MessageLookupByLibrary.simpleMessage(
      "அலாரம் வகைப் பட்டியல்",
    ),
    "alarmTypes": MessageLookupByLibrary.simpleMessage("அலாரம் வகைகள்"),
    "alarms": m1,
    "all": MessageLookupByLibrary.simpleMessage("அனைத்தும்"),
    "allDevices": MessageLookupByLibrary.simpleMessage("அனைத்து சாதனங்கள்"),
    "allowAccess": MessageLookupByLibrary.simpleMessage("அனுமதி கொடு"),
    "anyType": MessageLookupByLibrary.simpleMessage("எந்த வகையும்"),
    "apiKey": MessageLookupByLibrary.simpleMessage("API சாவி"),
    "apiUsageState": MessageLookupByLibrary.simpleMessage(
      "API பயன்பாட்டு நிலை",
    ),
    "appTitle": MessageLookupByLibrary.simpleMessage("Tanuvintech"),
    "appVersion": m2,
    "applyChanges": MessageLookupByLibrary.simpleMessage("மாற்றங்களைச் சேமி"),
    "areYouSure": MessageLookupByLibrary.simpleMessage("உறுதியாகவா?"),
    "areYouSureYouWantToDeactivate": m3,
    "areYouSureYouWantToExit": MessageLookupByLibrary.simpleMessage(
      "வெளியேறவா?",
    ),
    "asset": MessageLookupByLibrary.simpleMessage("சொத்து"),
    "assetDetails": MessageLookupByLibrary.simpleMessage("சொத்து விவரங்கள்"),
    "assetName": MessageLookupByLibrary.simpleMessage("சொத்தின் பெயர்"),
    "assetProfile": MessageLookupByLibrary.simpleMessage("சொத்து சுயவிவரம்"),
    "assets": MessageLookupByLibrary.simpleMessage("சொத்துகள்"),
    "assignedToCustomer": MessageLookupByLibrary.simpleMessage(
      "வாடிக்கையாளருக்கு ஒதுக்கப்பட்டது",
    ),
    "assignedToMe": MessageLookupByLibrary.simpleMessage(
      "எனக்கு ஒதுக்கப்பட்டது",
    ),
    "assignee": MessageLookupByLibrary.simpleMessage("பொறுப்பாளர்"),
    "auditLogDetails": MessageLookupByLibrary.simpleMessage(
      "தணிக்கைப் பதிவு விவரங்கள்",
    ),
    "auditLogs": MessageLookupByLibrary.simpleMessage("தணிக்கைப் பதிவுகள்"),
    "autoUnitSystem": MessageLookupByLibrary.simpleMessage("தானியங்கி"),
    "backupCodeAuthDescription": MessageLookupByLibrary.simpleMessage(
      "உங்கள் மாற்றுக் குறியீடுகளில் ஒன்றை உள்ளிடவும்.",
    ),
    "backupCodeAuthPlaceholder": MessageLookupByLibrary.simpleMessage(
      "மாற்றுக் குறியீடு",
    ),
    "backupCodeSetupSuccessDescription": MessageLookupByLibrary.simpleMessage(
      "அடுத்த முறை உள்நுழையும்போது மாற்றுக் குறியீடுகளைப் பயன்படுத்தலாம்",
    ),
    "backupCodesOnce": MessageLookupByLibrary.simpleMessage(
      "இந்தப் பக்கத்தை விட்டு வெளியேறினால் குறியீடுகளை மீண்டும் காட்ட முடியாது. மேலே உள்ள விருப்பங்களால் பாதுகாப்பாகச் சேமிக்கவும்.",
    ),
    "backupCodesPrint": MessageLookupByLibrary.simpleMessage(
      "கணக்கில் உள்நுழையத் தேவைப்படும்போது கையில் இருக்க இந்தக் குறியீடுகளை அச்சிட்டு வைக்கவும். ஒவ்வொரு குறியீட்டையும் ஒரு முறை மட்டுமே பயன்படுத்தலாம்.",
    ),
    "calculatedField": MessageLookupByLibrary.simpleMessage(
      "கணக்கிடப்பட்ட புலம்",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("ரத்துசெய்"),
    "cantDeleteUserAccount": MessageLookupByLibrary.simpleMessage(
      "பயனர் கணக்கை அழிக்க முடியவில்லை",
    ),
    "cantLaunchUrlLink": m4,
    "changePassword": MessageLookupByLibrary.simpleMessage(
      "கடவுச்சொல்லை மாற்று",
    ),
    "city": MessageLookupByLibrary.simpleMessage("நகரம்"),
    "clear": MessageLookupByLibrary.simpleMessage("அழி"),
    "cleared": MessageLookupByLibrary.simpleMessage("அழிக்கப்பட்டது"),
    "close": MessageLookupByLibrary.simpleMessage("மூடு"),
    "confirmToCloseTheApp": MessageLookupByLibrary.simpleMessage(
      "செயலியை மூட உறுதிப்படுத்தவும்",
    ),
    "connectionError": MessageLookupByLibrary.simpleMessage("இணைப்புப் பிழை"),
    "copiedToClipboard": MessageLookupByLibrary.simpleMessage(
      "நகலெடுக்கப்பட்டது",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("நகலெடு"),
    "copy32digitsKeyToYourAuthenticationAppOrScanQrcode":
        MessageLookupByLibrary.simpleMessage(
          "32 இலக்கச் சாவியை அங்கீகார செயலியில் நகலெடுக்கவும் அல்லது கீழே உள்ள QR குறியீட்டை ஸ்கேன் செய்யவும்",
        ),
    "country": MessageLookupByLibrary.simpleMessage("நாடு"),
    "createAccount": MessageLookupByLibrary.simpleMessage("கணக்கை உருவாக்கு"),
    "created": MessageLookupByLibrary.simpleMessage("உருவாக்கியது"),
    "critical": MessageLookupByLibrary.simpleMessage("மிகத் தீவிரம்"),
    "currentPassword": MessageLookupByLibrary.simpleMessage(
      "தற்போதைய கடவுச்சொல்",
    ),
    "currentPasswordRequireText": MessageLookupByLibrary.simpleMessage(
      "தற்போதைய கடவுச்சொல் தேவை.",
    ),
    "customer": MessageLookupByLibrary.simpleMessage("வாடிக்கையாளர்"),
    "customerDetails": MessageLookupByLibrary.simpleMessage(
      "வாடிக்கையாளர் விவரங்கள்",
    ),
    "customers": MessageLookupByLibrary.simpleMessage("வாடிக்கையாளர்கள்"),
    "dashboards": m5,
    "days": MessageLookupByLibrary.simpleMessage("நாட்கள்"),
    "delete": MessageLookupByLibrary.simpleMessage("அழி"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("கணக்கை அழி"),
    "deleteComment": MessageLookupByLibrary.simpleMessage("கருத்தை அழி"),
    "deleteSelectedNotifications": m6,
    "details": MessageLookupByLibrary.simpleMessage("விவரங்கள்"),
    "deviceList": MessageLookupByLibrary.simpleMessage("சாதனப் பட்டியல்"),
    "deviceName": MessageLookupByLibrary.simpleMessage("சாதனப் பெயர்"),
    "deviceProfile": MessageLookupByLibrary.simpleMessage("சாதன சுயவிவரம்"),
    "devices": m7,
    "digitsCode": m8,
    "discardChanges": MessageLookupByLibrary.simpleMessage(
      "மாற்றங்களைக் கைவிடு",
    ),
    "domain": MessageLookupByLibrary.simpleMessage("டொமைன்"),
    "done": MessageLookupByLibrary.simpleMessage("முடிந்தது"),
    "downloadTxt": MessageLookupByLibrary.simpleMessage("பதிவிறக்கு (txt)"),
    "duration": MessageLookupByLibrary.simpleMessage("கால அளவு"),
    "edge": MessageLookupByLibrary.simpleMessage("Edge"),
    "edit": MessageLookupByLibrary.simpleMessage("திருத்து"),
    "editProfile": MessageLookupByLibrary.simpleMessage(
      "சுயவிவரத்தைத் திருத்து",
    ),
    "edited": MessageLookupByLibrary.simpleMessage("திருத்தப்பட்டது"),
    "email": MessageLookupByLibrary.simpleMessage("மின்னஞ்சல்"),
    "emailAuthDescription": m9,
    "emailAuthPlaceholder": MessageLookupByLibrary.simpleMessage(
      "மின்னஞ்சல் குறியீடு",
    ),
    "emailInvalidText": MessageLookupByLibrary.simpleMessage(
      "மின்னஞ்சல் வடிவம் தவறு.",
    ),
    "emailSetupSuccessDescription": MessageLookupByLibrary.simpleMessage(
      "அடுத்த முறை உள்நுழையும்போது உங்கள் மின்னஞ்சலுக்கு வரும் குறியீட்டை உள்ளிட வேண்டும்",
    ),
    "emailVerificationSentText": MessageLookupByLibrary.simpleMessage(
      "சரிபார்ப்பு விவரங்களுடன் இந்த முகவரிக்கு மின்னஞ்சல் அனுப்பப்பட்டது ",
    ),
    "enableProvider": m10,
    "enter6digitsKeyFromYourAppHere": MessageLookupByLibrary.simpleMessage(
      "உங்கள் செயலியில் உள்ள 6 இலக்கக் குறியீட்டை இங்கே உள்ளிடவும்:",
    ),
    "enterAPhoneNumberToUseAsYourAuthenticator":
        MessageLookupByLibrary.simpleMessage(
          "சரிபார்ப்புக்குப் பயன்படுத்தும் தொலைபேசி எண்ணை உள்ளிடவும்",
        ),
    "enterAnEmailToUseAsYourAuthenticator":
        MessageLookupByLibrary.simpleMessage(
          "சரிபார்ப்புக்குப் பயன்படுத்தும் மின்னஞ்சலை உள்ளிடவும்.",
        ),
    "entityType": MessageLookupByLibrary.simpleMessage("பொருளின் வகை"),
    "entityView": MessageLookupByLibrary.simpleMessage("பொருள் காட்சி"),
    "errorOccured": m11,
    "errorSendingCode": m12,
    "failedToConnectToServer": MessageLookupByLibrary.simpleMessage(
      "சேவையகத்துடன் இணைக்க முடியவில்லை",
    ),
    "failedToLoadAlarmDetails": MessageLookupByLibrary.simpleMessage(
      "அலாரம் விவரங்களை ஏற்ற முடியவில்லை",
    ),
    "failedToLoadTheList": MessageLookupByLibrary.simpleMessage(
      "பட்டியலை ஏற்ற முடியவில்லை",
    ),
    "failedToPerformOperation": m13,
    "failedToSaveImage": MessageLookupByLibrary.simpleMessage(
      "படத்தைச் சேமிக்க முடியவில்லை",
    ),
    "failureDetails": MessageLookupByLibrary.simpleMessage("தோல்வி விவரங்கள்"),
    "fatalApplicationErrorOccurred": MessageLookupByLibrary.simpleMessage(
      "செயலியில் கடும் பிழை ஏற்பட்டது:",
    ),
    "fatalError": MessageLookupByLibrary.simpleMessage("கடும் பிழை"),
    "filters": MessageLookupByLibrary.simpleMessage("வடிகட்டிகள்"),
    "firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase":
        MessageLookupByLibrary.simpleMessage(
          "புஷ் அறிவிப்புகள் அமைக்கப்படவில்லை.",
        ),
    "firstName": MessageLookupByLibrary.simpleMessage("முதல் பெயர்"),
    "getBackupCode": MessageLookupByLibrary.simpleMessage(
      "காப்புக் குறியீட்டைப் பெறவும்",
    ),
    "goBack": MessageLookupByLibrary.simpleMessage("திரும்பிச் செல்"),
    "hideHomeDashboardToolbar": MessageLookupByLibrary.simpleMessage(
      "முகப்பு டாஷ்போர்டின் கருவிப்பட்டியை மறை",
    ),
    "home": MessageLookupByLibrary.simpleMessage("முகப்பு"),
    "homeAllAlarms": MessageLookupByLibrary.simpleMessage("எல்லா அலாரங்கள்"),
    "homeAllScreens": MessageLookupByLibrary.simpleMessage(
      "எல்லா டாஷ்போர்டுகள்",
    ),
    "homeAttention": m14,
    "homeClear": MessageLookupByLibrary.simpleMessage(
      "எல்லாம் சரியாக இயங்குகிறது",
    ),
    "homeDashboard": MessageLookupByLibrary.simpleMessage("முகப்பு டாஷ்போர்டு"),
    "homeNew": MessageLookupByLibrary.simpleMessage(
      "உங்கள் முதல் சாதனத்திற்குத் தயார்",
    ),
    "homeNoData": MessageLookupByLibrary.simpleMessage("தரவை அனுப்பவில்லை"),
    "homeQueue": MessageLookupByLibrary.simpleMessage("முதலில் பாருங்கள்"),
    "homeQueueEmpty": MessageLookupByLibrary.simpleMessage(
      "உங்களுக்காக எதுவும் காத்திருக்கவில்லை.",
    ),
    "homeReporting": m15,
    "homeScreens": MessageLookupByLibrary.simpleMessage("உங்கள் திரைகள்"),
    "hours": MessageLookupByLibrary.simpleMessage("மணிநேரம்"),
    "hybridUnitSystem": MessageLookupByLibrary.simpleMessage("கலப்பு"),
    "imageSavedToGallery": MessageLookupByLibrary.simpleMessage(
      "படம் கேலரியில் சேமிக்கப்பட்டது",
    ),
    "imperialUnitSystem": MessageLookupByLibrary.simpleMessage("இம்பீரியல்"),
    "inactive": MessageLookupByLibrary.simpleMessage("செயலற்றது"),
    "indeterminate": MessageLookupByLibrary.simpleMessage("வரையறுக்கப்படாதது"),
    "isRequiredText": MessageLookupByLibrary.simpleMessage("தேவை."),
    "job": MessageLookupByLibrary.simpleMessage("பணி"),
    "label": MessageLookupByLibrary.simpleMessage("லேபிள்"),
    "language": MessageLookupByLibrary.simpleMessage("மொழி"),
    "lastName": MessageLookupByLibrary.simpleMessage("கடைசிப் பெயர்"),
    "listIsEmptyText": MessageLookupByLibrary.simpleMessage(
      "பட்டியல் காலியாக உள்ளது.",
    ),
    "login": MessageLookupByLibrary.simpleMessage("உள்நுழை"),
    "loginToApp": MessageLookupByLibrary.simpleMessage("செயலியில் உள்நுழை"),
    "loginToYourAccount": MessageLookupByLibrary.simpleMessage(
      "உங்கள் கணக்கில் உள்நுழையவும்",
    ),
    "loginWith": MessageLookupByLibrary.simpleMessage("இதன் மூலம் உள்நுழை"),
    "logout": MessageLookupByLibrary.simpleMessage("வெளியேறு"),
    "major": MessageLookupByLibrary.simpleMessage("பெரியது"),
    "markAllAsRead": MessageLookupByLibrary.simpleMessage(
      "அனைத்தையும் படித்ததாகக் குறி",
    ),
    "markAsRead": MessageLookupByLibrary.simpleMessage("படித்ததாகக் குறி"),
    "markSelectedNotificationsAsRead": m16,
    "metricUnitSystem": MessageLookupByLibrary.simpleMessage("மெட்ரிக்"),
    "mfaProviderBackupCode": MessageLookupByLibrary.simpleMessage(
      "மாற்றுக் குறியீடு",
    ),
    "mfaProviderEmail": MessageLookupByLibrary.simpleMessage("மின்னஞ்சல்"),
    "mfaProviderSms": MessageLookupByLibrary.simpleMessage("SMS"),
    "mfaProviderTopt": MessageLookupByLibrary.simpleMessage("அங்கீகார செயலி"),
    "minor": MessageLookupByLibrary.simpleMessage("சிறியது"),
    "minutes": MessageLookupByLibrary.simpleMessage("நிமிடங்கள்"),
    "mobileApp": MessageLookupByLibrary.simpleMessage("மொபைல் செயலி"),
    "mobileAppBundle": MessageLookupByLibrary.simpleMessage(
      "மொபைல் செயலித் தொகுப்பு",
    ),
    "mobileDashboardShouldBeConfiguredInDeviceProfile":
        MessageLookupByLibrary.simpleMessage(
          "சாதன சுயவிவரத்தில் மொபைல் டாஷ்போர்டை அமைக்க வேண்டும்!",
        ),
    "more": MessageLookupByLibrary.simpleMessage("மேலும்"),
    "nSelected": m17,
    "newPassword": MessageLookupByLibrary.simpleMessage("புதிய கடவுச்சொல்"),
    "newPassword2": MessageLookupByLibrary.simpleMessage(
      "புதிய கடவுச்சொல்லை உறுதிப்படுத்து",
    ),
    "newPassword2RequireText": MessageLookupByLibrary.simpleMessage(
      "புதிய கடவுச்சொல்லை மீண்டும் உள்ளிடவும்.",
    ),
    "newPasswordRequireText": MessageLookupByLibrary.simpleMessage(
      "புதிய கடவுச்சொல் தேவை.",
    ),
    "newUserText": MessageLookupByLibrary.simpleMessage("புதிய பயனரா?"),
    "next": MessageLookupByLibrary.simpleMessage("அடுத்து"),
    "no": MessageLookupByLibrary.simpleMessage("இல்லை"),
    "no2faProvidersFound": MessageLookupByLibrary.simpleMessage(
      "இரு-படி சரிபார்ப்பு முறைகள் இல்லை",
    ),
    "noAlarmsFound": MessageLookupByLibrary.simpleMessage("அலாரங்கள் இல்லை"),
    "noAssetsFound": MessageLookupByLibrary.simpleMessage("சொத்துகள் இல்லை"),
    "noAuditLogsFound": MessageLookupByLibrary.simpleMessage(
      "தணிக்கைப் பதிவுகள் இல்லை",
    ),
    "noCustomersFound": MessageLookupByLibrary.simpleMessage(
      "வாடிக்கையாளர்கள் இல்லை",
    ),
    "noDashboardsFound": MessageLookupByLibrary.simpleMessage(
      "டாஷ்போர்டுகள் இல்லை",
    ),
    "noDevicesFound": MessageLookupByLibrary.simpleMessage("சாதனங்கள் இல்லை"),
    "noNotificationsFound": MessageLookupByLibrary.simpleMessage(
      "அறிவிப்புகள் இல்லை",
    ),
    "noResultsFound": MessageLookupByLibrary.simpleMessage("முடிவுகள் இல்லை"),
    "noTenantsFound": MessageLookupByLibrary.simpleMessage("டெனன்ட்கள் இல்லை"),
    "notFound": MessageLookupByLibrary.simpleMessage("கிடைக்கவில்லை"),
    "notImplemented": MessageLookupByLibrary.simpleMessage("இந்த வசதி இல்லை!"),
    "notificationRequest": MessageLookupByLibrary.simpleMessage(
      "அறிவிப்புக் கோரிக்கை",
    ),
    "notificationRule": MessageLookupByLibrary.simpleMessage("அறிவிப்பு விதி"),
    "notificationTarget": MessageLookupByLibrary.simpleMessage(
      "அறிவிப்புப் பெறுநர்",
    ),
    "notificationTemplate": MessageLookupByLibrary.simpleMessage(
      "அறிவிப்பு வார்ப்புரு",
    ),
    "notifications": m18,
    "oauth2Client": MessageLookupByLibrary.simpleMessage("OAuth2 கிளையன்ட்"),
    "openSettingsAndGrantAccessToCameraToContinue":
        MessageLookupByLibrary.simpleMessage(
          "தொடர, அமைப்புகளில் கேமராவுக்கு அனுமதி கொடுக்கவும்",
        ),
    "openSourceLicenses": MessageLookupByLibrary.simpleMessage(
      "திறந்த மூல உரிமங்கள்",
    ),
    "or": MessageLookupByLibrary.simpleMessage("அல்லது"),
    "originator": MessageLookupByLibrary.simpleMessage("மூலம்"),
    "otaPackage": MessageLookupByLibrary.simpleMessage("OTA தொகுப்பு"),
    "password": MessageLookupByLibrary.simpleMessage("கடவுச்சொல்"),
    "passwordErrorNotification": MessageLookupByLibrary.simpleMessage(
      "உள்ளிட்ட கடவுச்சொற்கள் ஒன்றாக இருக்க வேண்டும்!",
    ),
    "passwordForgotText": MessageLookupByLibrary.simpleMessage(
      "கடவுச்சொல் மறந்துவிட்டதா?",
    ),
    "passwordReset": MessageLookupByLibrary.simpleMessage(
      "கடவுச்சொல்லை மீட்டமை",
    ),
    "passwordResetText": MessageLookupByLibrary.simpleMessage(
      "உங்கள் கணக்கின் மின்னஞ்சலை உள்ளிடவும்; கடவுச்சொல்லை மீட்டமைக்கும் இணைப்பை அனுப்புவோம்",
    ),
    "passwordSuccessNotification": MessageLookupByLibrary.simpleMessage(
      "கடவுச்சொல் மாற்றப்பட்டது",
    ),
    "phone": MessageLookupByLibrary.simpleMessage("தொலைபேசி"),
    "phoneIsInvalid": MessageLookupByLibrary.simpleMessage("தொலைபேசி எண் தவறு"),
    "phoneIsRequired": MessageLookupByLibrary.simpleMessage(
      "தொலைபேசி எண் தேவை",
    ),
    "phoneNumberHelperText": MessageLookupByLibrary.simpleMessage(
      "E.164 வடிவில் தொலைபேசி எண், எ.கா. +919876543210",
    ),
    "pleaseContactYourSystemAdministrator":
        MessageLookupByLibrary.simpleMessage(
          "கணினி நிர்வாகியைத் தொடர்புகொள்ளவும்",
        ),
    "pleaseScanQrCodeOnYourDevice": MessageLookupByLibrary.simpleMessage(
      "உங்கள் சாதனத்தில் உள்ள QR குறியீட்டை ஸ்கேன் செய்யவும்",
    ),
    "plusAlarmType": MessageLookupByLibrary.simpleMessage("+ அலாரம் வகை"),
    "postalCode": MessageLookupByLibrary.simpleMessage("அஞ்சல் குறியீடு"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("தனியுரிமைக் கொள்கை"),
    "profile": MessageLookupByLibrary.simpleMessage("சுயவிவரம்"),
    "profileSuccessNotification": MessageLookupByLibrary.simpleMessage(
      "சுயவிவரம் புதுப்பிக்கப்பட்டது",
    ),
    "pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator":
        MessageLookupByLibrary.simpleMessage(
          "புஷ் அறிவிப்புகள் அமைக்கப்படவில்லை.\nகணினி நிர்வாகியைத் தொடர்புகொள்ளவும்.",
        ),
    "queue": MessageLookupByLibrary.simpleMessage("வரிசை"),
    "queueStats": MessageLookupByLibrary.simpleMessage("வரிசைப் புள்ளிவிவரம்"),
    "refresh": MessageLookupByLibrary.simpleMessage("மீண்டும் ஏற்று"),
    "requestPasswordReset": MessageLookupByLibrary.simpleMessage(
      "மீட்டமைப்பு இணைப்பைக் கேள்",
    ),
    "requestedEntityDoesNotExists": MessageLookupByLibrary.simpleMessage(
      "கேட்ட பொருள் இல்லை.",
    ),
    "resend": MessageLookupByLibrary.simpleMessage("மீண்டும் அனுப்பு"),
    "resendCode": MessageLookupByLibrary.simpleMessage(
      "குறியீட்டை மீண்டும் அனுப்பு",
    ),
    "resendCodeWait": m19,
    "reset": MessageLookupByLibrary.simpleMessage("மீட்டமை"),
    "retry": MessageLookupByLibrary.simpleMessage("மீண்டும் முயற்சி செய்"),
    "routeNotDefined": m20,
    "rpc": MessageLookupByLibrary.simpleMessage("RPC"),
    "ruleChain": MessageLookupByLibrary.simpleMessage("விதிச் சங்கிலி"),
    "ruleNode": MessageLookupByLibrary.simpleMessage("விதி முனை"),
    "scanACode": MessageLookupByLibrary.simpleMessage("குறியீட்டை ஸ்கேன் செய்"),
    "scanQrCode": MessageLookupByLibrary.simpleMessage(
      "QR குறியீட்டை ஸ்கேன் செய்",
    ),
    "search": MessageLookupByLibrary.simpleMessage("தேடு"),
    "searchResults": MessageLookupByLibrary.simpleMessage("தேடல் முடிவுகள்"),
    "searchUsers": m21,
    "seconds": MessageLookupByLibrary.simpleMessage("வினாடிகள்"),
    "security": MessageLookupByLibrary.simpleMessage("பாதுகாப்பு"),
    "selectAll": MessageLookupByLibrary.simpleMessage(
      "ஏற்றிய அனைத்தையும் தேர்ந்தெடு",
    ),
    "selectCountry": MessageLookupByLibrary.simpleMessage(
      "நாட்டைத் தேர்ந்தெடு",
    ),
    "selectMethod": MessageLookupByLibrary.simpleMessage(
      "முறையைத் தேர்வு செய்யவும்",
    ),
    "selectWayToVerify": MessageLookupByLibrary.simpleMessage(
      "சரிபார்க்கும் வழியைத் தேர்ந்தெடுக்கவும்",
    ),
    "sendCode": MessageLookupByLibrary.simpleMessage("குறியீட்டை அனுப்பு"),
    "setUpAVerificationMethod": MessageLookupByLibrary.simpleMessage(
      "சரிபார்ப்பு முறையை அமை",
    ),
    "setUpAVerificationMethodToContinueWithYourLogin":
        MessageLookupByLibrary.simpleMessage(
          "உள்நுழைவைத் தொடர ஒரு சரிபார்ப்பு முறையை அமைக்கவும்",
        ),
    "setUpVerificationMethod": MessageLookupByLibrary.simpleMessage(
      "சரிபார்ப்பு முறையை அமைக்கவும்",
    ),
    "severity": MessageLookupByLibrary.simpleMessage("தீவிரம்"),
    "smsAuthDescription": m22,
    "smsAuthPlaceholder": MessageLookupByLibrary.simpleMessage("SMS குறியீடு"),
    "smsSetupSuccessDescription": MessageLookupByLibrary.simpleMessage(
      "அடுத்த முறை உள்நுழையும்போது உங்கள் தொலைபேசிக்கு வரும் குறியீட்டை உள்ளிட வேண்டும்",
    ),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "ஏதோ தவறு நடந்தது",
    ),
    "startTime": MessageLookupByLibrary.simpleMessage("தொடக்க நேரம்"),
    "stateOrProvince": MessageLookupByLibrary.simpleMessage("மாநிலம்"),
    "status": MessageLookupByLibrary.simpleMessage("நிலை"),
    "systemAdministrator": MessageLookupByLibrary.simpleMessage(
      "கணினி நிர்வாகி",
    ),
    "tbResource": MessageLookupByLibrary.simpleMessage("வளம்"),
    "tenant": MessageLookupByLibrary.simpleMessage("டெனன்ட்"),
    "tenantAdministrator": MessageLookupByLibrary.simpleMessage(
      "டெனன்ட் நிர்வாகி",
    ),
    "tenantDetails": MessageLookupByLibrary.simpleMessage(
      "நிறுவனக் கணக்கு விவரங்கள்",
    ),
    "tenantProfile": MessageLookupByLibrary.simpleMessage("டெனன்ட் சுயவிவரம்"),
    "tenants": MessageLookupByLibrary.simpleMessage("டெனன்ட்கள்"),
    "termsOfUse": MessageLookupByLibrary.simpleMessage(
      "பயன்பாட்டு விதிமுறைகள்",
    ),
    "thisActionCannotBeUndone": MessageLookupByLibrary.simpleMessage(
      "இந்தச் செயலைத் திரும்பப் பெற முடியாது",
    ),
    "thisWillMakeYourAccountLessSecure": MessageLookupByLibrary.simpleMessage(
      "இது உங்கள் கணக்கின் பாதுகாப்பைக் குறைக்கும்",
    ),
    "title": MessageLookupByLibrary.simpleMessage("தலைப்பு"),
    "toggleCamera": MessageLookupByLibrary.simpleMessage("கேமராவை மாற்று"),
    "toggleFlash": MessageLookupByLibrary.simpleMessage("ஃபிளாஷை மாற்று"),
    "toptAuthPlaceholder": MessageLookupByLibrary.simpleMessage("குறியீடு"),
    "totpAuthDescription": MessageLookupByLibrary.simpleMessage(
      "உங்கள் அங்கீகார செயலியில் உள்ள பாதுகாப்புக் குறியீட்டை உள்ளிடவும்.",
    ),
    "totpSetupSuccessDescription": MessageLookupByLibrary.simpleMessage(
      "அடுத்த முறை உள்நுழையும்போது சரிபார்ப்புக் குறியீட்டை உள்ளிட வேண்டும்",
    ),
    "tryAgain": MessageLookupByLibrary.simpleMessage("மீண்டும் முயற்சி செய்"),
    "tryAnotherWay": MessageLookupByLibrary.simpleMessage(
      "வேறு வழியில் முயற்சி செய்",
    ),
    "tryRefiningYourQuery": MessageLookupByLibrary.simpleMessage(
      "தேடலை மாற்றி முயற்சி செய்யவும்",
    ),
    "tryRefreshing": MessageLookupByLibrary.simpleMessage(
      "மீண்டும் ஏற்றிப் பார்க்கவும்",
    ),
    "twofactorAuthentication": MessageLookupByLibrary.simpleMessage(
      "இரு-படி சரிபார்ப்பு",
    ),
    "twofactorAuthenticationIsRequired": MessageLookupByLibrary.simpleMessage(
      "இரு-படி சரிபார்ப்பு கட்டாயம்",
    ),
    "twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou":
        MessageLookupByLibrary.simpleMessage(
          "இரு-படி சரிபார்ப்பு உங்கள் கணக்கைப் பாதுகாக்கிறது. உள்நுழையும்போது ஒரு பாதுகாப்புக் குறியீட்டை உள்ளிட்டால் போதும்.",
        ),
    "type": MessageLookupByLibrary.simpleMessage("வகை"),
    "unableToUseCamera": MessageLookupByLibrary.simpleMessage(
      "கேமராவைப் பயன்படுத்த முடியவில்லை",
    ),
    "unacknowledged": MessageLookupByLibrary.simpleMessage(
      "ஒப்புக்கொள்ளப்படாதது",
    ),
    "unassigned": MessageLookupByLibrary.simpleMessage("ஒதுக்கப்படவில்லை"),
    "unexpectedError": MessageLookupByLibrary.simpleMessage("எதிர்பாராத பிழை"),
    "unitSystem": MessageLookupByLibrary.simpleMessage("அலகு முறை"),
    "unknownError": MessageLookupByLibrary.simpleMessage("அறியாத பிழை."),
    "unread": MessageLookupByLibrary.simpleMessage("படிக்காதவை"),
    "unsavedChanges": MessageLookupByLibrary.simpleMessage(
      "சேமிக்காத மாற்றங்கள்",
    ),
    "update": MessageLookupByLibrary.simpleMessage("புதுப்பி"),
    "updateRequired": MessageLookupByLibrary.simpleMessage("புதுப்பிப்பு தேவை"),
    "updateTo": m23,
    "url": MessageLookupByLibrary.simpleMessage("இணைப்பு"),
    "user": MessageLookupByLibrary.simpleMessage("பயனர்"),
    "users": MessageLookupByLibrary.simpleMessage("பயனர்கள்"),
    "verificationCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "சரிபார்ப்புக் குறியீட்டின் வடிவம் தவறு",
    ),
    "verificationCodeManyRequest": MessageLookupByLibrary.simpleMessage(
      "பல முறை முயன்றுவிட்டீர்கள்; சிறிது நேரம் கழித்து முயலவும்",
    ),
    "verificationRequired": MessageLookupByLibrary.simpleMessage(
      "சரிபார்ப்பு தேவை",
    ),
    "verifyYourIdentity": MessageLookupByLibrary.simpleMessage(
      "உங்கள் அடையாளத்தைச் சரிபார்க்கவும்",
    ),
    "viewAll": MessageLookupByLibrary.simpleMessage("அனைத்தையும் காண்"),
    "viewDashboard": MessageLookupByLibrary.simpleMessage("டாஷ்போர்டைக் காண்"),
    "warning": MessageLookupByLibrary.simpleMessage("எச்சரிக்கை"),
    "widgetType": MessageLookupByLibrary.simpleMessage("விட்ஜெட் வகை"),
    "widgetsBundle": MessageLookupByLibrary.simpleMessage("விட்ஜெட் தொகுப்பு"),
    "yes": MessageLookupByLibrary.simpleMessage("ஆம்"),
    "yesDeactivate": MessageLookupByLibrary.simpleMessage("ஆம், நிறுத்து"),
    "yesDiscard": MessageLookupByLibrary.simpleMessage("ஆம், கைவிடு"),
    "youHaveUnsavedChangesAreYouSureYouWantTo":
        MessageLookupByLibrary.simpleMessage(
          "சேமிக்காத மாற்றங்கள் உள்ளன. இந்தப் பக்கத்தை விட்டு வெளியேறவா?",
        ),
  };
}
