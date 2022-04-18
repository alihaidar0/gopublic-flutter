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

  /// `Ad places`
  String get adPlaces {
    return Intl.message(
      'Ad places',
      name: 'adPlaces',
      desc: '',
      args: [],
    );
  }

  /// `Advertising price`
  String get adPrice {
    return Intl.message(
      'Advertising price',
      name: 'adPrice',
      desc: '',
      args: [],
    );
  }

  /// `Ad recording`
  String get adRecording {
    return Intl.message(
      'Ad recording',
      name: 'adRecording',
      desc: '',
      args: [],
    );
  }

  /// `AD Tape`
  String get adTape {
    return Intl.message(
      'AD Tape',
      name: 'adTape',
      desc: '',
      args: [],
    );
  }

  /// `Ad type`
  String get adType {
    return Intl.message(
      'Ad type',
      name: 'adType',
      desc: '',
      args: [],
    );
  }

  /// `Add to cart`
  String get addToCart {
    return Intl.message(
      'Add to cart',
      name: 'addToCart',
      desc: '',
      args: [],
    );
  }

  /// `Additional details`
  String get additionalDetails {
    return Intl.message(
      'Additional details',
      name: 'additionalDetails',
      desc: '',
      args: [],
    );
  }

  /// `Ads`
  String get ads {
    return Intl.message(
      'Ads',
      name: 'ads',
      desc: '',
      args: [],
    );
  }

  /// `Ads details`
  String get adsDetails {
    return Intl.message(
      'Ads details',
      name: 'adsDetails',
      desc: '',
      args: [],
    );
  }

  /// `Advertising peak times`
  String get advertisingPeakTimes {
    return Intl.message(
      'Advertising peak times',
      name: 'advertisingPeakTimes',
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

  /// `Amount details`
  String get amountDetails {
    return Intl.message(
      'Amount details',
      name: 'amountDetails',
      desc: '',
      args: [],
    );
  }

  /// `Another request`
  String get anotherRequest {
    return Intl.message(
      'Another request',
      name: 'anotherRequest',
      desc: '',
      args: [],
    );
  }

  /// `Available ads`
  String get availableAds {
    return Intl.message(
      'Available ads',
      name: 'availableAds',
      desc: '',
      args: [],
    );
  }

  /// `Available grid`
  String get availableGrid {
    return Intl.message(
      'Available grid',
      name: 'availableGrid',
      desc: '',
      args: [],
    );
  }

  /// `Available radios`
  String get availableRadios {
    return Intl.message(
      'Available radios',
      name: 'availableRadios',
      desc: '',
      args: [],
    );
  }

  /// `Back to main`
  String get backToMain {
    return Intl.message(
      'Back to main',
      name: 'backToMain',
      desc: '',
      args: [],
    );
  }

  /// `Bill`
  String get bill {
    return Intl.message(
      'Bill',
      name: 'bill',
      desc: '',
      args: [],
    );
  }

  /// `Bill details`
  String get billDetails {
    return Intl.message(
      'Bill details',
      name: 'billDetails',
      desc: '',
      args: [],
    );
  }

  /// `By province`
  String get byProvince {
    return Intl.message(
      'By province',
      name: 'byProvince',
      desc: '',
      args: [],
    );
  }

  /// `by region`
  String get byRegion {
    return Intl.message(
      'by region',
      name: 'byRegion',
      desc: '',
      args: [],
    );
  }

  /// `By type`
  String get byType {
    return Intl.message(
      'By type',
      name: 'byType',
      desc: '',
      args: [],
    );
  }

  /// `Campaign`
  String get campaign {
    return Intl.message(
      'Campaign',
      name: 'campaign',
      desc: '',
      args: [],
    );
  }

  /// `Campaign Date`
  String get campaignDate {
    return Intl.message(
      'Campaign Date',
      name: 'campaignDate',
      desc: '',
      args: [],
    );
  }

  /// `Campaign duration`
  String get campaignDuration {
    return Intl.message(
      'Campaign duration',
      name: 'campaignDuration',
      desc: '',
      args: [],
    );
  }

  /// `Campaign End`
  String get campaignEnd {
    return Intl.message(
      'Campaign End',
      name: 'campaignEnd',
      desc: '',
      args: [],
    );
  }

  /// `Campaign locations`
  String get campaignLocations {
    return Intl.message(
      'Campaign locations',
      name: 'campaignLocations',
      desc: '',
      args: [],
    );
  }

  /// `Campaign Start`
  String get campaignStart {
    return Intl.message(
      'Campaign Start',
      name: 'campaignStart',
      desc: '',
      args: [],
    );
  }

  /// `Campaign start date`
  String get campaignStartDate {
    return Intl.message(
      'Campaign start date',
      name: 'campaignStartDate',
      desc: '',
      args: [],
    );
  }

  /// `Campaign type`
  String get campaignType {
    return Intl.message(
      'Campaign type',
      name: 'campaignType',
      desc: '',
      args: [],
    );
  }

  /// `Car/Hour`
  String get carHour {
    return Intl.message(
      'Car/Hour',
      name: 'carHour',
      desc: '',
      args: [],
    );
  }

  /// `Cart`
  String get cart {
    return Intl.message(
      'Cart',
      name: 'cart',
      desc: '',
      args: [],
    );
  }

  /// `Cart review`
  String get cartReview {
    return Intl.message(
      'Cart review',
      name: 'cartReview',
      desc: '',
      args: [],
    );
  }

  /// `Cash`
  String get cash {
    return Intl.message(
      'Cash',
      name: 'cash',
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

  /// `Change password`
  String get changePassword {
    return Intl.message(
      'Change password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Choose a payment method`
  String get chooseAPaymentMethod {
    return Intl.message(
      'Choose a payment method',
      name: 'chooseAPaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Choose campaign show times`
  String get chooseCampaignShowTimes {
    return Intl.message(
      'Choose campaign show times',
      name: 'chooseCampaignShowTimes',
      desc: '',
      args: [],
    );
  }

  /// `Choose the type of advertisement`
  String get chooseTheTypeOfAdvertisement {
    return Intl.message(
      'Choose the type of advertisement',
      name: 'chooseTheTypeOfAdvertisement',
      desc: '',
      args: [],
    );
  }

  /// `Choose the type of radio advertisement`
  String get chooseTheTypeOfRadioAds {
    return Intl.message(
      'Choose the type of radio advertisement',
      name: 'chooseTheTypeOfRadioAds',
      desc: '',
      args: [],
    );
  }

  /// `Choose the type of tv advertisement`
  String get chooseTheTypeOfTvAds {
    return Intl.message(
      'Choose the type of tv advertisement',
      name: 'chooseTheTypeOfTvAds',
      desc: '',
      args: [],
    );
  }

  /// `Complete`
  String get complete {
    return Intl.message(
      'Complete',
      name: 'complete',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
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

  /// `confirm password`
  String get confirmPassword {
    return Intl.message(
      'confirm password',
      name: 'confirmPassword',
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

  /// `Confirmation`
  String get confirmation {
    return Intl.message(
      'Confirmation',
      name: 'confirmation',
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

  /// `Current orders`
  String get currentOrders {
    return Intl.message(
      'Current orders',
      name: 'currentOrders',
      desc: '',
      args: [],
    );
  }

  /// `Date of publication`
  String get dateOfPublication {
    return Intl.message(
      'Date of publication',
      name: 'dateOfPublication',
      desc: '',
      args: [],
    );
  }

  /// `Describe`
  String get describe {
    return Intl.message(
      'Describe',
      name: 'describe',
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

  /// `Didn't get a message?`
  String get didNotGetAMessage {
    return Intl.message(
      'Didn\'t get a message?',
      name: 'didNotGetAMessage',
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

  /// `Do you've an account`
  String get doYouHaveAnAccount {
    return Intl.message(
      'Do you\'ve an account',
      name: 'doYouHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `E-Marketing`
  String get e_marketing {
    return Intl.message(
      'E-Marketing',
      name: 'e_marketing',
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

  /// `End date`
  String get endDate {
    return Intl.message(
      'End date',
      name: 'endDate',
      desc: '',
      args: [],
    );
  }

  /// `Enter the area name`
  String get enterTheAreaName {
    return Intl.message(
      'Enter the area name',
      name: 'enterTheAreaName',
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

  /// `enter the verification code`
  String get enterTheVerificationCode {
    return Intl.message(
      'enter the verification code',
      name: 'enterTheVerificationCode',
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

  /// `Passwords must match`
  String get errorInConfirmPasswordInput {
    return Intl.message(
      'Passwords must match',
      name: 'errorInConfirmPasswordInput',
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

  /// `Please ensure that you entered the full name`
  String get errorInNameInput {
    return Intl.message(
      'Please ensure that you entered the full name',
      name: 'errorInNameInput',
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

  /// `Please ensure the phone number entered is valid`
  String get errorInPhoneNumberInput {
    return Intl.message(
      'Please ensure the phone number entered is valid',
      name: 'errorInPhoneNumberInput',
      desc: '',
      args: [],
    );
  }

  /// `Facebook`
  String get facebook {
    return Intl.message(
      'Facebook',
      name: 'facebook',
      desc: '',
      args: [],
    );
  }

  /// `Facebook ad`
  String get facebookAd {
    return Intl.message(
      'Facebook ad',
      name: 'facebookAd',
      desc: '',
      args: [],
    );
  }

  /// `Features`
  String get features {
    return Intl.message(
      'Features',
      name: 'features',
      desc: '',
      args: [],
    );
  }

  /// `Field of view`
  String get fieldOfView {
    return Intl.message(
      'Field of view',
      name: 'fieldOfView',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get filter {
    return Intl.message(
      'Filter',
      name: 'filter',
      desc: '',
      args: [],
    );
  }

  /// `Final total`
  String get finalTotal {
    return Intl.message(
      'Final total',
      name: 'finalTotal',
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

  /// `Full name`
  String get fullName {
    return Intl.message(
      'Full name',
      name: 'fullName',
      desc: '',
      args: [],
    );
  }

  /// `Go Public discount (10%)`
  String get goPublicDiscount {
    return Intl.message(
      'Go Public discount (10%)',
      name: 'goPublicDiscount',
      desc: '',
      args: [],
    );
  }

  /// `Grid`
  String get grid {
    return Intl.message(
      'Grid',
      name: 'grid',
      desc: '',
      args: [],
    );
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

  /// `+963 993 999 999`
  String get helperPhoneNumber {
    return Intl.message(
      '+963 993 999 999',
      name: 'helperPhoneNumber',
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

  /// `Hosting`
  String get hosting {
    return Intl.message(
      'Hosting',
      name: 'hosting',
      desc: '',
      args: [],
    );
  }

  /// `Indoor Ads`
  String get indoorAds {
    return Intl.message(
      'Indoor Ads',
      name: 'indoorAds',
      desc: '',
      args: [],
    );
  }

  /// `Innovative designs`
  String get innovativeDesigns {
    return Intl.message(
      'Innovative designs',
      name: 'innovativeDesigns',
      desc: '',
      args: [],
    );
  }

  /// `Instagram`
  String get instagram {
    return Intl.message(
      'Instagram',
      name: 'instagram',
      desc: '',
      args: [],
    );
  }

  /// `Interview date`
  String get interviewDate {
    return Intl.message(
      'Interview date',
      name: 'interviewDate',
      desc: '',
      args: [],
    );
  }

  /// `Interview duration`
  String get interviewDuration {
    return Intl.message(
      'Interview duration',
      name: 'interviewDuration',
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

  /// `Lit`
  String get lit {
    return Intl.message(
      'Lit',
      name: 'lit',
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

  /// `Main`
  String get main {
    return Intl.message(
      'Main',
      name: 'main',
      desc: '',
      args: [],
    );
  }

  /// `message Package`
  String get messagePackage {
    return Intl.message(
      'message Package',
      name: 'messagePackage',
      desc: '',
      args: [],
    );
  }

  /// `My campaigns`
  String get myCampaigns {
    return Intl.message(
      'My campaigns',
      name: 'myCampaigns',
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

  /// `Narrations`
  String get narrations {
    return Intl.message(
      'Narrations',
      name: 'narrations',
      desc: '',
      args: [],
    );
  }

  /// `Newscast`
  String get newscast {
    return Intl.message(
      'Newscast',
      name: 'newscast',
      desc: '',
      args: [],
    );
  }

  /// `Newscast duration`
  String get newscastDuration {
    return Intl.message(
      'Newscast duration',
      name: 'newscastDuration',
      desc: '',
      args: [],
    );
  }

  /// `Newscast times`
  String get newscastTimes {
    return Intl.message(
      'Newscast times',
      name: 'newscastTimes',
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

  /// `Normal times`
  String get normalTimes {
    return Intl.message(
      'Normal times',
      name: 'normalTimes',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get notes {
    return Intl.message(
      'Notes',
      name: 'notes',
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

  /// `number`
  String get num {
    return Intl.message(
      'number',
      name: 'num',
      desc: '',
      args: [],
    );
  }

  /// `Number`
  String get number {
    return Intl.message(
      'Number',
      name: 'number',
      desc: '',
      args: [],
    );
  }

  /// `Number of broadcasters`
  String get numberOfBroadcasters {
    return Intl.message(
      'Number of broadcasters',
      name: 'numberOfBroadcasters',
      desc: '',
      args: [],
    );
  }

  /// `Number of messages`
  String get numberOfMessages {
    return Intl.message(
      'Number of messages',
      name: 'numberOfMessages',
      desc: '',
      args: [],
    );
  }

  /// `number of regions`
  String get numberOfRegions {
    return Intl.message(
      'number of regions',
      name: 'numberOfRegions',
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

  /// `Old orders`
  String get oldOrders {
    return Intl.message(
      'Old orders',
      name: 'oldOrders',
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

  /// `Order`
  String get order {
    return Intl.message(
      'Order',
      name: 'order',
      desc: '',
      args: [],
    );
  }

  /// `Order date`
  String get orderDate {
    return Intl.message(
      'Order date',
      name: 'orderDate',
      desc: '',
      args: [],
    );
  }

  /// `Order Details`
  String get orderDetails {
    return Intl.message(
      'Order Details',
      name: 'orderDetails',
      desc: '',
      args: [],
    );
  }

  /// `Order number`
  String get orderNumber {
    return Intl.message(
      'Order number',
      name: 'orderNumber',
      desc: '',
      args: [],
    );
  }

  /// `Order price`
  String get orderPrice {
    return Intl.message(
      'Order price',
      name: 'orderPrice',
      desc: '',
      args: [],
    );
  }

  /// `Order Review`
  String get orderReview {
    return Intl.message(
      'Order Review',
      name: 'orderReview',
      desc: '',
      args: [],
    );
  }

  /// `Order status`
  String get orderStatus {
    return Intl.message(
      'Order status',
      name: 'orderStatus',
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

  /// `Outdoor`
  String get outdoor {
    return Intl.message(
      'Outdoor',
      name: 'outdoor',
      desc: '',
      args: [],
    );
  }

  /// `Outdoor Ads`
  String get outdoorAds {
    return Intl.message(
      'Outdoor Ads',
      name: 'outdoorAds',
      desc: '',
      args: [],
    );
  }

  /// `External transfer`
  String get outdoorStreaming {
    return Intl.message(
      'External transfer',
      name: 'outdoorStreaming',
      desc: '',
      args: [],
    );
  }

  /// `Page name`
  String get pageName {
    return Intl.message(
      'Page name',
      name: 'pageName',
      desc: '',
      args: [],
    );
  }

  /// `Panel`
  String get panel {
    return Intl.message(
      'Panel',
      name: 'panel',
      desc: '',
      args: [],
    );
  }

  /// `Paragraph name`
  String get paragraphName {
    return Intl.message(
      'Paragraph name',
      name: 'paragraphName',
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

  /// `Payment method`
  String get paymentMethod {
    return Intl.message(
      'Payment method',
      name: 'paymentMethod',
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

  /// `Place`
  String get place {
    return Intl.message(
      'Place',
      name: 'place',
      desc: '',
      args: [],
    );
  }

  /// `Please add the appropriate areas for the advertising campaign`
  String get pleaseAddTheAppropriateAreasForTheAdvertisingCampaign {
    return Intl.message(
      'Please add the appropriate areas for the advertising campaign',
      name: 'pleaseAddTheAppropriateAreasForTheAdvertisingCampaign',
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

  /// `Please enter your phone number`
  String get pleaseEnterYourPhoneNumber {
    return Intl.message(
      'Please enter your phone number',
      name: 'pleaseEnterYourPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please review the order and make sure of all the information before adding to cart`
  String
      get pleaseReviewTheOrderAndMakeSureOfAllTheInformationBeforeAddingToCart {
    return Intl.message(
      'Please review the order and make sure of all the information before adding to cart',
      name:
          'pleaseReviewTheOrderAndMakeSureOfAllTheInformationBeforeAddingToCart',
      desc: '',
      args: [],
    );
  }

  /// `Please select the provinces in which you want to run an advertising campaign`
  String get pleaseSelectTheProvincesInWhichYouWantToRunAnAdvertisingCampaign {
    return Intl.message(
      'Please select the provinces in which you want to run an advertising campaign',
      name: 'pleaseSelectTheProvincesInWhichYouWantToRunAnAdvertisingCampaign',
      desc: '',
      args: [],
    );
  }

  /// `Presenters`
  String get presenters {
    return Intl.message(
      'Presenters',
      name: 'presenters',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price {
    return Intl.message(
      'Price',
      name: 'price',
      desc: '',
      args: [],
    );
  }

  /// `Print price`
  String get printPrice {
    return Intl.message(
      'Print price',
      name: 'printPrice',
      desc: '',
      args: [],
    );
  }

  /// `Program name`
  String get programName {
    return Intl.message(
      'Program name',
      name: 'programName',
      desc: '',
      args: [],
    );
  }

  /// `Provence`
  String get province {
    return Intl.message(
      'Provence',
      name: 'province',
      desc: '',
      args: [],
    );
  }

  /// `Publication duration`
  String get publicationDuration {
    return Intl.message(
      'Publication duration',
      name: 'publicationDuration',
      desc: '',
      args: [],
    );
  }

  /// `Quick news`
  String get quickNews {
    return Intl.message(
      'Quick news',
      name: 'quickNews',
      desc: '',
      args: [],
    );
  }

  /// `Radio`
  String get radio {
    return Intl.message(
      'Radio',
      name: 'radio',
      desc: '',
      args: [],
    );
  }

  /// `Radio Ads`
  String get radioAds {
    return Intl.message(
      'Radio Ads',
      name: 'radioAds',
      desc: '',
      args: [],
    );
  }

  /// `Radio name`
  String get radioName {
    return Intl.message(
      'Radio name',
      name: 'radioName',
      desc: '',
      args: [],
    );
  }

  /// `Radios`
  String get radios {
    return Intl.message(
      'Radios',
      name: 'radios',
      desc: '',
      args: [],
    );
  }

  /// `Recording type`
  String get recordingType {
    return Intl.message(
      'Recording type',
      name: 'recordingType',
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

  /// `Request the offer now`
  String get requestTheOfferNow {
    return Intl.message(
      'Request the offer now',
      name: 'requestTheOfferNow',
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

  /// `Review`
  String get review {
    return Intl.message(
      'Review',
      name: 'review',
      desc: '',
      args: [],
    );
  }

  /// `Rush hours`
  String get rushHours {
    return Intl.message(
      'Rush hours',
      name: 'rushHours',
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

  /// `Segment`
  String get segment {
    return Intl.message(
      'Segment',
      name: 'segment',
      desc: '',
      args: [],
    );
  }

  /// `Select the start date of the advertising campaign`
  String get selectTheStartDateOfTheAdvertisingCampaign {
    return Intl.message(
      'Select the start date of the advertising campaign',
      name: 'selectTheStartDateOfTheAdvertisingCampaign',
      desc: '',
      args: [],
    );
  }

  /// `Select the type of outdoor advertising`
  String get selectTheTypeOfOutdoorAdvertising {
    return Intl.message(
      'Select the type of outdoor advertising',
      name: 'selectTheTypeOfOutdoorAdvertising',
      desc: '',
      args: [],
    );
  }

  /// `Service date`
  String get serviceDate {
    return Intl.message(
      'Service date',
      name: 'serviceDate',
      desc: '',
      args: [],
    );
  }

  /// `Service price`
  String get servicePrice {
    return Intl.message(
      'Service price',
      name: 'servicePrice',
      desc: '',
      args: [],
    );
  }

  /// `Service price before discount`
  String get servicePriceBeforeDiscount {
    return Intl.message(
      'Service price before discount',
      name: 'servicePriceBeforeDiscount',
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

  /// `Show`
  String get show {
    return Intl.message(
      'Show',
      name: 'show',
      desc: '',
      args: [],
    );
  }

  /// `Single - car`
  String get singleCar {
    return Intl.message(
      'Single - car',
      name: 'singleCar',
      desc: '',
      args: [],
    );
  }

  /// `Single - Panel`
  String get singlePanel {
    return Intl.message(
      'Single - Panel',
      name: 'singlePanel',
      desc: '',
      args: [],
    );
  }

  /// `SMS`
  String get sms {
    return Intl.message(
      'SMS',
      name: 'sms',
      desc: '',
      args: [],
    );
  }

  /// `Social media`
  String get socialMedia {
    return Intl.message(
      'Social media',
      name: 'socialMedia',
      desc: '',
      args: [],
    );
  }

  /// `Sponsor date`
  String get sponsorDate {
    return Intl.message(
      'Sponsor date',
      name: 'sponsorDate',
      desc: '',
      args: [],
    );
  }

  /// `Sponsor duration`
  String get sponsorDuration {
    return Intl.message(
      'Sponsor duration',
      name: 'sponsorDuration',
      desc: '',
      args: [],
    );
  }

  /// `Sponsoring a paragraph`
  String get sponsoringAParagraph {
    return Intl.message(
      'Sponsoring a paragraph',
      name: 'sponsoringAParagraph',
      desc: '',
      args: [],
    );
  }

  /// `Start date`
  String get startDate {
    return Intl.message(
      'Start date',
      name: 'startDate',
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

  /// `Successfully added to cart`
  String get successfullyAddedToCart {
    return Intl.message(
      'Successfully added to cart',
      name: 'successfullyAddedToCart',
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

  /// `terms and conditions`
  String get termsAndConditions {
    return Intl.message(
      'terms and conditions',
      name: 'termsAndConditions',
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

  /// `Filter`
  String get theFilter {
    return Intl.message(
      'Filter',
      name: 'theFilter',
      desc: '',
      args: [],
    );
  }

  /// `the number`
  String get theNumber {
    return Intl.message(
      'the number',
      name: 'theNumber',
      desc: '',
      args: [],
    );
  }

  /// `The price`
  String get thePrice {
    return Intl.message(
      'The price',
      name: 'thePrice',
      desc: '',
      args: [],
    );
  }

  /// `The prices`
  String get thePrices {
    return Intl.message(
      'The prices',
      name: 'thePrices',
      desc: '',
      args: [],
    );
  }

  /// `The request has been successfully installed`
  String get theRequestHasBeenSuccessfullyInstalled {
    return Intl.message(
      'The request has been successfully installed',
      name: 'theRequestHasBeenSuccessfullyInstalled',
      desc: '',
      args: [],
    );
  }

  /// `The size`
  String get theSize {
    return Intl.message(
      'The size',
      name: 'theSize',
      desc: '',
      args: [],
    );
  }

  /// `The specified date is not available`
  String get theSpecifiedDateIsNotAvailable {
    return Intl.message(
      'The specified date is not available',
      name: 'theSpecifiedDateIsNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Total before tax`
  String get totalBeforeTax {
    return Intl.message(
      'Total before tax',
      name: 'totalBeforeTax',
      desc: '',
      args: [],
    );
  }

  /// `Total services`
  String get totalServices {
    return Intl.message(
      'Total services',
      name: 'totalServices',
      desc: '',
      args: [],
    );
  }

  /// `Transfer duration`
  String get transferDuration {
    return Intl.message(
      'Transfer duration',
      name: 'transferDuration',
      desc: '',
      args: [],
    );
  }

  /// `TV`
  String get tv {
    return Intl.message(
      'TV',
      name: 'tv',
      desc: '',
      args: [],
    );
  }

  /// `TV`
  String get tvAd {
    return Intl.message(
      'TV',
      name: 'tvAd',
      desc: '',
      args: [],
    );
  }

  /// `TV Ads`
  String get tvAds {
    return Intl.message(
      'TV Ads',
      name: 'tvAds',
      desc: '',
      args: [],
    );
  }

  /// `Type of service`
  String get typeOfService {
    return Intl.message(
      'Type of service',
      name: 'typeOfService',
      desc: '',
      args: [],
    );
  }

  /// `Types of services`
  String get typesOfServices {
    return Intl.message(
      'Types of services',
      name: 'typesOfServices',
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

  /// `verification code`
  String get verificationCode {
    return Intl.message(
      'verification code',
      name: 'verificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Web site name`
  String get webSiteName {
    return Intl.message(
      'Web site name',
      name: 'webSiteName',
      desc: '',
      args: [],
    );
  }

  /// `You can choose a single panel or a grid of predefined panels`
  String get youCanChooseASinglePanelOrAGridOfPredefinedPanels {
    return Intl.message(
      'You can choose a single panel or a grid of predefined panels',
      name: 'youCanChooseASinglePanelOrAGridOfPredefinedPanels',
      desc: '',
      args: [],
    );
  }

  /// `You can choose the campaign start date from the following available dates`
  String get youCanChooseTheCampaignStartDateFromTheFollowingAvailableDates {
    return Intl.message(
      'You can choose the campaign start date from the following available dates',
      name: 'youCanChooseTheCampaignStartDateFromTheFollowingAvailableDates',
      desc: '',
      args: [],
    );
  }

  /// `You have in cart`
  String get youHaveInCart {
    return Intl.message(
      'You have in cart',
      name: 'youHaveInCart',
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
