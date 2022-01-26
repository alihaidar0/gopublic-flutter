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
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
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
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Hello`
  String get hello {
    return Intl.message(
      'Hello',
      name: 'hello',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Full name`
  String get fullName {
    return Intl.message(
      'Full name',
      name: 'fullName',
      desc: '',
      args: [],
    );
  }

  /// `John Doe`
  String get johnDoe {
    return Intl.message(
      'John Doe',
      name: 'johnDoe',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message(
      'Password',
      name: 'password',
      desc: '',
      args: [],
    );
  }

  /// `confirm password`
  String get confirmPassword {
    return Intl.message(
      'confirm password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `forgot password`
  String get forgotPassword {
    return Intl.message(
      'forgot password',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter the new password`
  String get enterTheNewPassword {
    return Intl.message(
      'Enter the new password',
      name: 'enterTheNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `+963 993 999 999`
  String get helperPhoneNumber {
    return Intl.message(
      '+963 993 999 999',
      name: 'helperPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your phone number`
  String get pleaseEnterYourPhoneNumber {
    return Intl.message(
      'Please enter your phone number',
      name: 'pleaseEnterYourPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get enterYourPhoneNumber {
    return Intl.message(
      'Enter your phone number',
      name: 'enterYourPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the following information`
  String get pleaseEnterTheFollowingInformation {
    return Intl.message(
      'Please enter the following information',
      name: 'pleaseEnterTheFollowingInformation',
      desc: '',
      args: [],
    );
  }

  /// `Please ensure that you entered the full name`
  String get errorInNameInput {
    return Intl.message(
      'Please ensure that you entered the full name',
      name: 'errorInNameInput',
      desc: '',
      args: [],
    );
  }

  /// `Please ensure the email entered is valid`
  String get errorInEmailInput {
    return Intl.message(
      'Please ensure the email entered is valid',
      name: 'errorInEmailInput',
      desc: '',
      args: [],
    );
  }

  /// `Please ensure the phone number entered is valid`
  String get errorInPhoneNumberInput {
    return Intl.message(
      'Please ensure the phone number entered is valid',
      name: 'errorInPhoneNumberInput',
      desc: '',
      args: [],
    );
  }

  /// `Password should be at least 8 characters with at least one letter and number`
  String get errorInPasswordInput {
    return Intl.message(
      'Password should be at least 8 characters with at least one letter and number',
      name: 'errorInPasswordInput',
      desc: '',
      args: [],
    );
  }

  /// `Passwords must match`
  String get errorInConfirmPasswordInput {
    return Intl.message(
      'Passwords must match',
      name: 'errorInConfirmPasswordInput',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message(
      'Submit',
      name: 'submit',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register {
    return Intl.message(
      'Register',
      name: 'register',
      desc: '',
      args: [],
    );
  }

  /// `Register a new account`
  String get registerANewAccount {
    return Intl.message(
      'Register a new account',
      name: 'registerANewAccount',
      desc: '',
      args: [],
    );
  }

  /// `Do you've an account`
  String get doYouHaveAnAccount {
    return Intl.message(
      'Do you\'ve an account',
      name: 'doYouHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Don't you've an account`
  String get doNotYouHaveAnAccount {
    return Intl.message(
      'Don\'t you\'ve an account',
      name: 'doNotYouHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get logout {
    return Intl.message(
      'Log out',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `confirm identity`
  String get confirmIdentity {
    return Intl.message(
      'confirm identity',
      name: 'confirmIdentity',
      desc: '',
      args: [],
    );
  }

  /// `The code was sent to phone number`
  String get theCodeWasSentToPhoneNumber {
    return Intl.message(
      'The code was sent to phone number',
      name: 'theCodeWasSentToPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `verification code`
  String get verificationCode {
    return Intl.message(
      'verification code',
      name: 'verificationCode',
      desc: '',
      args: [],
    );
  }

  /// `enter the verification code`
  String get enterTheVerificationCode {
    return Intl.message(
      'enter the verification code',
      name: 'enterTheVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Confirm verification code`
  String get confirmVerificationCode {
    return Intl.message(
      'Confirm verification code',
      name: 'confirmVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Didn't get a message?`
  String get didNotGetAMessage {
    return Intl.message(
      'Didn\'t get a message?',
      name: 'didNotGetAMessage',
      desc: '',
      args: [],
    );
  }

  /// `ٌResend`
  String get resend {
    return Intl.message(
      'ٌResend',
      name: 'resend',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message(
      'Next',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `Tap again to leave`
  String get tapAgainToLeave {
    return Intl.message(
      'Tap again to leave',
      name: 'tapAgainToLeave',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `Main`
  String get main {
    return Intl.message(
      'Main',
      name: 'main',
      desc: '',
      args: [],
    );
  }

  /// `My cart`
  String get cart {
    return Intl.message(
      'My cart',
      name: 'cart',
      desc: '',
      args: [],
    );
  }

  /// `My profile`
  String get myProfile {
    return Intl.message(
      'My profile',
      name: 'myProfile',
      desc: '',
      args: [],
    );
  }

  /// `Orders`
  String get orders {
    return Intl.message(
      'Orders',
      name: 'orders',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about {
    return Intl.message(
      'About',
      name: 'about',
      desc: '',
      args: [],
    );
  }

  /// `About the app`
  String get aboutTheApp {
    return Intl.message(
      'About the app',
      name: 'aboutTheApp',
      desc: '',
      args: [],
    );
  }

  /// `About the company`
  String get aboutTheCompany {
    return Intl.message(
      'About the company',
      name: 'aboutTheCompany',
      desc: '',
      args: [],
    );
  }

  /// `Setting`
  String get settings {
    return Intl.message(
      'Setting',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `Advertising plan`
  String get advertisingPlan {
    return Intl.message(
      'Advertising plan',
      name: 'advertisingPlan',
      desc: '',
      args: [],
    );
  }

  /// `terms and conditions`
  String get termsAndConditions {
    return Intl.message(
      'terms and conditions',
      name: 'termsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `or`
  String get or {
    return Intl.message(
      'or',
      name: 'or',
      desc: '',
      args: [],
    );
  }

  /// `Contact us`
  String get contactUs {
    return Intl.message(
      'Contact us',
      name: 'contactUs',
      desc: '',
      args: [],
    );
  }

  /// `Contact us via`
  String get contactUsVia {
    return Intl.message(
      'Contact us via',
      name: 'contactUsVia',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message(
      'Categories',
      name: 'categories',
      desc: '',
      args: [],
    );
  }

  /// `Offers`
  String get offers {
    return Intl.message(
      'Offers',
      name: 'offers',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get details {
    return Intl.message(
      'Details',
      name: 'details',
      desc: '',
      args: [],
    );
  }

  /// `Change password`
  String get changePassword {
    return Intl.message(
      'Change password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Usage policy`
  String get usagePolicy {
    return Intl.message(
      'Usage policy',
      name: 'usagePolicy',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message(
      'Save',
      name: 'save',
      desc: '',
      args: [],
    );
  }

  /// `Current orders`
  String get currentOrders {
    return Intl.message(
      'Current orders',
      name: 'currentOrders',
      desc: '',
      args: [],
    );
  }

  /// `Old orders`
  String get oldOrders {
    return Intl.message(
      'Old orders',
      name: 'oldOrders',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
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
