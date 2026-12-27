// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Tanuvintech`
  String get appTitle {
    return Intl.message('Tanuvintech', name: 'appTitle', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `{count, plural, =1{Device} other{Devices}}`
  String devices(int count) {
    return Intl.plural(
      count,
      one: 'Device',
      other: 'Devices',
      name: 'devices',
      desc: '',
      args: [count],
    );
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `Customers`
  String get customers {
    return Intl.message('Customers', name: 'customers', desc: '', args: []);
  }

  /// `Assets`
  String get assets {
    return Intl.message('Assets', name: 'assets', desc: '', args: []);
  }

  /// `Tenants`
  String get tenants {
    return Intl.message('Tenants', name: 'tenants', desc: '', args: []);
  }

  /// `Audit Logs`
  String get auditLogs {
    return Intl.message('Audit Logs', name: 'auditLogs', desc: '', args: []);
  }

  /// `No customers found`
  String get noCustomersFound {
    return Intl.message(
      'No customers found',
      name: 'noCustomersFound',
      desc: '',
      args: [],
    );
  }

  /// `No assets found`
  String get noAssetsFound {
    return Intl.message(
      'No assets found',
      name: 'noAssetsFound',
      desc: '',
      args: [],
    );
  }

  /// `No tenants found`
  String get noTenantsFound {
    return Intl.message(
      'No tenants found',
      name: 'noTenantsFound',
      desc: '',
      args: [],
    );
  }

  /// `No devices found`
  String get noDevicesFound {
    return Intl.message(
      'No devices found',
      name: 'noDevicesFound',
      desc: '',
      args: [],
    );
  }

  /// `No audit logs found`
  String get noAuditLogsFound {
    return Intl.message(
      'No audit logs found',
      name: 'noAuditLogsFound',
      desc: '',
      args: [],
    );
  }

  /// `Log Out`
  String get logout {
    return Intl.message('Log Out', name: 'logout', desc: '', args: []);
  }

  /// `Log In`
  String get login {
    return Intl.message('Log In', name: 'login', desc: '', args: []);
  }

  /// `Login to your account`
  String get loginToYourAccount {
    return Intl.message(
      'Login to your account',
      name: 'loginToYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Invalid email format.`
  String get emailInvalidText {
    return Intl.message(
      'Invalid email format.',
      name: 'emailInvalidText',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Forgot Password?`
  String get passwordForgotText {
    return Intl.message(
      'Forgot Password?',
      name: 'passwordForgotText',
      desc: '',
      args: [],
    );
  }

  /// `Reset password`
  String get passwordReset {
    return Intl.message(
      'Reset password',
      name: 'passwordReset',
      desc: '',
      args: [],
    );
  }

  /// `Enter the email associated with your account and we'll send an email with password reset link`
  String get passwordResetText {
    return Intl.message(
      'Enter the email associated with your account and we\'ll send an email with password reset link',
      name: 'passwordResetText',
      desc: '',
      args: [],
    );
  }

  /// `Request password reset`
  String get requestPasswordReset {
    return Intl.message(
      'Request password reset',
      name: 'requestPasswordReset',
      desc: '',
      args: [],
    );
  }

  /// `OR`
  String get or {
    return Intl.message('OR', name: 'or', desc: '', args: []);
  }

  /// `No`
  String get no {
    return Intl.message('No', name: 'no', desc: '', args: []);
  }

  /// `Yes`
  String get yes {
    return Intl.message('Yes', name: 'yes', desc: '', args: []);
  }

  /// `Title`
  String get title {
    return Intl.message('Title', name: 'title', desc: '', args: []);
  }

  /// `Country`
  String get country {
    return Intl.message('Country', name: 'country', desc: '', args: []);
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `State / Province`
  String get stateOrProvince {
    return Intl.message(
      'State / Province',
      name: 'stateOrProvince',
      desc: '',
      args: [],
    );
  }

  /// `Zip / Postal Code`
  String get postalCode {
    return Intl.message(
      'Zip / Postal Code',
      name: 'postalCode',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Address 2`
  String get address2 {
    return Intl.message('Address 2', name: 'address2', desc: '', args: []);
  }

  /// `Phone`
  String get phone {
    return Intl.message('Phone', name: 'phone', desc: '', args: []);
  }

  /// `Clear Alarm`
  String get alarmClearTitle {
    return Intl.message(
      'Clear Alarm',
      name: 'alarmClearTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to clear Alarm?`
  String get alarmClearText {
    return Intl.message(
      'Are you sure you want to clear Alarm?',
      name: 'alarmClearText',
      desc: '',
      args: [],
    );
  }

  /// `Acknowledge Alarm`
  String get alarmAcknowledgeTitle {
    return Intl.message(
      'Acknowledge Alarm',
      name: 'alarmAcknowledgeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to acknowledge Alarm?`
  String get alarmAcknowledgeText {
    return Intl.message(
      'Are you sure you want to acknowledge Alarm?',
      name: 'alarmAcknowledgeText',
      desc: '',
      args: [],
    );
  }

  /// `Asset name`
  String get assetName {
    return Intl.message('Asset name', name: 'assetName', desc: '', args: []);
  }

  /// `Type`
  String get type {
    return Intl.message('Type', name: 'type', desc: '', args: []);
  }

  /// `Label`
  String get label {
    return Intl.message('Label', name: 'label', desc: '', args: []);
  }

  /// `Assigned to customer`
  String get assignedToCustomer {
    return Intl.message(
      'Assigned to customer',
      name: 'assignedToCustomer',
      desc: '',
      args: [],
    );
  }

  /// `Audit log details`
  String get auditLogDetails {
    return Intl.message(
      'Audit log details',
      name: 'auditLogDetails',
      desc: '',
      args: [],
    );
  }

  /// `Entity Type`
  String get entityType {
    return Intl.message('Entity Type', name: 'entityType', desc: '', args: []);
  }

  /// `Action data`
  String get actionData {
    return Intl.message('Action data', name: 'actionData', desc: '', args: []);
  }

  /// `Failure details`
  String get failureDetails {
    return Intl.message(
      'Failure details',
      name: 'failureDetails',
      desc: '',
      args: [],
    );
  }

  /// `All devices`
  String get allDevices {
    return Intl.message('All devices', name: 'allDevices', desc: '', args: []);
  }

  /// `Active`
  String get active {
    return Intl.message('Active', name: 'active', desc: '', args: []);
  }

  /// `Inactive`
  String get inactive {
    return Intl.message('Inactive', name: 'inactive', desc: '', args: []);
  }

  /// `System Administrator`
  String get systemAdministrator {
    return Intl.message(
      'System Administrator',
      name: 'systemAdministrator',
      desc: '',
      args: [],
    );
  }

  /// `Tenant Administrator`
  String get tenantAdministrator {
    return Intl.message(
      'Tenant Administrator',
      name: 'tenantAdministrator',
      desc: '',
      args: [],
    );
  }

  /// `Customer`
  String get customer {
    return Intl.message('Customer', name: 'customer', desc: '', args: []);
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Current password is required.`
  String get currentPasswordRequireText {
    return Intl.message(
      'Current password is required.',
      name: 'currentPasswordRequireText',
      desc: '',
      args: [],
    );
  }

  /// `Current password`
  String get currentPassword {
    return Intl.message(
      'Current password',
      name: 'currentPassword',
      desc: '',
      args: [],
    );
  }

  /// `New password is required.`
  String get newPasswordRequireText {
    return Intl.message(
      'New password is required.',
      name: 'newPasswordRequireText',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get newPassword {
    return Intl.message(
      'New password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `New password again is required.`
  String get newPassword2RequireText {
    return Intl.message(
      'New password again is required.',
      name: 'newPassword2RequireText',
      desc: '',
      args: [],
    );
  }

  /// `Confirm new password`
  String get newPassword2 {
    return Intl.message(
      'Confirm new password',
      name: 'newPassword2',
      desc: '',
      args: [],
    );
  }

  /// `Entered passwords must be same!`
  String get passwordErrorNotification {
    return Intl.message(
      'Entered passwords must be same!',
      name: 'passwordErrorNotification',
      desc: '',
      args: [],
    );
  }

  /// `Profile successfully updated`
  String get profileSuccessNotification {
    return Intl.message(
      'Profile successfully updated',
      name: 'profileSuccessNotification',
      desc: '',
      args: [],
    );
  }

  /// `Password successfully changed`
  String get passwordSuccessNotification {
    return Intl.message(
      'Password successfully changed',
      name: 'passwordSuccessNotification',
      desc: '',
      args: [],
    );
  }

  /// `Not implemented!`
  String get notImplemented {
    return Intl.message(
      'Not implemented!',
      name: 'notImplemented',
      desc: '',
      args: [],
    );
  }

  /// `The list is currently empty.`
  String get listIsEmptyText {
    return Intl.message(
      'The list is currently empty.',
      name: 'listIsEmptyText',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get tryAgain {
    return Intl.message('Try again', name: 'tryAgain', desc: '', args: []);
  }

  /// `Verify your identity`
  String get verifyYourIdentity {
    return Intl.message(
      'Verify your identity',
      name: 'verifyYourIdentity',
      desc: '',
      args: [],
    );
  }

  /// `Resend code`
  String get resendCode {
    return Intl.message('Resend code', name: 'resendCode', desc: '', args: []);
  }

  /// `Resend code in {time,plural, =1{1 second}other{{time} seconds}}`
  String resendCodeWait(num time) {
    return Intl.message(
      'Resend code in ${Intl.plural(time, one: '1 second', other: '$time seconds')}',
      name: 'resendCodeWait',
      desc: '',
      args: [time],
    );
  }

  /// `Please enter the security code from your authenticator app.`
  String get totpAuthDescription {
    return Intl.message(
      'Please enter the security code from your authenticator app.',
      name: 'totpAuthDescription',
      desc: '',
      args: [],
    );
  }

  /// `A security code has been sent to your phone at {contact}.`
  String smsAuthDescription(Object contact) {
    return Intl.message(
      'A security code has been sent to your phone at $contact.',
      name: 'smsAuthDescription',
      desc: '',
      args: [contact],
    );
  }

  /// `A security code has been sent to your email address at {contact}.`
  String emailAuthDescription(Object contact) {
    return Intl.message(
      'A security code has been sent to your email address at $contact.',
      name: 'emailAuthDescription',
      desc: '',
      args: [contact],
    );
  }

  /// `Please enter one of your backup codes.`
  String get backupCodeAuthDescription {
    return Intl.message(
      'Please enter one of your backup codes.',
      name: 'backupCodeAuthDescription',
      desc: '',
      args: [],
    );
  }

  /// `Invalid verification code format`
  String get verificationCodeInvalid {
    return Intl.message(
      'Invalid verification code format',
      name: 'verificationCodeInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Code`
  String get toptAuthPlaceholder {
    return Intl.message(
      'Code',
      name: 'toptAuthPlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `SMS code`
  String get smsAuthPlaceholder {
    return Intl.message(
      'SMS code',
      name: 'smsAuthPlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `Email code`
  String get emailAuthPlaceholder {
    return Intl.message(
      'Email code',
      name: 'emailAuthPlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `Backup code`
  String get backupCodeAuthPlaceholder {
    return Intl.message(
      'Backup code',
      name: 'backupCodeAuthPlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `Too many requests check verification code`
  String get verificationCodeManyRequest {
    return Intl.message(
      'Too many requests check verification code',
      name: 'verificationCodeManyRequest',
      desc: '',
      args: [],
    );
  }

  /// `Try another way`
  String get tryAnotherWay {
    return Intl.message(
      'Try another way',
      name: 'tryAnotherWay',
      desc: '',
      args: [],
    );
  }

  /// `Select a way to verify`
  String get selectWayToVerify {
    return Intl.message(
      'Select a way to verify',
      name: 'selectWayToVerify',
      desc: '',
      args: [],
    );
  }

  /// `Authenticator app`
  String get mfaProviderTopt {
    return Intl.message(
      'Authenticator app',
      name: 'mfaProviderTopt',
      desc: '',
      args: [],
    );
  }

  /// `SMS`
  String get mfaProviderSms {
    return Intl.message('SMS', name: 'mfaProviderSms', desc: '', args: []);
  }

  /// `Email`
  String get mfaProviderEmail {
    return Intl.message('Email', name: 'mfaProviderEmail', desc: '', args: []);
  }

  /// `Backup code`
  String get mfaProviderBackupCode {
    return Intl.message(
      'Backup code',
      name: 'mfaProviderBackupCode',
      desc: '',
      args: [],
    );
  }

  /// `New User?`
  String get newUserText {
    return Intl.message('New User?', name: 'newUserText', desc: '', args: []);
  }

  /// `Create Account`
  String get createAccount {
    return Intl.message(
      'Create Account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `An email with verification details was sent to the specified email address `
  String get emailVerificationSentText {
    return Intl.message(
      'An email with verification details was sent to the specified email address ',
      name: 'emailVerificationSentText',
      desc: '',
      args: [],
    );
  }

  /// `Resend`
  String get resend {
    return Intl.message('Resend', name: 'resend', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Terms of Use`
  String get termsOfUse {
    return Intl.message('Terms of Use', name: 'termsOfUse', desc: '', args: []);
  }

  /// `First name`
  String get firstName {
    return Intl.message('First name', name: 'firstName', desc: '', args: []);
  }

  /// `Last name`
  String get lastName {
    return Intl.message('Last name', name: 'lastName', desc: '', args: []);
  }

  /// `Assignee`
  String get assignee {
    return Intl.message('Assignee', name: 'assignee', desc: '', args: []);
  }

  /// `Alarm types`
  String get alarmTypes {
    return Intl.message('Alarm types', name: 'alarmTypes', desc: '', args: []);
  }

  /// `Details`
  String get details {
    return Intl.message('Details', name: 'details', desc: '', args: []);
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `Severity`
  String get severity {
    return Intl.message('Severity', name: 'severity', desc: '', args: []);
  }

  /// `Originator`
  String get originator {
    return Intl.message('Originator', name: 'originator', desc: '', args: []);
  }

  /// `Start time`
  String get startTime {
    return Intl.message('Start time', name: 'startTime', desc: '', args: []);
  }

  /// `Duration`
  String get duration {
    return Intl.message('Duration', name: 'duration', desc: '', args: []);
  }

  /// `days`
  String get days {
    return Intl.message('days', name: 'days', desc: '', args: []);
  }

  /// `hours`
  String get hours {
    return Intl.message('hours', name: 'hours', desc: '', args: []);
  }

  /// `minutes`
  String get minutes {
    return Intl.message('minutes', name: 'minutes', desc: '', args: []);
  }

  /// `seconds`
  String get seconds {
    return Intl.message('seconds', name: 'seconds', desc: '', args: []);
  }

  /// `View Dashboard`
  String get viewDashboard {
    return Intl.message(
      'View Dashboard',
      name: 'viewDashboard',
      desc: '',
      args: [],
    );
  }

  /// `Activity`
  String get activity {
    return Intl.message('Activity', name: 'activity', desc: '', args: []);
  }

  /// `Add a comment...`
  String get addCommentMessage {
    return Intl.message(
      'Add a comment...',
      name: 'addCommentMessage',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get clear {
    return Intl.message('Clear', name: 'clear', desc: '', args: []);
  }

  /// `Acknowledge`
  String get acknowledge {
    return Intl.message('Acknowledge', name: 'acknowledge', desc: '', args: []);
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Edit profile`
  String get editProfile {
    return Intl.message(
      'Edit profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Edited`
  String get edited {
    return Intl.message('Edited', name: 'edited', desc: '', args: []);
  }

  /// `Delete comment`
  String get deleteComment {
    return Intl.message(
      'Delete comment',
      name: 'deleteComment',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure?`
  String get areYouSure {
    return Intl.message(
      'Are you sure?',
      name: 'areYouSure',
      desc: '',
      args: [],
    );
  }

  /// `No results found`
  String get noResultsFound {
    return Intl.message(
      'No results found',
      name: 'noResultsFound',
      desc: '',
      args: [],
    );
  }

  /// `Please try refining your query`
  String get tryRefiningYourQuery {
    return Intl.message(
      'Please try refining your query',
      name: 'tryRefiningYourQuery',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load the list`
  String get failedToLoadTheList {
    return Intl.message(
      'Failed to load the list',
      name: 'failedToLoadTheList',
      desc: '',
      args: [],
    );
  }

  /// `Please try refreshing`
  String get tryRefreshing {
    return Intl.message(
      'Please try refreshing',
      name: 'tryRefreshing',
      desc: '',
      args: [],
    );
  }

  /// `Refresh`
  String get refresh {
    return Intl.message('Refresh', name: 'refresh', desc: '', args: []);
  }

  /// `Users`
  String get users {
    return Intl.message('Users', name: 'users', desc: '', args: []);
  }

  /// `Unassigned`
  String get unassigned {
    return Intl.message('Unassigned', name: 'unassigned', desc: '', args: []);
  }

  /// `Failed to load alarm details`
  String get failedToLoadAlarmDetails {
    return Intl.message(
      'Failed to load alarm details',
      name: 'failedToLoadAlarmDetails',
      desc: '',
      args: [],
    );
  }

  /// `Something Went Wrong`
  String get somethingWentWrong {
    return Intl.message(
      'Something Went Wrong',
      name: 'somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Device list`
  String get deviceList {
    return Intl.message('Device list', name: 'deviceList', desc: '', args: []);
  }

  /// `{count, plural, =1{Dashboard} other{Dashboards}}`
  String dashboards(int count) {
    return Intl.plural(
      count,
      one: 'Dashboard',
      other: 'Dashboards',
      name: 'dashboards',
      desc: '',
      args: [count],
    );
  }

  /// `Update required`
  String get updateRequired {
    return Intl.message(
      'Update required',
      name: 'updateRequired',
      desc: '',
      args: [],
    );
  }

  /// `Update to {version}`
  String updateTo(Object version) {
    return Intl.message(
      'Update to $version',
      name: 'updateTo',
      desc: '',
      args: [version],
    );
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Scan a code`
  String get scanACode {
    return Intl.message('Scan a code', name: 'scanACode', desc: '', args: []);
  }

  /// `Allow access`
  String get allowAccess {
    return Intl.message(
      'Allow access',
      name: 'allowAccess',
      desc: '',
      args: [],
    );
  }

  /// `Toggle camera`
  String get toggleCamera {
    return Intl.message(
      'Toggle camera',
      name: 'toggleCamera',
      desc: '',
      args: [],
    );
  }

  /// `Toggle flash`
  String get toggleFlash {
    return Intl.message(
      'Toggle flash',
      name: 'toggleFlash',
      desc: '',
      args: [],
    );
  }

  /// `Unable to use camera`
  String get unableToUseCamera {
    return Intl.message(
      'Unable to use camera',
      name: 'unableToUseCamera',
      desc: '',
      args: [],
    );
  }

  /// `Open settings and grant access to camera to continue`
  String get openSettingsAndGrantAccessToCameraToContinue {
    return Intl.message(
      'Open settings and grant access to camera to continue',
      name: 'openSettingsAndGrantAccessToCameraToContinue',
      desc: '',
      args: [],
    );
  }

  /// `Not Found`
  String get notFound {
    return Intl.message('Not Found', name: 'notFound', desc: '', args: []);
  }

  /// `Route not defined: {name}`
  String routeNotDefined(Object name) {
    return Intl.message(
      'Route not defined: $name',
      name: 'routeNotDefined',
      desc: '',
      args: [name],
    );
  }

  /// `Login with`
  String get loginWith {
    return Intl.message('Login with', name: 'loginWith', desc: '', args: []);
  }

  /// `Scan QR code`
  String get scanQrCode {
    return Intl.message('Scan QR code', name: 'scanQrCode', desc: '', args: []);
  }

  /// `Search results`
  String get searchResults {
    return Intl.message(
      'Search results',
      name: 'searchResults',
      desc: '',
      args: [],
    );
  }

  /// `View all`
  String get viewAll {
    return Intl.message('View all', name: 'viewAll', desc: '', args: []);
  }

  /// `Requested entity does not exists.`
  String get requestedEntityDoesNotExists {
    return Intl.message(
      'Requested entity does not exists.',
      name: 'requestedEntityDoesNotExists',
      desc: '',
      args: [],
    );
  }

  /// `No alarms found`
  String get noAlarmsFound {
    return Intl.message(
      'No alarms found',
      name: 'noAlarmsFound',
      desc: '',
      args: [],
    );
  }

  /// `Filters`
  String get filters {
    return Intl.message('Filters', name: 'filters', desc: '', args: []);
  }

  /// `Alarm status list`
  String get alarmStatusList {
    return Intl.message(
      'Alarm status list',
      name: 'alarmStatusList',
      desc: '',
      args: [],
    );
  }

  /// `Alarm severity list`
  String get alarmSeverityList {
    return Intl.message(
      'Alarm severity list',
      name: 'alarmSeverityList',
      desc: '',
      args: [],
    );
  }

  /// `Cleared`
  String get cleared {
    return Intl.message('Cleared', name: 'cleared', desc: '', args: []);
  }

  /// `Acknowledged`
  String get acknowledged {
    return Intl.message(
      'Acknowledged',
      name: 'acknowledged',
      desc: '',
      args: [],
    );
  }

  /// `Unacknowledged`
  String get unacknowledged {
    return Intl.message(
      'Unacknowledged',
      name: 'unacknowledged',
      desc: '',
      args: [],
    );
  }

  /// `Critical`
  String get critical {
    return Intl.message('Critical', name: 'critical', desc: '', args: []);
  }

  /// `Major`
  String get major {
    return Intl.message('Major', name: 'major', desc: '', args: []);
  }

  /// `Minor`
  String get minor {
    return Intl.message('Minor', name: 'minor', desc: '', args: []);
  }

  /// `Warning`
  String get warning {
    return Intl.message('Warning', name: 'warning', desc: '', args: []);
  }

  /// `Indeterminate`
  String get indeterminate {
    return Intl.message(
      'Indeterminate',
      name: 'indeterminate',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{Search user} other{Search users}}`
  String searchUsers(int count) {
    return Intl.plural(
      count,
      one: 'Search user',
      other: 'Search users',
      name: 'searchUsers',
      desc: '',
      args: [count],
    );
  }

  /// `Reset`
  String get reset {
    return Intl.message('Reset', name: 'reset', desc: '', args: []);
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Alarm type list`
  String get alarmTypeList {
    return Intl.message(
      'Alarm type list',
      name: 'alarmTypeList',
      desc: '',
      args: [],
    );
  }

  /// `Any type`
  String get anyType {
    return Intl.message('Any type', name: 'anyType', desc: '', args: []);
  }

  /// `+ Alarm type`
  String get plusAlarmType {
    return Intl.message(
      '+ Alarm type',
      name: 'plusAlarmType',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `Unread`
  String get unread {
    return Intl.message('Unread', name: 'unread', desc: '', args: []);
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Fatal error`
  String get fatalError {
    return Intl.message('Fatal error', name: 'fatalError', desc: '', args: []);
  }

  /// `Unknown error.`
  String get unknownError {
    return Intl.message(
      'Unknown error.',
      name: 'unknownError',
      desc: '',
      args: [],
    );
  }

  /// `Fatal application error occurred:`
  String get fatalApplicationErrorOccurred {
    return Intl.message(
      'Fatal application error occurred:',
      name: 'fatalApplicationErrorOccurred',
      desc: '',
      args: [],
    );
  }

  /// `Connection error`
  String get connectionError {
    return Intl.message(
      'Connection error',
      name: 'connectionError',
      desc: '',
      args: [],
    );
  }

  /// `Failed to connect to server`
  String get failedToConnectToServer {
    return Intl.message(
      'Failed to connect to server',
      name: 'failedToConnectToServer',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Mobile dashboard should be configured in device profile!`
  String get mobileDashboardShouldBeConfiguredInDeviceProfile {
    return Intl.message(
      'Mobile dashboard should be configured in device profile!',
      name: 'mobileDashboardShouldBeConfiguredInDeviceProfile',
      desc: '',
      args: [],
    );
  }

  /// `Push notifications are not configured.\nPlease contact your system administrator.`
  String
  get pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator {
    return Intl.message(
      'Push notifications are not configured.\nPlease contact your system administrator.',
      name:
          'pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator',
      desc: '',
      args: [],
    );
  }

  /// `Push notifications are not set up.`
  String get firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase {
    return Intl.message(
      'Push notifications are not set up.',
      name: 'firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase',
      desc: '',
      args: [],
    );
  }

  /// `Mark all as read`
  String get markAllAsRead {
    return Intl.message(
      'Mark all as read',
      name: 'markAllAsRead',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Can't launch url: {link}`
  String cantLaunchUrlLink(String link) {
    return Intl.message(
      'Can\'t launch url: $link',
      name: 'cantLaunchUrlLink',
      desc: '',
      args: [link],
    );
  }

  /// `No dashboards found`
  String get noDashboardsFound {
    return Intl.message(
      'No dashboards found',
      name: 'noDashboardsFound',
      desc: '',
      args: [],
    );
  }

  /// `No notifications found`
  String get noNotificationsFound {
    return Intl.message(
      'No notifications found',
      name: 'noNotificationsFound',
      desc: '',
      args: [],
    );
  }

  /// `Mark as read`
  String get markAsRead {
    return Intl.message('Mark as read', name: 'markAsRead', desc: '', args: []);
  }

  /// `Url`
  String get url {
    return Intl.message('Url', name: 'url', desc: '', args: []);
  }

  /// `Please scan QR code on your device`
  String get pleaseScanQrCodeOnYourDevice {
    return Intl.message(
      'Please scan QR code on your device',
      name: 'pleaseScanQrCodeOnYourDevice',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Tenant`
  String get tenant {
    return Intl.message('Tenant', name: 'tenant', desc: '', args: []);
  }

  /// `Tenant profile`
  String get tenantProfile {
    return Intl.message(
      'Tenant profile',
      name: 'tenantProfile',
      desc: '',
      args: [],
    );
  }

  /// `User`
  String get user {
    return Intl.message('User', name: 'user', desc: '', args: []);
  }

  /// `Asset`
  String get asset {
    return Intl.message('Asset', name: 'asset', desc: '', args: []);
  }

  /// `Device profile`
  String get deviceProfile {
    return Intl.message(
      'Device profile',
      name: 'deviceProfile',
      desc: '',
      args: [],
    );
  }

  /// `Asset profile`
  String get assetProfile {
    return Intl.message(
      'Asset profile',
      name: 'assetProfile',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{Alarm} other{Alarms}}`
  String alarms(int count) {
    return Intl.plural(
      count,
      one: 'Alarm',
      other: 'Alarms',
      name: 'alarms',
      desc: '',
      args: [count],
    );
  }

  /// `Rule chain`
  String get ruleChain {
    return Intl.message('Rule chain', name: 'ruleChain', desc: '', args: []);
  }

  /// `Rule node`
  String get ruleNode {
    return Intl.message('Rule node', name: 'ruleNode', desc: '', args: []);
  }

  /// `Edge`
  String get edge {
    return Intl.message('Edge', name: 'edge', desc: '', args: []);
  }

  /// `Entity view`
  String get entityView {
    return Intl.message('Entity view', name: 'entityView', desc: '', args: []);
  }

  /// `Widgets bundle`
  String get widgetsBundle {
    return Intl.message(
      'Widgets bundle',
      name: 'widgetsBundle',
      desc: '',
      args: [],
    );
  }

  /// `Widget type`
  String get widgetType {
    return Intl.message('Widget type', name: 'widgetType', desc: '', args: []);
  }

  /// `API Usage State`
  String get apiUsageState {
    return Intl.message(
      'API Usage State',
      name: 'apiUsageState',
      desc: '',
      args: [],
    );
  }

  /// `Resource`
  String get tbResource {
    return Intl.message('Resource', name: 'tbResource', desc: '', args: []);
  }

  /// `OTA package`
  String get otaPackage {
    return Intl.message('OTA package', name: 'otaPackage', desc: '', args: []);
  }

  /// `RPC`
  String get rpc {
    return Intl.message('RPC', name: 'rpc', desc: '', args: []);
  }

  /// `Queue`
  String get queue {
    return Intl.message('Queue', name: 'queue', desc: '', args: []);
  }

  /// `Notification target`
  String get notificationTarget {
    return Intl.message(
      'Notification target',
      name: 'notificationTarget',
      desc: '',
      args: [],
    );
  }

  /// `Notification template`
  String get notificationTemplate {
    return Intl.message(
      'Notification template',
      name: 'notificationTemplate',
      desc: '',
      args: [],
    );
  }

  /// `Notification request`
  String get notificationRequest {
    return Intl.message(
      'Notification request',
      name: 'notificationRequest',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{Notification} other{Notifications}}`
  String notifications(int count) {
    return Intl.plural(
      count,
      one: 'Notification',
      other: 'Notifications',
      name: 'notifications',
      desc: '',
      args: [count],
    );
  }

  /// `Notification rule`
  String get notificationRule {
    return Intl.message(
      'Notification rule',
      name: 'notificationRule',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get actionStatusSuccess {
    return Intl.message(
      'Success',
      name: 'actionStatusSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Failure`
  String get actionStatusFailure {
    return Intl.message(
      'Failure',
      name: 'actionStatusFailure',
      desc: '',
      args: [],
    );
  }

  /// `Added`
  String get actionTypeAdded {
    return Intl.message('Added', name: 'actionTypeAdded', desc: '', args: []);
  }

  /// `Deleted`
  String get actionTypeDeleted {
    return Intl.message(
      'Deleted',
      name: 'actionTypeDeleted',
      desc: '',
      args: [],
    );
  }

  /// `Updated`
  String get actionTypeUpdated {
    return Intl.message(
      'Updated',
      name: 'actionTypeUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Attributes Updated`
  String get actionTypeAttributesUpdated {
    return Intl.message(
      'Attributes Updated',
      name: 'actionTypeAttributesUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Attributes Deleted`
  String get actionTypeAttributesDeleted {
    return Intl.message(
      'Attributes Deleted',
      name: 'actionTypeAttributesDeleted',
      desc: '',
      args: [],
    );
  }

  /// `RPC Call`
  String get actionTypeRpcCall {
    return Intl.message(
      'RPC Call',
      name: 'actionTypeRpcCall',
      desc: '',
      args: [],
    );
  }

  /// `Credentials Updated`
  String get actionTypeCredentialsUpdated {
    return Intl.message(
      'Credentials Updated',
      name: 'actionTypeCredentialsUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Assigned to Customer`
  String get actionTypeAssignedToCustomer {
    return Intl.message(
      'Assigned to Customer',
      name: 'actionTypeAssignedToCustomer',
      desc: '',
      args: [],
    );
  }

  /// `Unassigned from Customer`
  String get actionTypeUnassignedFromCustomer {
    return Intl.message(
      'Unassigned from Customer',
      name: 'actionTypeUnassignedFromCustomer',
      desc: '',
      args: [],
    );
  }

  /// `Activated`
  String get actionTypeActivated {
    return Intl.message(
      'Activated',
      name: 'actionTypeActivated',
      desc: '',
      args: [],
    );
  }

  /// `Suspended`
  String get actionTypeSuspended {
    return Intl.message(
      'Suspended',
      name: 'actionTypeSuspended',
      desc: '',
      args: [],
    );
  }

  /// `Credentials read`
  String get actionTypeCredentialsRead {
    return Intl.message(
      'Credentials read',
      name: 'actionTypeCredentialsRead',
      desc: '',
      args: [],
    );
  }

  /// `Attributes read`
  String get actionTypeAttributesRead {
    return Intl.message(
      'Attributes read',
      name: 'actionTypeAttributesRead',
      desc: '',
      args: [],
    );
  }

  /// `Relation updated`
  String get actionTypeRelationAddOrUpdate {
    return Intl.message(
      'Relation updated',
      name: 'actionTypeRelationAddOrUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Relation deleted`
  String get actionTypeRelationDeleted {
    return Intl.message(
      'Relation deleted',
      name: 'actionTypeRelationDeleted',
      desc: '',
      args: [],
    );
  }

  /// `All relation deleted`
  String get actionTypeRelationsDeleted {
    return Intl.message(
      'All relation deleted',
      name: 'actionTypeRelationsDeleted',
      desc: '',
      args: [],
    );
  }

  /// `Acknowledged`
  String get actionTypeAlarmAck {
    return Intl.message(
      'Acknowledged',
      name: 'actionTypeAlarmAck',
      desc: '',
      args: [],
    );
  }

  /// `Cleared`
  String get actionTypeAlarmClear {
    return Intl.message(
      'Cleared',
      name: 'actionTypeAlarmClear',
      desc: '',
      args: [],
    );
  }

  /// `Alarm Deleted`
  String get actionTypeAlarmDelete {
    return Intl.message(
      'Alarm Deleted',
      name: 'actionTypeAlarmDelete',
      desc: '',
      args: [],
    );
  }

  /// `Alarm Assigned`
  String get actionTypeAlarmAssigned {
    return Intl.message(
      'Alarm Assigned',
      name: 'actionTypeAlarmAssigned',
      desc: '',
      args: [],
    );
  }

  /// `Alarm Unassigned`
  String get actionTypeAlarmUnassigned {
    return Intl.message(
      'Alarm Unassigned',
      name: 'actionTypeAlarmUnassigned',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get actionTypeLogin {
    return Intl.message('Login', name: 'actionTypeLogin', desc: '', args: []);
  }

  /// `Logout`
  String get actionTypeLogout {
    return Intl.message('Logout', name: 'actionTypeLogout', desc: '', args: []);
  }

  /// `Lockout`
  String get actionTypeLockout {
    return Intl.message(
      'Lockout',
      name: 'actionTypeLockout',
      desc: '',
      args: [],
    );
  }

  /// `Assigned from Tenant`
  String get actionTypeAssignedFromTenant {
    return Intl.message(
      'Assigned from Tenant',
      name: 'actionTypeAssignedFromTenant',
      desc: '',
      args: [],
    );
  }

  /// `Assigned to Tenant`
  String get actionTypeAssignedToTenant {
    return Intl.message(
      'Assigned to Tenant',
      name: 'actionTypeAssignedToTenant',
      desc: '',
      args: [],
    );
  }

  /// `Device provisioned`
  String get actionTypeProvisionSuccess {
    return Intl.message(
      'Device provisioned',
      name: 'actionTypeProvisionSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Device provisioning was failed`
  String get actionTypeProvisionFailure {
    return Intl.message(
      'Device provisioning was failed',
      name: 'actionTypeProvisionFailure',
      desc: '',
      args: [],
    );
  }

  /// `Telemetry updated`
  String get actionTypeTimeseriesUpdated {
    return Intl.message(
      'Telemetry updated',
      name: 'actionTypeTimeseriesUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Telemetry deleted`
  String get actionTypeTimeseriesDeleted {
    return Intl.message(
      'Telemetry deleted',
      name: 'actionTypeTimeseriesDeleted',
      desc: '',
      args: [],
    );
  }

  /// `Assigned to Edge`
  String get actionTypeAssignedToEdge {
    return Intl.message(
      'Assigned to Edge',
      name: 'actionTypeAssignedToEdge',
      desc: '',
      args: [],
    );
  }

  /// `Unassigned from Edge`
  String get actionTypeUnassignedFromEdge {
    return Intl.message(
      'Unassigned from Edge',
      name: 'actionTypeUnassignedFromEdge',
      desc: '',
      args: [],
    );
  }

  /// `Added Comment`
  String get actionTypeAddedComment {
    return Intl.message(
      'Added Comment',
      name: 'actionTypeAddedComment',
      desc: '',
      args: [],
    );
  }

  /// `Updated Comment`
  String get actionTypeUpdatedComment {
    return Intl.message(
      'Updated Comment',
      name: 'actionTypeUpdatedComment',
      desc: '',
      args: [],
    );
  }

  /// `Deleted Comment`
  String get actionTypeDeletedComment {
    return Intl.message(
      'Deleted Comment',
      name: 'actionTypeDeletedComment',
      desc: '',
      args: [],
    );
  }

  /// `SMS Sent`
  String get actionTypeSmsSent {
    return Intl.message(
      'SMS Sent',
      name: 'actionTypeSmsSent',
      desc: '',
      args: [],
    );
  }

  /// `is required.`
  String get isRequiredText {
    return Intl.message(
      'is required.',
      name: 'isRequiredText',
      desc: '',
      args: [],
    );
  }

  /// `No 2FA providers found`
  String get no2faProvidersFound {
    return Intl.message(
      'No 2FA providers found',
      name: 'no2faProvidersFound',
      desc: '',
      args: [],
    );
  }

  /// `Please contact your system administrator`
  String get pleaseContactYourSystemAdministrator {
    return Intl.message(
      'Please contact your system administrator',
      name: 'pleaseContactYourSystemAdministrator',
      desc: '',
      args: [],
    );
  }

  /// `Error occurred: {e}`
  String errorOccured(Object e) {
    return Intl.message(
      'Error occurred: $e',
      name: 'errorOccured',
      desc: '',
      args: [e],
    );
  }

  /// `Unsaved changes`
  String get unsavedChanges {
    return Intl.message(
      'Unsaved changes',
      name: 'unsavedChanges',
      desc: '',
      args: [],
    );
  }

  /// `You have unsaved changes. Are you sure you want to leave this page?`
  String get youHaveUnsavedChangesAreYouSureYouWantTo {
    return Intl.message(
      'You have unsaved changes. Are you sure you want to leave this page?',
      name: 'youHaveUnsavedChangesAreYouSureYouWantTo',
      desc: '',
      args: [],
    );
  }

  /// `Delete account`
  String get deleteAccount {
    return Intl.message(
      'Delete account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure? You are going to delete your {authority} account.`
  String accountDeletionDialogBody(Object authority) {
    return Intl.message(
      'Are you sure? You are going to delete your $authority account.',
      name: 'accountDeletionDialogBody',
      desc: '',
      args: [authority],
    );
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Metric`
  String get metricUnitSystem {
    return Intl.message('Metric', name: 'metricUnitSystem', desc: '', args: []);
  }

  /// `Imperial`
  String get imperialUnitSystem {
    return Intl.message(
      'Imperial',
      name: 'imperialUnitSystem',
      desc: '',
      args: [],
    );
  }

  /// `Hybrid`
  String get hybridUnitSystem {
    return Intl.message('Hybrid', name: 'hybridUnitSystem', desc: '', args: []);
  }

  /// `Auto`
  String get autoUnitSystem {
    return Intl.message('Auto', name: 'autoUnitSystem', desc: '', args: []);
  }

  /// `Unit system`
  String get unitSystem {
    return Intl.message('Unit system', name: 'unitSystem', desc: '', args: []);
  }

  /// `Select country`
  String get selectCountry {
    return Intl.message(
      'Select country',
      name: 'selectCountry',
      desc: '',
      args: [],
    );
  }

  /// `Hide home dashboard toolbar`
  String get hideHomeDashboardToolbar {
    return Intl.message(
      'Hide home dashboard toolbar',
      name: 'hideHomeDashboardToolbar',
      desc: '',
      args: [],
    );
  }

  /// `Phone number in E.164 format, ex. +919876543210`
  String get phoneNumberHelperText {
    return Intl.message(
      'Phone number in E.164 format, ex. +919876543210',
      name: 'phoneNumberHelperText',
      desc: '',
      args: [],
    );
  }

  /// `Home dashboard`
  String get homeDashboard {
    return Intl.message(
      'Home dashboard',
      name: 'homeDashboard',
      desc: '',
      args: [],
    );
  }

  /// `Security`
  String get security {
    return Intl.message('Security', name: 'security', desc: '', args: []);
  }

  /// `Two-factor authentication`
  String get twofactorAuthentication {
    return Intl.message(
      'Two-factor authentication',
      name: 'twofactorAuthentication',
      desc: '',
      args: [],
    );
  }

  /// `Verification required`
  String get verificationRequired {
    return Intl.message(
      'Verification required',
      name: 'verificationRequired',
      desc: '',
      args: [],
    );
  }

  /// `Two-factor authentication is required`
  String get twofactorAuthenticationIsRequired {
    return Intl.message(
      'Two-factor authentication is required',
      name: 'twofactorAuthenticationIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `Set up a verification method to continue with your login`
  String get setUpAVerificationMethodToContinueWithYourLogin {
    return Intl.message(
      'Set up a verification method to continue with your login',
      name: 'setUpAVerificationMethodToContinueWithYourLogin',
      desc: '',
      args: [],
    );
  }

  /// `Set up a verification method`
  String get setUpAVerificationMethod {
    return Intl.message(
      'Set up a verification method',
      name: 'setUpAVerificationMethod',
      desc: '',
      args: [],
    );
  }

  /// `The next time you log in, you will need to provide a two-factor authentication code`
  String get totpSetupSuccessDescription {
    return Intl.message(
      'The next time you log in, you will need to provide a two-factor authentication code',
      name: 'totpSetupSuccessDescription',
      desc: '',
      args: [],
    );
  }

  /// `The next time you log in, you will be prompted to enter the security code that will be sent to the phone number`
  String get smsSetupSuccessDescription {
    return Intl.message(
      'The next time you log in, you will be prompted to enter the security code that will be sent to the phone number',
      name: 'smsSetupSuccessDescription',
      desc: '',
      args: [],
    );
  }

  /// `The next time you log in, you will be prompted to enter the security code that will be sent to your email address`
  String get emailSetupSuccessDescription {
    return Intl.message(
      'The next time you log in, you will be prompted to enter the security code that will be sent to your email address',
      name: 'emailSetupSuccessDescription',
      desc: '',
      args: [],
    );
  }

  /// `The next time you log in, you will be able to use backup codes to pass two-factor authentication`
  String get backupCodeSetupSuccessDescription {
    return Intl.message(
      'The next time you log in, you will be able to use backup codes to pass two-factor authentication',
      name: 'backupCodeSetupSuccessDescription',
      desc: '',
      args: [],
    );
  }

  /// `Login to app`
  String get loginToApp {
    return Intl.message('Login to app', name: 'loginToApp', desc: '', args: []);
  }

  /// `Go back`
  String get goBack {
    return Intl.message('Go back', name: 'goBack', desc: '', args: []);
  }

  /// `Done`
  String get done {
    return Intl.message('Done', name: 'done', desc: '', args: []);
  }

  /// `This will make your account less secure`
  String get thisWillMakeYourAccountLessSecure {
    return Intl.message(
      'This will make your account less secure',
      name: 'thisWillMakeYourAccountLessSecure',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to deactivate {providerName}?`
  String areYouSureYouWantToDeactivate(Object providerName) {
    return Intl.message(
      'Are you sure you want to deactivate $providerName?',
      name: 'areYouSureYouWantToDeactivate',
      desc: '',
      args: [providerName],
    );
  }

  /// `Yes, deactivate`
  String get yesDeactivate {
    return Intl.message(
      'Yes, deactivate',
      name: 'yesDeactivate',
      desc: '',
      args: [],
    );
  }

  /// `Enter an email to use as your authenticator.`
  String get enterAnEmailToUseAsYourAuthenticator {
    return Intl.message(
      'Enter an email to use as your authenticator.',
      name: 'enterAnEmailToUseAsYourAuthenticator',
      desc: '',
      args: [],
    );
  }

  /// `Enter a phone number to use as your authenticator`
  String get enterAPhoneNumberToUseAsYourAuthenticator {
    return Intl.message(
      'Enter a phone number to use as your authenticator',
      name: 'enterAPhoneNumberToUseAsYourAuthenticator',
      desc: '',
      args: [],
    );
  }

  /// `Send code`
  String get sendCode {
    return Intl.message('Send code', name: 'sendCode', desc: '', args: []);
  }

  /// `Error sending code: {error}`
  String errorSendingCode(String error) {
    return Intl.message(
      'Error sending code: $error',
      name: 'errorSendingCode',
      desc: '',
      args: [error],
    );
  }

  /// `Copy`
  String get copy {
    return Intl.message('Copy', name: 'copy', desc: '', args: []);
  }

  /// `Copied to clipboard`
  String get copiedToClipboard {
    return Intl.message(
      'Copied to clipboard',
      name: 'copiedToClipboard',
      desc: '',
      args: [],
    );
  }

  /// `Enter 6-digits key from your app here:`
  String get enter6digitsKeyFromYourAppHere {
    return Intl.message(
      'Enter 6-digits key from your app here:',
      name: 'enter6digitsKeyFromYourAppHere',
      desc: '',
      args: [],
    );
  }

  /// `{count}-{count, plural, =1{digit} other{digits}} code`
  String digitsCode(int count) {
    return Intl.message(
      '$count-${Intl.plural(count, one: 'digit', other: 'digits')} code',
      name: 'digitsCode',
      desc: '',
      args: [count],
    );
  }

  /// `Copy 32-digits key to your authentication app or scan QR-code below`
  String get copy32digitsKeyToYourAuthenticationAppOrScanQrcode {
    return Intl.message(
      'Copy 32-digits key to your authentication app or scan QR-code below',
      name: 'copy32digitsKeyToYourAuthenticationAppOrScanQrcode',
      desc: '',
      args: [],
    );
  }

  /// `Apply changes`
  String get applyChanges {
    return Intl.message(
      'Apply changes',
      name: 'applyChanges',
      desc: '',
      args: [],
    );
  }

  /// `Discard changes`
  String get discardChanges {
    return Intl.message(
      'Discard changes',
      name: 'discardChanges',
      desc: '',
      args: [],
    );
  }

  /// `Yes, discard`
  String get yesDiscard {
    return Intl.message('Yes, discard', name: 'yesDiscard', desc: '', args: []);
  }

  /// `This action cannot be undone`
  String get thisActionCannotBeUndone {
    return Intl.message(
      'This action cannot be undone',
      name: 'thisActionCannotBeUndone',
      desc: '',
      args: [],
    );
  }

  /// `Two-factor authentication protects your account from unauthorized access. All you have to do is enter a security code when you log in.`
  String
  get twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou {
    return Intl.message(
      'Two-factor authentication protects your account from unauthorized access. All you have to do is enter a security code when you log in.',
      name:
          'twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou',
      desc: '',
      args: [],
    );
  }

  /// `Can't delete user account`
  String get cantDeleteUserAccount {
    return Intl.message(
      'Can\'t delete user account',
      name: 'cantDeleteUserAccount',
      desc: '',
      args: [],
    );
  }

  /// `Calculated field`
  String get calculatedField {
    return Intl.message(
      'Calculated field',
      name: 'calculatedField',
      desc: '',
      args: [],
    );
  }

  /// `Api key`
  String get apiKey {
    return Intl.message('Api key', name: 'apiKey', desc: '', args: []);
  }

  /// `Ai model`
  String get aiModel {
    return Intl.message('Ai model', name: 'aiModel', desc: '', args: []);
  }

  /// `Admin settings`
  String get adminSettings {
    return Intl.message(
      'Admin settings',
      name: 'adminSettings',
      desc: '',
      args: [],
    );
  }

  /// `Job`
  String get job {
    return Intl.message('Job', name: 'job', desc: '', args: []);
  }

  /// `Mobile app bundle`
  String get mobileAppBundle {
    return Intl.message(
      'Mobile app bundle',
      name: 'mobileAppBundle',
      desc: '',
      args: [],
    );
  }

  /// `Mobile app`
  String get mobileApp {
    return Intl.message('Mobile app', name: 'mobileApp', desc: '', args: []);
  }

  /// `Domain`
  String get domain {
    return Intl.message('Domain', name: 'domain', desc: '', args: []);
  }

  /// `Oauth2 client`
  String get oauth2Client {
    return Intl.message(
      'Oauth2 client',
      name: 'oauth2Client',
      desc: '',
      args: [],
    );
  }

  /// `Queue stats`
  String get queueStats {
    return Intl.message('Queue stats', name: 'queueStats', desc: '', args: []);
  }

  /// `Phone is required`
  String get phoneIsRequired {
    return Intl.message(
      'Phone is required',
      name: 'phoneIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `Phone is invalid`
  String get phoneIsInvalid {
    return Intl.message(
      'Phone is invalid',
      name: 'phoneIsInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Add verification method`
  String get addVerificationMethod {
    return Intl.message(
      'Add verification method',
      name: 'addVerificationMethod',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to exit?`
  String get areYouSureYouWantToExit {
    return Intl.message(
      'Are you sure you want to exit?',
      name: 'areYouSureYouWantToExit',
      desc: '',
      args: [],
    );
  }

  /// `Confirm to close the app`
  String get confirmToCloseTheApp {
    return Intl.message(
      'Confirm to close the app',
      name: 'confirmToCloseTheApp',
      desc: '',
      args: [],
    );
  }

  /// `Saved to platform 'Image gallery'`
  String get imageSavedToGallery {
    return Intl.message(
      'Saved to platform \'Image gallery\'',
      name: 'imageSavedToGallery',
      desc: '',
      args: [],
    );
  }

  /// `Failed to save image`
  String get failedToSaveImage {
    return Intl.message(
      'Failed to save image',
      name: 'failedToSaveImage',
      desc: '',
      args: [],
    );
  }

  /// `{count} selected`
  String nSelected(int count) {
    return Intl.message(
      '$count selected',
      name: 'nSelected',
      desc: '',
      args: [count],
    );
  }

  /// `Select all loaded`
  String get selectAll {
    return Intl.message(
      'Select all loaded',
      name: 'selectAll',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 operation failed} other{{count} operations failed}}`
  String failedToPerformOperation(int count) {
    return Intl.plural(
      count,
      one: '1 operation failed',
      other: '$count operations failed',
      name: 'failedToPerformOperation',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{Delete 1 notification?} other{Delete {count} notifications?}}`
  String deleteSelectedNotifications(int count) {
    return Intl.plural(
      count,
      one: 'Delete 1 notification?',
      other: 'Delete $count notifications?',
      name: 'deleteSelectedNotifications',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{Mark 1 notification as read?} other{Mark {count} notifications as read?}}`
  String markSelectedNotificationsAsRead(int count) {
    return Intl.plural(
      count,
      one: 'Mark 1 notification as read?',
      other: 'Mark $count notifications as read?',
      name: 'markSelectedNotificationsAsRead',
      desc: '',
      args: [count],
    );
  }

  /// `Open-source licences`
  String get openSourceLicenses {
    return Intl.message(
      'Open-source licences',
      name: 'openSourceLicenses',
      desc: '',
      args: [],
    );
  }

  /// `Version {version}`
  String appVersion(Object version) {
    return Intl.message(
      'Version $version',
      name: 'appVersion',
      desc: '',
      args: [version],
    );
  }

  /// `Assigned to me`
  String get assignedToMe {
    return Intl.message(
      'Assigned to me',
      name: 'assignedToMe',
      desc: '',
      args: [],
    );
  }

  /// `Asset details`
  String get assetDetails {
    return Intl.message(
      'Asset details',
      name: 'assetDetails',
      desc: '',
      args: [],
    );
  }

  /// `Customer details`
  String get customerDetails {
    return Intl.message(
      'Customer details',
      name: 'customerDetails',
      desc: '',
      args: [],
    );
  }

  /// `Tenant details`
  String get tenantDetails {
    return Intl.message(
      'Tenant details',
      name: 'tenantDetails',
      desc: '',
      args: [],
    );
  }

  /// `Select method`
  String get selectMethod {
    return Intl.message(
      'Select method',
      name: 'selectMethod',
      desc: '',
      args: [],
    );
  }

  /// `Set up verification method`
  String get setUpVerificationMethod {
    return Intl.message(
      'Set up verification method',
      name: 'setUpVerificationMethod',
      desc: '',
      args: [],
    );
  }

  /// `Get backup code`
  String get getBackupCode {
    return Intl.message(
      'Get backup code',
      name: 'getBackupCode',
      desc: '',
      args: [],
    );
  }

  /// `Enable {name}`
  String enableProvider(Object name) {
    return Intl.message(
      'Enable $name',
      name: 'enableProvider',
      desc: '',
      args: [name],
    );
  }

  /// `Download (txt)`
  String get downloadTxt {
    return Intl.message(
      'Download (txt)',
      name: 'downloadTxt',
      desc: '',
      args: [],
    );
  }

  /// `Print out the codes so you have them handy when you need to use them to log in to your account. You can use each backup code once.`
  String get backupCodesPrint {
    return Intl.message(
      'Print out the codes so you have them handy when you need to use them to log in to your account. You can use each backup code once.',
      name: 'backupCodesPrint',
      desc: '',
      args: [],
    );
  }

  /// `Once you leave this page, these codes cannot be shown again. Store them safely using the options above.`
  String get backupCodesOnce {
    return Intl.message(
      'Once you leave this page, these codes cannot be shown again. Store them safely using the options above.',
      name: 'backupCodesOnce',
      desc: '',
      args: [],
    );
  }

  /// `Unexpected error`
  String get unexpectedError {
    return Intl.message(
      'Unexpected error',
      name: 'unexpectedError',
      desc: '',
      args: [],
    );
  }

  /// `Created`
  String get created {
    return Intl.message('Created', name: 'created', desc: '', args: []);
  }

  /// `{count, plural, =1{1 thing needs a look} other{{count} things need a look}}`
  String homeAttention(int count) {
    return Intl.plural(
      count,
      one: '1 thing needs a look',
      other: '$count things need a look',
      name: 'homeAttention',
      desc: '',
      args: [count],
    );
  }

  /// `Everything is running`
  String get homeClear {
    return Intl.message(
      'Everything is running',
      name: 'homeClear',
      desc: '',
      args: [],
    );
  }

  /// `Ready for your first device`
  String get homeNew {
    return Intl.message(
      'Ready for your first device',
      name: 'homeNew',
      desc: '',
      args: [],
    );
  }

  /// `{reporting} of {total} devices are sending data`
  String homeReporting(int reporting, int total) {
    return Intl.message(
      '$reporting of $total devices are sending data',
      name: 'homeReporting',
      desc: '',
      args: [reporting, total],
    );
  }

  /// `Look at these first`
  String get homeQueue {
    return Intl.message(
      'Look at these first',
      name: 'homeQueue',
      desc: '',
      args: [],
    );
  }

  /// `Nothing is waiting for you.`
  String get homeQueueEmpty {
    return Intl.message(
      'Nothing is waiting for you.',
      name: 'homeQueueEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Not sending data`
  String get homeNoData {
    return Intl.message(
      'Not sending data',
      name: 'homeNoData',
      desc: '',
      args: [],
    );
  }

  /// `All alarms`
  String get homeAllAlarms {
    return Intl.message(
      'All alarms',
      name: 'homeAllAlarms',
      desc: '',
      args: [],
    );
  }

  /// `Your screens`
  String get homeScreens {
    return Intl.message(
      'Your screens',
      name: 'homeScreens',
      desc: '',
      args: [],
    );
  }

  /// `All dashboards`
  String get homeAllScreens {
    return Intl.message(
      'All dashboards',
      name: 'homeAllScreens',
      desc: '',
      args: [],
    );
  }

  /// `Device name`
  String get deviceName {
    return Intl.message('Device name', name: 'deviceName', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en', countryCode: 'US'),
      Locale.fromSubtags(languageCode: 'ta', countryCode: 'IN'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
