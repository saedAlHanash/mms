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

  /// `Invalid email`
  String get wrongEmail {
    return Intl.message(
      'Invalid email',
      name: 'wrongEmail',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message('Done', name: 'done', desc: '', args: []);
  }

  /// `Choosing`
  String get choosing {
    return Intl.message('Choosing', name: 'choosing', desc: '', args: []);
  }

  /// `Gender`
  String get gender {
    return Intl.message('Gender', name: 'gender', desc: '', args: []);
  }

  /// `Educational Grade`
  String get educationalGrade {
    return Intl.message(
      'Educational Grade',
      name: 'educationalGrade',
      desc: '',
      args: [],
    );
  }

  /// `Mail`
  String get mail {
    return Intl.message('Mail', name: 'mail', desc: '', args: []);
  }

  /// `Female`
  String get female {
    return Intl.message('Female', name: 'female', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Cart`
  String get cart {
    return Intl.message('Cart', name: 'cart', desc: '', args: []);
  }

  /// `Favorites`
  String get fav {
    return Intl.message('Favorites', name: 'fav', desc: '', args: []);
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `My Orders`
  String get myOrder {
    return Intl.message('My Orders', name: 'myOrder', desc: '', args: []);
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

  /// `Please create an account`
  String get pleasCreateAccount {
    return Intl.message(
      'Please create an account',
      name: 'pleasCreateAccount',
      desc: '',
      args: [],
    );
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

  /// `Username`
  String get userName {
    return Intl.message('Username', name: 'userName', desc: '', args: []);
  }

  /// `Home Address`
  String get homeAddress {
    return Intl.message(
      'Home Address',
      name: 'homeAddress',
      desc: '',
      args: [],
    );
  }

  /// `Region`
  String get region {
    return Intl.message('Region', name: 'region', desc: '', args: []);
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Confirm Password`
  String get rePassword {
    return Intl.message(
      'Confirm Password',
      name: 'rePassword',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Full Name`
  String get fullName {
    return Intl.message('Full Name', name: 'fullName', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Please check your internet connection`
  String get noInternet {
    return Intl.message(
      'Please check your internet connection',
      name: 'noInternet',
      desc: '',
      args: [],
    );
  }

  /// `Name field is required`
  String get nameEmpty {
    return Intl.message(
      'Name field is required',
      name: 'nameEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Phone number field is required`
  String get phoneNumberEmpty {
    return Intl.message(
      'Phone number field is required',
      name: 'phoneNumberEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Email field is required`
  String get emailEmpty {
    return Intl.message(
      'Email field is required',
      name: 'emailEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Password field is required`
  String get passwordEmpty {
    return Intl.message(
      'Password field is required',
      name: 'passwordEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Password does not match`
  String get passwordNotMatch {
    return Intl.message(
      'Password does not match',
      name: 'passwordNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgetPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueTo {
    return Intl.message('Continue', name: 'continueTo', desc: '', args: []);
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter Confirmation Code`
  String get confirmCode {
    return Intl.message(
      'Enter Confirmation Code',
      name: 'confirmCode',
      desc: '',
      args: [],
    );
  }

  /// `Confirmation code sent to email: `
  String get codeSentToEmail {
    return Intl.message(
      'Confirmation code sent to email: ',
      name: 'codeSentToEmail',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `About`
  String get about {
    return Intl.message('About', name: 'about', desc: '', args: []);
  }

  /// `Notifications`
  String get notification {
    return Intl.message(
      'Notifications',
      name: 'notification',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Terms of Use and Privacy Policy`
  String get policy {
    return Intl.message(
      'Terms of Use and Privacy Policy',
      name: 'policy',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get policyJust {
    return Intl.message(
      'Privacy Policy',
      name: 'policyJust',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Contact Us`
  String get contact {
    return Intl.message('Contact Us', name: 'contact', desc: '', args: []);
  }

  /// `Change Name`
  String get changeName {
    return Intl.message('Change Name', name: 'changeName', desc: '', args: []);
  }

  /// `Change Phone Number`
  String get changePhone {
    return Intl.message(
      'Change Phone Number',
      name: 'changePhone',
      desc: '',
      args: [],
    );
  }

  /// `Change Address`
  String get changeAddress {
    return Intl.message(
      'Change Address',
      name: 'changeAddress',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get changePass {
    return Intl.message(
      'Change Password',
      name: 'changePass',
      desc: '',
      args: [],
    );
  }

  /// `Phone number cannot be changed`
  String get phoneNumberCanNotBeChange {
    return Intl.message(
      'Phone number cannot be changed',
      name: 'phoneNumberCanNotBeChange',
      desc: '',
      args: [],
    );
  }

  /// `Continue Sign Up`
  String get continueSignUp {
    return Intl.message(
      'Continue Sign Up',
      name: 'continueSignUp',
      desc: '',
      args: [],
    );
  }

  /// `Invalid phone number`
  String get wrongPhone {
    return Intl.message(
      'Invalid phone number',
      name: 'wrongPhone',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Back!`
  String get welcomeBack {
    return Intl.message(
      'Welcome Back!',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }

  /// `يجب عليك إضافة بياناتك الخاصة لتسهيل التواصل معك`
  String get signInToContinue {
    return Intl.message(
      'يجب عليك إضافة بياناتك الخاصة لتسهيل التواصل معك',
      name: 'signInToContinue',
      desc: '',
      args: [],
    );
  }

  /// `Remember Me`
  String get rememberMe {
    return Intl.message('Remember Me', name: 'rememberMe', desc: '', args: []);
  }

  /// `Don't Have An Account?`
  String get doNotHaveAnAccount {
    return Intl.message(
      'Don\'t Have An Account?',
      name: 'doNotHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign In With Social Networks:`
  String get signInWithSocial {
    return Intl.message(
      'Sign In With Social Networks:',
      name: 'signInWithSocial',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signUp {
    return Intl.message('Sign Up', name: 'signUp', desc: '', args: []);
  }

  /// `Create New Account`
  String get createNewAccount {
    return Intl.message(
      'Create New Account',
      name: 'createNewAccount',
      desc: '',
      args: [],
    );
  }

  /// `يجب عليك إدخال بياناتك الصحيحة لتجنب المشاكل والأخطاء`
  String get addCorectData {
    return Intl.message(
      'يجب عليك إدخال بياناتك الصحيحة لتجنب المشاكل والأخطاء',
      name: 'addCorectData',
      desc: '',
      args: [],
    );
  }

  /// `name`
  String get name {
    return Intl.message('name', name: 'name', desc: '', args: []);
  }

  /// `birthday`
  String get birthday {
    return Intl.message('birthday', name: 'birthday', desc: '', args: []);
  }

  /// `The Phone Number Is 11 Digits`
  String get need11 {
    return Intl.message(
      'The Phone Number Is 11 Digits',
      name: 'need11',
      desc: '',
      args: [],
    );
  }

  /// `The Password Is More Than 8 Letters And Numbers`
  String get need8 {
    return Intl.message(
      'The Password Is More Than 8 Letters And Numbers',
      name: 'need8',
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

  /// `Already Have An Account?`
  String get alreadyHaveAnAccount {
    return Intl.message(
      'Already Have An Account?',
      name: 'alreadyHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign In.`
  String get sgnIn {
    return Intl.message('Sign In.', name: 'sgnIn', desc: '', args: []);
  }

  /// `Please Choose How You Would Like To Send The Verification Code`
  String get confirmMethod {
    return Intl.message(
      'Please Choose How You Would Like To Send The Verification Code',
      name: 'confirmMethod',
      desc: '',
      args: [],
    );
  }

  /// `Phone call`
  String get phoneCall {
    return Intl.message('Phone call', name: 'phoneCall', desc: '', args: []);
  }

  /// `Phone SMS`
  String get phoneSms {
    return Intl.message('Phone SMS', name: 'phoneSms', desc: '', args: []);
  }

  /// `Enter Your OTP Code Here.`
  String get enterOTP {
    return Intl.message(
      'Enter Your OTP Code Here.',
      name: 'enterOTP',
      desc: '',
      args: [],
    );
  }

  /// `Didn't Receive The OTP?`
  String get didNotReceiveOTP {
    return Intl.message(
      'Didn\'t Receive The OTP?',
      name: 'didNotReceiveOTP',
      desc: '',
      args: [],
    );
  }

  /// `Resend`
  String get resend {
    return Intl.message('Resend', name: 'resend', desc: '', args: []);
  }

  /// `verify`
  String get verify {
    return Intl.message('verify', name: 'verify', desc: '', args: []);
  }

  /// `Account Created!`
  String get accountCreated {
    return Intl.message(
      'Account Created!',
      name: 'accountCreated',
      desc: '',
      args: [],
    );
  }

  /// `Your Account Had Been Created`
  String get haveBeenCreated {
    return Intl.message(
      'Your Account Had Been Created',
      name: 'haveBeenCreated',
      desc: '',
      args: [],
    );
  }

  /// `Successfully.`
  String get successfully {
    return Intl.message(
      'Successfully.',
      name: 'successfully',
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

  /// `Number Phone`
  String get numberPhone {
    return Intl.message(
      'Number Phone',
      name: 'numberPhone',
      desc: '',
      args: [],
    );
  }

  /// `Your Password Has\nBeen Reset!`
  String get passwordReset {
    return Intl.message(
      'Your Password Has\nBeen Reset!',
      name: 'passwordReset',
      desc: '',
      args: [],
    );
  }

  /// `save change`
  String get saveChange {
    return Intl.message('save change', name: 'saveChange', desc: '', args: []);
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

  /// `Your Address`
  String get yourAddress {
    return Intl.message(
      'Your Address',
      name: 'yourAddress',
      desc: '',
      args: [],
    );
  }

  /// `Your Phone`
  String get yourPhone {
    return Intl.message('Your Phone', name: 'yourPhone', desc: '', args: []);
  }

  /// `Your Name`
  String get yourName {
    return Intl.message('Your Name', name: 'yourName', desc: '', args: []);
  }

  /// `Your Email`
  String get yourEmail {
    return Intl.message('Your Email', name: 'yourEmail', desc: '', args: []);
  }

  /// `Current Password`
  String get currentPassword {
    return Intl.message(
      'Current Password',
      name: 'currentPassword',
      desc: '',
      args: [],
    );
  }

  /// `confirm New Password`
  String get confirmNewPassword {
    return Intl.message(
      'confirm New Password',
      name: 'confirmNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `first name`
  String get firstName {
    return Intl.message('first name', name: 'firstName', desc: '', args: []);
  }

  /// `Last name`
  String get lastName {
    return Intl.message('Last name', name: 'lastName', desc: '', args: []);
  }

  /// `Country`
  String get country {
    return Intl.message('Country', name: 'country', desc: '', args: []);
  }

  /// `Use Current Location`
  String get useCurrentLocation {
    return Intl.message(
      'Use Current Location',
      name: 'useCurrentLocation',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get other {
    return Intl.message('Other', name: 'other', desc: '', args: []);
  }

  /// `Registered Before`
  String get registeredBefore {
    return Intl.message(
      'Registered Before',
      name: 'registeredBefore',
      desc: '',
      args: [],
    );
  }

  /// `Change Email`
  String get changeEmail {
    return Intl.message(
      'Change Email',
      name: 'changeEmail',
      desc: '',
      args: [],
    );
  }

  /// `My Info`
  String get myInfo {
    return Intl.message('My Info', name: 'myInfo', desc: '', args: []);
  }

  /// `My Orders`
  String get myOrders {
    return Intl.message('My Orders', name: 'myOrders', desc: '', args: []);
  }

  /// `WishList`
  String get wishList {
    return Intl.message('WishList', name: 'wishList', desc: '', args: []);
  }

  /// `F.A.q`
  String get faq {
    return Intl.message('F.A.q', name: 'faq', desc: '', args: []);
  }

  /// `Terms And Conditions`
  String get termsAndConditions {
    return Intl.message(
      'Terms And Conditions',
      name: 'termsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `About Us`
  String get aboutUs {
    return Intl.message('About Us', name: 'aboutUs', desc: '', args: []);
  }

  /// `Support`
  String get support {
    return Intl.message('Support', name: 'support', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Currency`
  String get currency {
    return Intl.message('Currency', name: 'currency', desc: '', args: []);
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Done resend code`
  String get done_resend_code {
    return Intl.message(
      'Done resend code',
      name: 'done_resend_code',
      desc: '',
      args: [],
    );
  }

  /// `Search In All`
  String get search_In_All {
    return Intl.message(
      'Search In All',
      name: 'search_In_All',
      desc: '',
      args: [],
    );
  }

  /// `Flash Deal`
  String get flash_deal {
    return Intl.message('Flash Deal', name: 'flash_deal', desc: '', args: []);
  }

  /// `See All`
  String get see_all {
    return Intl.message('See All', name: 'see_all', desc: '', args: []);
  }

  /// `Offer`
  String get offer {
    return Intl.message('Offer', name: 'offer', desc: '', args: []);
  }

  /// `Days`
  String get days {
    return Intl.message('Days', name: 'days', desc: '', args: []);
  }

  /// `Hours`
  String get hours {
    return Intl.message('Hours', name: 'hours', desc: '', args: []);
  }

  /// `seconds`
  String get seconds {
    return Intl.message('seconds', name: 'seconds', desc: '', args: []);
  }

  /// `Min`
  String get min {
    return Intl.message('Min', name: 'min', desc: '', args: []);
  }

  /// `Minutes`
  String get minutes {
    return Intl.message('Minutes', name: 'minutes', desc: '', args: []);
  }

  /// `Price`
  String get price {
    return Intl.message('Price', name: 'price', desc: '', args: []);
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `Reviews`
  String get reviews {
    return Intl.message('Reviews', name: 'reviews', desc: '', args: []);
  }

  /// `Sizes`
  String get sizes {
    return Intl.message('Sizes', name: 'sizes', desc: '', args: []);
  }

  /// `Registered Before`
  String get registered_before {
    return Intl.message(
      'Registered Before',
      name: 'registered_before',
      desc: '',
      args: [],
    );
  }

  /// `Max`
  String get max {
    return Intl.message('Max', name: 'max', desc: '', args: []);
  }

  /// `Apply filters`
  String get apply_filters {
    return Intl.message(
      'Apply filters',
      name: 'apply_filters',
      desc: '',
      args: [],
    );
  }

  /// `Color`
  String get color {
    return Intl.message('Color', name: 'color', desc: '', args: []);
  }

  /// `Colors`
  String get colors {
    return Intl.message('Colors', name: 'colors', desc: '', args: []);
  }

  /// `Apply`
  String get apply {
    return Intl.message('Apply', name: 'apply', desc: '', args: []);
  }

  /// `New Check Your Email For\nConfirmation Link`
  String get new_check_email {
    return Intl.message(
      'New Check Your Email For\nConfirmation Link',
      name: 'new_check_email',
      desc: '',
      args: [],
    );
  }

  /// `Expiration`
  String get expiration {
    return Intl.message('Expiration', name: 'expiration', desc: '', args: []);
  }

  /// `Save For Later?`
  String get save_for_later {
    return Intl.message(
      'Save For Later?',
      name: 'save_for_later',
      desc: '',
      args: [],
    );
  }

  /// `Location`
  String get location {
    return Intl.message('Location', name: 'location', desc: '', args: []);
  }

  /// `Confirm Address`
  String get confirm_address {
    return Intl.message(
      'Confirm Address',
      name: 'confirm_address',
      desc: '',
      args: [],
    );
  }

  /// `Cvc`
  String get cvc {
    return Intl.message('Cvc', name: 'cvc', desc: '', args: []);
  }

  /// `Card Name`
  String get card_name {
    return Intl.message('Card Name', name: 'card_name', desc: '', args: []);
  }

  /// `Card Number`
  String get card_number {
    return Intl.message('Card Number', name: 'card_number', desc: '', args: []);
  }

  /// `Payment Summary`
  String get payment_summary {
    return Intl.message(
      'Payment Summary',
      name: 'payment_summary',
      desc: '',
      args: [],
    );
  }

  /// `Subtotal`
  String get subtotal {
    return Intl.message('Subtotal', name: 'subtotal', desc: '', args: []);
  }

  /// `Filters`
  String get filters {
    return Intl.message('Filters', name: 'filters', desc: '', args: []);
  }

  /// `Additional service`
  String get additional_service {
    return Intl.message(
      'Additional service',
      name: 'additional_service',
      desc: '',
      args: [],
    );
  }

  /// `Order summary`
  String get order_summary {
    return Intl.message(
      'Order summary',
      name: 'order_summary',
      desc: '',
      args: [],
    );
  }

  /// `Coupon Code`
  String get coupon_code {
    return Intl.message('Coupon Code', name: 'coupon_code', desc: '', args: []);
  }

  /// `This Code Is Invalid CODE`
  String get code_invalid {
    return Intl.message(
      'This Code Is Invalid CODE',
      name: 'code_invalid',
      desc: '',
      args: [],
    );
  }

  /// `Wishlist`
  String get wishlist {
    return Intl.message('Wishlist', name: 'wishlist', desc: '', args: []);
  }

  /// `Related Products`
  String get related_products {
    return Intl.message(
      'Related Products',
      name: 'related_products',
      desc: '',
      args: [],
    );
  }

  /// `Add To Cart`
  String get add_to_cart {
    return Intl.message('Add To Cart', name: 'add_to_cart', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `New Arrival`
  String get new_arrival {
    return Intl.message('New Arrival', name: 'new_arrival', desc: '', args: []);
  }

  /// `Required`
  String get is_required {
    return Intl.message('Required', name: 'is_required', desc: '', args: []);
  }

  /// `Oops!`
  String get oops {
    return Intl.message('Oops!', name: 'oops', desc: '', args: []);
  }

  /// `Reset Password`
  String get reset_password {
    return Intl.message(
      'Reset Password',
      name: 'reset_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter New Password And Confirm.`
  String get enter_new_password_and_confirm {
    return Intl.message(
      'Enter New Password And Confirm.',
      name: 'enter_new_password_and_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Share`
  String get share {
    return Intl.message('Share', name: 'share', desc: '', args: []);
  }

  /// `update`
  String get update {
    return Intl.message('update', name: 'update', desc: '', args: []);
  }

  /// `governor`
  String get governor {
    return Intl.message('governor', name: 'governor', desc: '', args: []);
  }

  /// `receiverPhone`
  String get receiverPhone {
    return Intl.message(
      'receiverPhone',
      name: 'receiverPhone',
      desc: '',
      args: [],
    );
  }

  /// `Select Governor`
  String get selectGovernor {
    return Intl.message(
      'Select Governor',
      name: 'selectGovernor',
      desc: '',
      args: [],
    );
  }

  /// `From Map`
  String get selectFromMap {
    return Intl.message('From Map', name: 'selectFromMap', desc: '', args: []);
  }

  /// `My Location`
  String get myLocation {
    return Intl.message('My Location', name: 'myLocation', desc: '', args: []);
  }

  /// `start with 07 and 11 digit`
  String get helperPhoneText {
    return Intl.message(
      'start with 07 and 11 digit',
      name: 'helperPhoneText',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, Your Search Is \nNot Available`
  String get emptySearch {
    return Intl.message(
      'Sorry, Your Search Is \nNot Available',
      name: 'emptySearch',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, There Are \nNo Requests`
  String get emptyCart {
    return Intl.message(
      'Sorry, There Are \nNo Requests',
      name: 'emptyCart',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, There Are \nNo Requests`
  String get emptyFav {
    return Intl.message(
      'Sorry, There Are \nNo Requests',
      name: 'emptyFav',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, There Are \nNo Offers`
  String get emptyOffers {
    return Intl.message(
      'Sorry, There Are \nNo Offers',
      name: 'emptyOffers',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, There Are \nNo Notifications`
  String get emptyNotifications {
    return Intl.message(
      'Sorry, There Are \nNo Notifications',
      name: 'emptyNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, There Are \nNo Orders`
  String get emptyOrders {
    return Intl.message(
      'Sorry, There Are \nNo Orders',
      name: 'emptyOrders',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Address`
  String get confirmAddress {
    return Intl.message(
      'Confirm Address',
      name: 'confirmAddress',
      desc: '',
      args: [],
    );
  }

  /// `Cash Payment`
  String get cashPayment {
    return Intl.message(
      'Cash Payment',
      name: 'cashPayment',
      desc: '',
      args: [],
    );
  }

  /// `E-Payment`
  String get ePayment {
    return Intl.message('E-Payment', name: 'ePayment', desc: '', args: []);
  }

  /// `Payment Method`
  String get paymentMethod {
    return Intl.message(
      'Payment Method',
      name: 'paymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Order Created`
  String get donePending {
    return Intl.message(
      'Order Created',
      name: 'donePending',
      desc: '',
      args: [],
    );
  }

  /// `Order Processed`
  String get doneProcessing {
    return Intl.message(
      'Order Processed',
      name: 'doneProcessing',
      desc: '',
      args: [],
    );
  }

  /// `Order Was Ready`
  String get doneReady {
    return Intl.message(
      'Order Was Ready',
      name: 'doneReady',
      desc: '',
      args: [],
    );
  }

  /// `Order Shipped`
  String get doneShipping {
    return Intl.message(
      'Order Shipped',
      name: 'doneShipping',
      desc: '',
      args: [],
    );
  }

  /// `Order Completed`
  String get doneCompleted {
    return Intl.message(
      'Order Completed',
      name: 'doneCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Order Canceled`
  String get doneCanceled {
    return Intl.message(
      'Order Canceled',
      name: 'doneCanceled',
      desc: '',
      args: [],
    );
  }

  /// ` PaymentFailed`
  String get donePaymentFailed {
    return Intl.message(
      ' PaymentFailed',
      name: 'donePaymentFailed',
      desc: '',
      args: [],
    );
  }

  /// `Order Returned`
  String get doneReturned {
    return Intl.message(
      'Order Returned',
      name: 'doneReturned',
      desc: '',
      args: [],
    );
  }

  /// `At`
  String get at {
    return Intl.message('At', name: 'at', desc: '', args: []);
  }

  /// `Processing`
  String get processing {
    return Intl.message('Processing', name: 'processing', desc: '', args: []);
  }

  /// `Ready`
  String get ready {
    return Intl.message('Ready', name: 'ready', desc: '', args: []);
  }

  /// `Shipping`
  String get shipping {
    return Intl.message('Shipping', name: 'shipping', desc: '', args: []);
  }

  /// `Completed`
  String get completed {
    return Intl.message('Completed', name: 'completed', desc: '', args: []);
  }

  /// `Canceled`
  String get canceled {
    return Intl.message('Canceled', name: 'canceled', desc: '', args: []);
  }

  /// `Payment Failed`
  String get paymentFailed {
    return Intl.message(
      'Payment Failed',
      name: 'paymentFailed',
      desc: '',
      args: [],
    );
  }

  /// `Returned`
  String get returned {
    return Intl.message('Returned', name: 'returned', desc: '', args: []);
  }

  /// `Not Yet`
  String get notYet {
    return Intl.message('Not Yet', name: 'notYet', desc: '', args: []);
  }

  /// `Tracking Order`
  String get trackingOrder {
    return Intl.message(
      'Tracking Order',
      name: 'trackingOrder',
      desc: '',
      args: [],
    );
  }

  /// `Your Order`
  String get yourOrder {
    return Intl.message('Your Order', name: 'yourOrder', desc: '', args: []);
  }

  /// `Delivery Date`
  String get deliveryDate {
    return Intl.message(
      'Delivery Date',
      name: 'deliveryDate',
      desc: '',
      args: [],
    );
  }

  /// `Ready To Deliver`
  String get readyToDeliver {
    return Intl.message(
      'Ready To Deliver',
      name: 'readyToDeliver',
      desc: '',
      args: [],
    );
  }

  /// `Estimated For`
  String get estimatedFor {
    return Intl.message(
      'Estimated For',
      name: 'estimatedFor',
      desc: '',
      args: [],
    );
  }

  /// `Pleas Set Your Address`
  String get pleasSetYourAddress {
    return Intl.message(
      'Pleas Set Your Address',
      name: 'pleasSetYourAddress',
      desc: '',
      args: [],
    );
  }

  /// `Review Order`
  String get reviewOrder {
    return Intl.message(
      'Review Order',
      name: 'reviewOrder',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get en {
    return Intl.message('English', name: 'en', desc: '', args: []);
  }

  /// `Arabic`
  String get ar {
    return Intl.message('Arabic', name: 'ar', desc: '', args: []);
  }

  /// `Kurdish`
  String get ku {
    return Intl.message('Kurdish', name: 'ku', desc: '', args: []);
  }

  /// `Dollar`
  String get dollar {
    return Intl.message('Dollar', name: 'dollar', desc: '', args: []);
  }

  /// `Dinar`
  String get dinar {
    return Intl.message('Dinar', name: 'dinar', desc: '', args: []);
  }

  /// `Please Send Your Rating For The Product`
  String get setReview {
    return Intl.message(
      'Please Send Your Rating For The Product',
      name: 'setReview',
      desc: '',
      args: [],
    );
  }

  /// `No Reviews found`
  String get emptyReview {
    return Intl.message(
      'No Reviews found',
      name: 'emptyReview',
      desc: '',
      args: [],
    );
  }

  /// `Add Review`
  String get addReview {
    return Intl.message('Add Review', name: 'addReview', desc: '', args: []);
  }

  /// `Search Result`
  String get searchResult {
    return Intl.message(
      'Search Result',
      name: 'searchResult',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `Sub Categories`
  String get subCategories {
    return Intl.message(
      'Sub Categories',
      name: 'subCategories',
      desc: '',
      args: [],
    );
  }

  /// `Rated`
  String get rated {
    return Intl.message('Rated', name: 'rated', desc: '', args: []);
  }

  /// `Sign In With Social Networks`
  String get signInWithSocialNetworks {
    return Intl.message(
      'Sign In With Social Networks',
      name: 'signInWithSocialNetworks',
      desc: '',
      args: [],
    );
  }

  /// `Done Payment`
  String get confirmPayment {
    return Intl.message(
      'Done Payment',
      name: 'confirmPayment',
      desc: '',
      args: [],
    );
  }

  /// `Please Log In to continue `
  String get needLogin {
    return Intl.message(
      'Please Log In to continue ',
      name: 'needLogin',
      desc: '',
      args: [],
    );
  }

  /// `Product`
  String get product {
    return Intl.message('Product', name: 'product', desc: '', args: []);
  }

  /// `Your Location`
  String get yourLocation {
    return Intl.message(
      'Your Location',
      name: 'yourLocation',
      desc: '',
      args: [],
    );
  }

  /// `Identity Image`
  String get identityImage {
    return Intl.message(
      'Identity Image',
      name: 'identityImage',
      desc: '',
      args: [],
    );
  }

  /// `Done Pick`
  String get donePick {
    return Intl.message('Done Pick', name: 'donePick', desc: '', args: []);
  }

  /// `Click To Update`
  String get clickToUpdate {
    return Intl.message(
      'Click To Update',
      name: 'clickToUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Profile Image`
  String get profileImage {
    return Intl.message(
      'Profile Image',
      name: 'profileImage',
      desc: '',
      args: [],
    );
  }

  /// `The code has been sent! If necessary, we can resend the code up to two additional times.`
  String get doneSendCode {
    return Intl.message(
      'The code has been sent! If necessary, we can resend the code up to two additional times.',
      name: 'doneSendCode',
      desc: '',
      args: [],
    );
  }

  /// `We have sent a text message containing your verification code to the phone number: `
  String get doneSendSms {
    return Intl.message(
      'We have sent a text message containing your verification code to the phone number: ',
      name: 'doneSendSms',
      desc: '',
      args: [],
    );
  }

  /// `Remember Password`
  String get rememberPassword {
    return Intl.message(
      'Remember Password',
      name: 'rememberPassword',
      desc: '',
      args: [],
    );
  }

  /// `Success!`
  String get isSuccess {
    return Intl.message('Success!', name: 'isSuccess', desc: '', args: []);
  }

  /// `Change File`
  String get changeFile {
    return Intl.message('Change File', name: 'changeFile', desc: '', args: []);
  }

  /// `Download File`
  String get downloadFile {
    return Intl.message(
      'Download File',
      name: 'downloadFile',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Your Phone`
  String get confirmYourPhone {
    return Intl.message(
      'Confirm Your Phone',
      name: 'confirmYourPhone',
      desc: '',
      args: [],
    );
  }

  /// `Teaching staff`
  String get teachingStaff {
    return Intl.message(
      'Teaching staff',
      name: 'teachingStaff',
      desc: '',
      args: [],
    );
  }

  /// `Lesson`
  String get lesson {
    return Intl.message('Lesson', name: 'lesson', desc: '', args: []);
  }

  /// `Follow`
  String get follow {
    return Intl.message('Follow', name: 'follow', desc: '', args: []);
  }

  /// `Un Follow`
  String get unFollow {
    return Intl.message('Un Follow', name: 'unFollow', desc: '', args: []);
  }

  /// `Courses`
  String get courses {
    return Intl.message('Courses', name: 'courses', desc: '', args: []);
  }

  /// `Free lessons`
  String get freeLesson {
    return Intl.message('Free lessons', name: 'freeLesson', desc: '', args: []);
  }

  /// `Free Summary`
  String get freeSummary {
    return Intl.message(
      'Free Summary',
      name: 'freeSummary',
      desc: '',
      args: [],
    );
  }

  /// `Summaries`
  String get summaries {
    return Intl.message('Summaries', name: 'summaries', desc: '', args: []);
  }

  /// `Educational Progress`
  String get educationalProgress {
    return Intl.message(
      'Educational Progress',
      name: 'educationalProgress',
      desc: '',
      args: [],
    );
  }

  /// `All Notifications`
  String get subTitleNotification {
    return Intl.message(
      'All Notifications',
      name: 'subTitleNotification',
      desc: '',
      args: [],
    );
  }

  /// `To change password`
  String get subTitlePassword {
    return Intl.message(
      'To change password',
      name: 'subTitlePassword',
      desc: '',
      args: [],
    );
  }

  /// `Our support `
  String get subTitleSupport {
    return Intl.message(
      'Our support ',
      name: 'subTitleSupport',
      desc: '',
      args: [],
    );
  }

  /// `Privacy policy and conditions `
  String get subTitlePolicy {
    return Intl.message(
      'Privacy policy and conditions ',
      name: 'subTitlePolicy',
      desc: '',
      args: [],
    );
  }

  /// `Delete all your data `
  String get subTitleDeleteAccount {
    return Intl.message(
      'Delete all your data ',
      name: 'subTitleDeleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Build Number`
  String get buildNumber {
    return Intl.message(
      'Build Number',
      name: 'buildNumber',
      desc: '',
      args: [],
    );
  }

  /// `Middle Name`
  String get middleName {
    return Intl.message('Middle Name', name: 'middleName', desc: '', args: []);
  }

  /// `Pending`
  String get pending {
    return Intl.message('Pending', name: 'pending', desc: '', args: []);
  }

  /// `Approved`
  String get approved {
    return Intl.message('Approved', name: 'approved', desc: '', args: []);
  }

  /// `Rejected`
  String get rejected {
    return Intl.message('Rejected', name: 'rejected', desc: '', args: []);
  }

  /// `Planned`
  String get planned {
    return Intl.message('Planned', name: 'planned', desc: '', args: []);
  }

  /// `Scheduled`
  String get scheduled {
    return Intl.message('Scheduled', name: 'scheduled', desc: '', args: []);
  }

  /// `Postponed`
  String get postponed {
    return Intl.message('Postponed', name: 'postponed', desc: '', args: []);
  }

  /// `Running`
  String get running {
    return Intl.message('Running', name: 'running', desc: '', args: []);
  }

  /// `Published`
  String get archived {
    return Intl.message('Published', name: 'archived', desc: '', args: []);
  }

  /// `Meeting`
  String get meeting {
    return Intl.message('Meeting', name: 'meeting', desc: '', args: []);
  }

  /// `Add guest`
  String get addGuest {
    return Intl.message('Add guest', name: 'addGuest', desc: '', args: []);
  }

  /// `Requests for absence`
  String get requestAbsence {
    return Intl.message(
      'Requests for absence',
      name: 'requestAbsence',
      desc: '',
      args: [],
    );
  }

  /// `Company`
  String get company {
    return Intl.message('Company', name: 'company', desc: '', args: []);
  }

  /// `Power by `
  String get devBy {
    return Intl.message('Power by ', name: 'devBy', desc: '', args: []);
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

  /// `Vote`
  String get vote {
    return Intl.message('Vote', name: 'vote', desc: '', args: []);
  }

  /// `Votes`
  String get votes {
    return Intl.message('Votes', name: 'votes', desc: '', args: []);
  }

  /// `Edit Vote`
  String get editVote {
    return Intl.message('Edit Vote', name: 'editVote', desc: '', args: []);
  }

  /// `Suggesting Guest`
  String get suggestingGuest {
    return Intl.message(
      'Suggesting Guest',
      name: 'suggestingGuest',
      desc: '',
      args: [],
    );
  }

  /// `Suggested Guest`
  String get suggestedGuest {
    return Intl.message(
      'Suggested Guest',
      name: 'suggestedGuest',
      desc: '',
      args: [],
    );
  }

  /// `Suggested Guests`
  String get suggestedGuests {
    return Intl.message(
      'Suggested Guests',
      name: 'suggestedGuests',
      desc: '',
      args: [],
    );
  }

  /// `Member`
  String get member {
    return Intl.message('Member', name: 'member', desc: '', args: []);
  }

  /// `Chair`
  String get chair {
    return Intl.message('Chair', name: 'chair', desc: '', args: []);
  }

  /// `Secretary`
  String get secretary {
    return Intl.message('Secretary', name: 'secretary', desc: '', args: []);
  }

  /// `Guest`
  String get guest {
    return Intl.message('Guest', name: 'guest', desc: '', args: []);
  }

  /// `Voters`
  String get voters {
    return Intl.message('Voters', name: 'voters', desc: '', args: []);
  }

  /// `Agendas`
  String get agendas {
    return Intl.message('Agendas', name: 'agendas', desc: '', args: []);
  }

  /// `Change Language`
  String get changeLanguage {
    return Intl.message(
      'Change Language',
      name: 'changeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Goals`
  String get goals {
    return Intl.message('Goals', name: 'goals', desc: '', args: []);
  }

  /// `tasks`
  String get tasks {
    return Intl.message('tasks', name: 'tasks', desc: '', args: []);
  }

  /// `Published`
  String get published {
    return Intl.message('Published', name: 'published', desc: '', args: []);
  }

  /// `UnPublished`
  String get unpublished {
    return Intl.message('UnPublished', name: 'unpublished', desc: '', args: []);
  }

  /// `Statement`
  String get statement {
    return Intl.message('Statement', name: 'statement', desc: '', args: []);
  }

  /// `Documents`
  String get documents {
    return Intl.message('Documents', name: 'documents', desc: '', args: []);
  }

  /// `Version`
  String get version {
    return Intl.message('Version', name: 'version', desc: '', args: []);
  }

  /// `Build`
  String get build {
    return Intl.message('Build', name: 'build', desc: '', args: []);
  }

  /// `Discussions`
  String get discussions {
    return Intl.message('Discussions', name: 'discussions', desc: '', args: []);
  }

  /// `Powered by CORETECH`
  String get poweredByCoretech {
    return Intl.message(
      'Powered by CORETECH',
      name: 'poweredByCoretech',
      desc: '',
      args: [],
    );
  }

  /// `Connect`
  String get connect {
    return Intl.message('Connect', name: 'connect', desc: '', args: []);
  }

  /// `Your connection has been suspended by the admin, but you are still connected. Please wait until you are allowed to resume.`
  String get yourConnectionHasBeenSuspendedByTheAdminButYou {
    return Intl.message(
      'Your connection has been suspended by the admin, but you are still connected. Please wait until you are allowed to resume.',
      name: 'yourConnectionHasBeenSuspendedByTheAdminButYou',
      desc: '',
      args: [],
    );
  }

  /// `I am not currently a member of any committees.`
  String get iAmNotCurrentlyAMemberOfAnyCommittees {
    return Intl.message(
      'I am not currently a member of any committees.',
      name: 'iAmNotCurrentlyAMemberOfAnyCommittees',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `My comment`
  String get myComment {
    return Intl.message('My comment', name: 'myComment', desc: '', args: []);
  }

  /// `Open`
  String get statusOpen {
    return Intl.message('Open', name: 'statusOpen', desc: '', args: []);
  }

  /// `Closed`
  String get statusClosed {
    return Intl.message('Closed', name: 'statusClosed', desc: '', args: []);
  }

  /// `Pending`
  String get statusPending {
    return Intl.message('Pending', name: 'statusPending', desc: '', args: []);
  }

  /// `Enter your account details to access your committees and meetings.`
  String get loginSubtitle {
    return Intl.message(
      'Enter your account details to access your committees and meetings.',
      name: 'loginSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Recover your password`
  String get forgetPasswordTitle {
    return Intl.message(
      'Recover your password',
      name: 'forgetPasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Enter the phone number registered to your account.`
  String get forgetPasswordSubtitle {
    return Intl.message(
      'Enter the phone number registered to your account.',
      name: 'forgetPasswordSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get newPasswordTitle {
    return Intl.message(
      'New password',
      name: 'newPasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Back to login`
  String get backToLogin {
    return Intl.message(
      'Back to login',
      name: 'backToLogin',
      desc: '',
      args: [],
    );
  }

  /// `Resend code`
  String get resendCode {
    return Intl.message('Resend code', name: 'resendCode', desc: '', args: []);
  }

  /// `Show`
  String get showPassword {
    return Intl.message('Show', name: 'showPassword', desc: '', args: []);
  }

  /// `Hide`
  String get hidePassword {
    return Intl.message('Hide', name: 'hidePassword', desc: '', args: []);
  }

  /// `We sent the code by SMS to`
  String get otpSentTo {
    return Intl.message(
      'We sent the code by SMS to',
      name: 'otpSentTo',
      desc: '',
      args: [],
    );
  }

  /// `My committees`
  String get navCommittees {
    return Intl.message(
      'My committees',
      name: 'navCommittees',
      desc: '',
      args: [],
    );
  }

  /// `Calendar`
  String get navCalendar {
    return Intl.message('Calendar', name: 'navCalendar', desc: '', args: []);
  }

  /// `Settings`
  String get navSettings {
    return Intl.message('Settings', name: 'navSettings', desc: '', args: []);
  }

  /// `{count, plural, =0{No committees} =1{1 committee} other{{count} committees}}`
  String committeesCount(num count) {
    return Intl.plural(
      count,
      zero: 'No committees',
      one: '1 committee',
      other: '$count committees',
      name: 'committeesCount',
      desc: '',
      args: [count],
    );
  }

  /// `Your committees will appear here once you are added. Pull down to refresh.`
  String get noCommitteesDescription {
    return Intl.message(
      'Your committees will appear here once you are added. Pull down to refresh.',
      name: 'noCommitteesDescription',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get today {
    return Intl.message('Today', name: 'today', desc: '', args: []);
  }

  /// `{count, plural, =0{No meetings} =1{1 meeting} other{{count} meetings}}`
  String meetingsCount(num count) {
    return Intl.plural(
      count,
      zero: 'No meetings',
      one: '1 meeting',
      other: '$count meetings',
      name: 'meetingsCount',
      desc: '',
      args: [count],
    );
  }

  /// `No meetings on this day`
  String get noMeetingsThisDay {
    return Intl.message(
      'No meetings on this day',
      name: 'noMeetingsThisDay',
      desc: '',
      args: [],
    );
  }

  /// `Days with meetings are marked with a purple dot.`
  String get noMeetingsThisDayHint {
    return Intl.message(
      'Days with meetings are marked with a purple dot.',
      name: 'noMeetingsThisDayHint',
      desc: '',
      args: [],
    );
  }

  /// `Preferences`
  String get preferences {
    return Intl.message('Preferences', name: 'preferences', desc: '', args: []);
  }

  /// `Help`
  String get help {
    return Intl.message('Help', name: 'help', desc: '', args: []);
  }

  /// `View profile`
  String get viewProfile {
    return Intl.message(
      'View profile',
      name: 'viewProfile',
      desc: '',
      args: [],
    );
  }

  /// `Log out?`
  String get logoutQuestion {
    return Intl.message('Log out?', name: 'logoutQuestion', desc: '', args: []);
  }

  /// `You will need to enter your details again to sign in.`
  String get logoutDescription {
    return Intl.message(
      'You will need to enter your details again to sign in.',
      name: 'logoutDescription',
      desc: '',
      args: [],
    );
  }

  /// `Members`
  String get members {
    return Intl.message('Members', name: 'members', desc: '', args: []);
  }

  /// `Meetings`
  String get meetings {
    return Intl.message('Meetings', name: 'meetings', desc: '', args: []);
  }

  /// `Your membership`
  String get yourMembership {
    return Intl.message(
      'Your membership',
      name: 'yourMembership',
      desc: '',
      args: [],
    );
  }

  /// `Formation date`
  String get formationDate {
    return Intl.message(
      'Formation date',
      name: 'formationDate',
      desc: '',
      args: [],
    );
  }

  /// `Committee meetings`
  String get committeeMeetings {
    return Intl.message(
      'Committee meetings',
      name: 'committeeMeetings',
      desc: '',
      args: [],
    );
  }

  /// `Committee calendar`
  String get committeeCalendar {
    return Intl.message(
      'Committee calendar',
      name: 'committeeCalendar',
      desc: '',
      args: [],
    );
  }

  /// `Committee description`
  String get committeeDescription {
    return Intl.message(
      'Committee description',
      name: 'committeeDescription',
      desc: '',
      args: [],
    );
  }

  /// `Committee statement`
  String get committeeStatement {
    return Intl.message(
      'Committee statement',
      name: 'committeeStatement',
      desc: '',
      args: [],
    );
  }

  /// `No description is recorded for this committee.`
  String get noCommitteeDescription {
    return Intl.message(
      'No description is recorded for this committee.',
      name: 'noCommitteeDescription',
      desc: '',
      args: [],
    );
  }

  /// `No statement is recorded for this committee.`
  String get noCommitteeStatement {
    return Intl.message(
      'No statement is recorded for this committee.',
      name: 'noCommitteeStatement',
      desc: '',
      args: [],
    );
  }

  /// `Show more`
  String get showMore {
    return Intl.message('Show more', name: 'showMore', desc: '', args: []);
  }

  /// `Show less`
  String get showLess {
    return Intl.message('Show less', name: 'showLess', desc: '', args: []);
  }

  /// `{count, plural, =0{No documents} =1{1 document} other{{count} documents}}`
  String documentsCount(num count) {
    return Intl.plural(
      count,
      zero: 'No documents',
      one: '1 document',
      other: '$count documents',
      name: 'documentsCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =0{No goals} =1{1 goal} other{{count} goals}}`
  String goalsCount(num count) {
    return Intl.plural(
      count,
      zero: 'No goals',
      one: '1 goal',
      other: '$count goals',
      name: 'goalsCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =0{No tasks} =1{1 task} other{{count} tasks}}`
  String tasksCount(num count) {
    return Intl.plural(
      count,
      zero: 'No tasks',
      one: '1 task',
      other: '$count tasks',
      name: 'tasksCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =0{No members} =1{1 member} other{{count} members}}`
  String membersCount(num count) {
    return Intl.plural(
      count,
      zero: 'No members',
      one: '1 member',
      other: '$count members',
      name: 'membersCount',
      desc: '',
      args: [count],
    );
  }

  /// `Start date`
  String get startDate {
    return Intl.message('Start date', name: 'startDate', desc: '', args: []);
  }

  /// `Due date`
  String get dueDate {
    return Intl.message('Due date', name: 'dueDate', desc: '', args: []);
  }

  /// `You`
  String get you {
    return Intl.message('You', name: 'you', desc: '', args: []);
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Download`
  String get download {
    return Intl.message('Download', name: 'download', desc: '', args: []);
  }

  /// `No documents yet`
  String get noDocumentsYet {
    return Intl.message(
      'No documents yet',
      name: 'noDocumentsYet',
      desc: '',
      args: [],
    );
  }

  /// `Committee documents will appear here once added.`
  String get noDocumentsYetDescription {
    return Intl.message(
      'Committee documents will appear here once added.',
      name: 'noDocumentsYetDescription',
      desc: '',
      args: [],
    );
  }

  /// `No goals set yet`
  String get noGoalsYet {
    return Intl.message(
      'No goals set yet',
      name: 'noGoalsYet',
      desc: '',
      args: [],
    );
  }

  /// `Committee goals and tasks will appear here once added.`
  String get noGoalsYetDescription {
    return Intl.message(
      'Committee goals and tasks will appear here once added.',
      name: 'noGoalsYetDescription',
      desc: '',
      args: [],
    );
  }

  /// `Attendees & guests`
  String get attendeesAndGuests {
    return Intl.message(
      'Attendees & guests',
      name: 'attendeesAndGuests',
      desc: '',
      args: [],
    );
  }

  /// `Attendees`
  String get attendees {
    return Intl.message('Attendees', name: 'attendees', desc: '', args: []);
  }

  /// `Guests`
  String get guests {
    return Intl.message('Guests', name: 'guests', desc: '', args: []);
  }

  /// `Suggested`
  String get suggested {
    return Intl.message('Suggested', name: 'suggested', desc: '', args: []);
  }

  /// `Add comment`
  String get addComment {
    return Intl.message('Add comment', name: 'addComment', desc: '', args: []);
  }

  /// `Your comment`
  String get yourComment {
    return Intl.message(
      'Your comment',
      name: 'yourComment',
      desc: '',
      args: [],
    );
  }

  /// `Write your comment here…`
  String get writeYourComment {
    return Intl.message(
      'Write your comment here…',
      name: 'writeYourComment',
      desc: '',
      args: [],
    );
  }

  /// `Agenda item`
  String get agendaItem {
    return Intl.message('Agenda item', name: 'agendaItem', desc: '', args: []);
  }

  /// `Discussion`
  String get discussion {
    return Intl.message('Discussion', name: 'discussion', desc: '', args: []);
  }

  /// `One comment per item, and it can't be edited after sending.`
  String get commentHint {
    return Intl.message(
      'One comment per item, and it can\'t be edited after sending.',
      name: 'commentHint',
      desc: '',
      args: [],
    );
  }

  /// `Show sub-items ({count})`
  String showSubItems(Object count) {
    return Intl.message(
      'Show sub-items ($count)',
      name: 'showSubItems',
      desc: '',
      args: [count],
    );
  }

  /// `Hide sub-items ({count})`
  String hideSubItems(Object count) {
    return Intl.message(
      'Hide sub-items ($count)',
      name: 'hideSubItems',
      desc: '',
      args: [count],
    );
  }

  /// `{count} awaiting your vote`
  String votesPending(Object count) {
    return Intl.message(
      '$count awaiting your vote',
      name: 'votesPending',
      desc: '',
      args: [count],
    );
  }

  /// `No votes awaiting you`
  String get noVotesPending {
    return Intl.message(
      'No votes awaiting you',
      name: 'noVotesPending',
      desc: '',
      args: [],
    );
  }

  /// `The agenda hasn't been added yet`
  String get noAgendaYet {
    return Intl.message(
      'The agenda hasn\'t been added yet',
      name: 'noAgendaYet',
      desc: '',
      args: [],
    );
  }

  /// `Items will appear here once added, and you can comment on each one.`
  String get noAgendaYetDescription {
    return Intl.message(
      'Items will appear here once added, and you can comment on each one.',
      name: 'noAgendaYetDescription',
      desc: '',
      args: [],
    );
  }

  /// `Suggested guest for`
  String get suggestedFor {
    return Intl.message(
      'Suggested guest for',
      name: 'suggestedFor',
      desc: '',
      args: [],
    );
  }

  /// `Attendance recorded`
  String get attendanceRecorded {
    return Intl.message(
      'Attendance recorded',
      name: 'attendanceRecorded',
      desc: '',
      args: [],
    );
  }

  /// `Attendance not recorded`
  String get attendanceNotRecorded {
    return Intl.message(
      'Attendance not recorded',
      name: 'attendanceNotRecorded',
      desc: '',
      args: [],
    );
  }

  /// `Send suggestion`
  String get sendSuggestion {
    return Intl.message(
      'Send suggestion',
      name: 'sendSuggestion',
      desc: '',
      args: [],
    );
  }

  /// `All fields are required. The guest appears under "Suggested guests" after sending.`
  String get addGuestHint {
    return Intl.message(
      'All fields are required. The guest appears under "Suggested guests" after sending.',
      name: 'addGuestHint',
      desc: '',
      args: [],
    );
  }

  /// `From`
  String get fromLabel {
    return Intl.message('From', name: 'fromLabel', desc: '', args: []);
  }

  /// `To`
  String get toLabel {
    return Intl.message('To', name: 'toLabel', desc: '', args: []);
  }

  /// `{count, plural, =0{No items} =1{1 item} other{{count} items}}`
  String itemsCount(num count) {
    return Intl.plural(
      count,
      zero: 'No items',
      one: '1 item',
      other: '$count items',
      name: 'itemsCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =0{No discussions} =1{1 discussion} other{{count} discussions}}`
  String discussionsCount(num count) {
    return Intl.plural(
      count,
      zero: 'No discussions',
      one: '1 discussion',
      other: '$count discussions',
      name: 'discussionsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Votes`
  String get votesTitle {
    return Intl.message('Votes', name: 'votesTitle', desc: '', args: []);
  }

  /// `Polls`
  String get polls {
    return Intl.message('Polls', name: 'polls', desc: '', args: []);
  }

  /// `Published results`
  String get publishedResults {
    return Intl.message(
      'Published results',
      name: 'publishedResults',
      desc: '',
      args: [],
    );
  }

  /// `Your vote`
  String get yourVote {
    return Intl.message('Your vote', name: 'yourVote', desc: '', args: []);
  }

  /// `Your vote is recorded`
  String get voteRecorded {
    return Intl.message(
      'Your vote is recorded',
      name: 'voteRecorded',
      desc: '',
      args: [],
    );
  }

  /// `Voting ended`
  String get votingEnded {
    return Intl.message(
      'Voting ended',
      name: 'votingEnded',
      desc: '',
      args: [],
    );
  }

  /// `No votes for this meeting`
  String get noVotesForMeeting {
    return Intl.message(
      'No votes for this meeting',
      name: 'noVotesForMeeting',
      desc: '',
      args: [],
    );
  }

  /// `Polls will appear here when opened, and their results once published.`
  String get noVotesForMeetingDescription {
    return Intl.message(
      'Polls will appear here when opened, and their results once published.',
      name: 'noVotesForMeetingDescription',
      desc: '',
      args: [],
    );
  }

  /// `votes`
  String get voteUnit {
    return Intl.message('votes', name: 'voteUnit', desc: '', args: []);
  }

  /// `Change profile photo`
  String get changePhoto {
    return Intl.message(
      'Change profile photo',
      name: 'changePhoto',
      desc: '',
      args: [],
    );
  }

  /// `Basic information`
  String get basicInfo {
    return Intl.message(
      'Basic information',
      name: 'basicInfo',
      desc: '',
      args: [],
    );
  }

  /// `Read only`
  String get readOnly {
    return Intl.message('Read only', name: 'readOnly', desc: '', args: []);
  }

  /// `Yesterday`
  String get yesterday {
    return Intl.message('Yesterday', name: 'yesterday', desc: '', args: []);
  }

  /// `No notifications`
  String get noNotifications {
    return Intl.message(
      'No notifications',
      name: 'noNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Notifications will appear here as they arrive. Pull down to refresh.`
  String get noNotificationsDescription {
    return Intl.message(
      'Notifications will appear here as they arrive. Pull down to refresh.',
      name: 'noNotificationsDescription',
      desc: '',
      args: [],
    );
  }

  /// `Online meeting`
  String get onlineMeeting {
    return Intl.message(
      'Online meeting',
      name: 'onlineMeeting',
      desc: '',
      args: [],
    );
  }

  /// `The meeting is live now`
  String get meetingRunningNow {
    return Intl.message(
      'The meeting is live now',
      name: 'meetingRunningNow',
      desc: '',
      args: [],
    );
  }

  /// `Join`
  String get join {
    return Intl.message('Join', name: 'join', desc: '', args: []);
  }

  /// `Connected`
  String get connected {
    return Intl.message('Connected', name: 'connected', desc: '', args: []);
  }

  /// `Not connected`
  String get notConnected {
    return Intl.message(
      'Not connected',
      name: 'notConnected',
      desc: '',
      args: [],
    );
  }

  /// `Listen only`
  String get listenOnly {
    return Intl.message('Listen only', name: 'listenOnly', desc: '', args: []);
  }

  /// `Suspended`
  String get suspended {
    return Intl.message('Suspended', name: 'suspended', desc: '', args: []);
  }

  /// `Request to speak`
  String get requestToSpeak {
    return Intl.message(
      'Request to speak',
      name: 'requestToSpeak',
      desc: '',
      args: [],
    );
  }

  /// `Request sent to the host`
  String get requestSent {
    return Intl.message(
      'Request sent to the host',
      name: 'requestSent',
      desc: '',
      args: [],
    );
  }

  /// `End call`
  String get endCall {
    return Intl.message('End call', name: 'endCall', desc: '', args: []);
  }

  /// `End the call?`
  String get endCallConfirm {
    return Intl.message(
      'End the call?',
      name: 'endCallConfirm',
      desc: '',
      args: [],
    );
  }

  /// `You will leave the online meeting and stay on the meeting page.`
  String get endCallConfirmDescription {
    return Intl.message(
      'You will leave the online meeting and stay on the meeting page.',
      name: 'endCallConfirmDescription',
      desc: '',
      args: [],
    );
  }

  /// `Started at`
  String get startedAt {
    return Intl.message('Started at', name: 'startedAt', desc: '', args: []);
  }

  /// `Join with audio and video here while the meeting page stays in front of you.`
  String get joinOnlineHint {
    return Intl.message(
      'Join with audio and video here while the meeting page stays in front of you.',
      name: 'joinOnlineHint',
      desc: '',
      args: [],
    );
  }

  /// `Your connection is paused`
  String get connectionSuspendedTitle {
    return Intl.message(
      'Your connection is paused',
      name: 'connectionSuspendedTitle',
      desc: '',
      args: [],
    );
  }

  /// `Collapse`
  String get collapse {
    return Intl.message('Collapse', name: 'collapse', desc: '', args: []);
  }

  /// `Mute microphone`
  String get muteMic {
    return Intl.message('Mute microphone', name: 'muteMic', desc: '', args: []);
  }

  /// `Unmute microphone`
  String get unmuteMic {
    return Intl.message(
      'Unmute microphone',
      name: 'unmuteMic',
      desc: '',
      args: [],
    );
  }

  /// `Turn camera on`
  String get cameraOn {
    return Intl.message('Turn camera on', name: 'cameraOn', desc: '', args: []);
  }

  /// `Turn camera off`
  String get cameraOff {
    return Intl.message(
      'Turn camera off',
      name: 'cameraOff',
      desc: '',
      args: [],
    );
  }

  /// `Share screen`
  String get shareScreen {
    return Intl.message(
      'Share screen',
      name: 'shareScreen',
      desc: '',
      args: [],
    );
  }

  /// `Stop sharing`
  String get stopShare {
    return Intl.message('Stop sharing', name: 'stopShare', desc: '', args: []);
  }

  /// `Full screen`
  String get fullscreen {
    return Intl.message('Full screen', name: 'fullscreen', desc: '', args: []);
  }

  /// `Quick message to the host`
  String get quickMessage {
    return Intl.message(
      'Quick message to the host',
      name: 'quickMessage',
      desc: '',
      args: [],
    );
  }

  /// `You are not signed in`
  String get notLoggedIn {
    return Intl.message(
      'You are not signed in',
      name: 'notLoggedIn',
      desc: '',
      args: [],
    );
  }

  /// `Server error`
  String get serverError {
    return Intl.message(
      'Server error',
      name: 'serverError',
      desc: '',
      args: [],
    );
  }

  /// `Screen sharing`
  String get screenSharingTitle {
    return Intl.message(
      'Screen sharing',
      name: 'screenSharingTitle',
      desc: '',
      args: [],
    );
  }

  /// `MMS is sharing the screen.`
  String get screenSharingText {
    return Intl.message(
      'MMS is sharing the screen.',
      name: 'screenSharingText',
      desc: '',
      args: [],
    );
  }

  /// `Screen sharing isn't supported on mobile web`
  String get screenShareNotSupported {
    return Intl.message(
      'Screen sharing isn\'t supported on mobile web',
      name: 'screenShareNotSupported',
      desc: '',
      args: [],
    );
  }

  /// `I can't hear`
  String get noteCannotHear {
    return Intl.message(
      'I can\'t hear',
      name: 'noteCannotHear',
      desc: '',
      args: [],
    );
  }

  /// `I can't see the screen`
  String get noteCannotSee {
    return Intl.message(
      'I can\'t see the screen',
      name: 'noteCannotSee',
      desc: '',
      args: [],
    );
  }

  /// `I need help`
  String get noteNeedHelp {
    return Intl.message(
      'I need help',
      name: 'noteNeedHelp',
      desc: '',
      args: [],
    );
  }

  /// `Live`
  String get liveConnected {
    return Intl.message('Live', name: 'liveConnected', desc: '', args: []);
  }

  /// `Connecting…`
  String get liveConnecting {
    return Intl.message(
      'Connecting…',
      name: 'liveConnecting',
      desc: '',
      args: [],
    );
  }

  /// `Reconnecting…`
  String get liveReconnecting {
    return Intl.message(
      'Reconnecting…',
      name: 'liveReconnecting',
      desc: '',
      args: [],
    );
  }

  /// `Offline`
  String get liveDisconnected {
    return Intl.message(
      'Offline',
      name: 'liveDisconnected',
      desc: '',
      args: [],
    );
  }

  /// `Live updates are off. Tap to reconnect.`
  String get liveTapToRetry {
    return Intl.message(
      'Live updates are off. Tap to reconnect.',
      name: 'liveTapToRetry',
      desc: '',
      args: [],
    );
  }

  /// `Live updates`
  String get liveUpdates {
    return Intl.message(
      'Live updates',
      name: 'liveUpdates',
      desc: '',
      args: [],
    );
  }

  /// `Agenda updated`
  String get hubAgendaUpdated {
    return Intl.message(
      'Agenda updated',
      name: 'hubAgendaUpdated',
      desc: '',
      args: [],
    );
  }

  /// `“{title}”: {status}`
  String hubAgendaUpdatedBody(Object title, Object status) {
    return Intl.message(
      '“$title”: $status',
      name: 'hubAgendaUpdatedBody',
      desc: '',
      args: [title, status],
    );
  }

  /// `Pending`
  String get agendaStatusPending {
    return Intl.message(
      'Pending',
      name: 'agendaStatusPending',
      desc: '',
      args: [],
    );
  }

  /// `In progress`
  String get agendaStatusActive {
    return Intl.message(
      'In progress',
      name: 'agendaStatusActive',
      desc: '',
      args: [],
    );
  }

  /// `Concluded`
  String get agendaStatusConcluded {
    return Intl.message(
      'Concluded',
      name: 'agendaStatusConcluded',
      desc: '',
      args: [],
    );
  }

  /// `Delayed`
  String get agendaStatusDelayed {
    return Intl.message(
      'Delayed',
      name: 'agendaStatusDelayed',
      desc: '',
      args: [],
    );
  }

  /// `A vote was opened`
  String get hubPollOpened {
    return Intl.message(
      'A vote was opened',
      name: 'hubPollOpened',
      desc: '',
      args: [],
    );
  }

  /// `A vote was closed`
  String get hubPollClosed {
    return Intl.message(
      'A vote was closed',
      name: 'hubPollClosed',
      desc: '',
      args: [],
    );
  }

  /// `A vote was updated`
  String get hubPollUpdated {
    return Intl.message(
      'A vote was updated',
      name: 'hubPollUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Vote results published`
  String get hubPollPublished {
    return Intl.message(
      'Vote results published',
      name: 'hubPollPublished',
      desc: '',
      args: [],
    );
  }

  /// `A decision was published`
  String get hubDecisionPublished {
    return Intl.message(
      'A decision was published',
      name: 'hubDecisionPublished',
      desc: '',
      args: [],
    );
  }

  /// `A discussion was opened`
  String get hubDiscussionOpened {
    return Intl.message(
      'A discussion was opened',
      name: 'hubDiscussionOpened',
      desc: '',
      args: [],
    );
  }

  /// `A discussion was closed`
  String get hubDiscussionClosed {
    return Intl.message(
      'A discussion was closed',
      name: 'hubDiscussionClosed',
      desc: '',
      args: [],
    );
  }

  /// `A discussion was updated`
  String get hubDiscussionUpdated {
    return Intl.message(
      'A discussion was updated',
      name: 'hubDiscussionUpdated',
      desc: '',
      args: [],
    );
  }

  /// `This committee already has a chair.`
  String get errCommitteeAlreadyHasAChair {
    return Intl.message(
      'This committee already has a chair.',
      name: 'errCommitteeAlreadyHasAChair',
      desc: '',
      args: [],
    );
  }

  /// `This committee already has a secretary.`
  String get errCommitteeAlreadyHasASecretary {
    return Intl.message(
      'This committee already has a secretary.',
      name: 'errCommitteeAlreadyHasASecretary',
      desc: '',
      args: [],
    );
  }

  /// `The vote type can't be changed once votes have been cast.`
  String get errYouCanNotChangePollTypeAfterVoting {
    return Intl.message(
      'The vote type can\'t be changed once votes have been cast.',
      name: 'errYouCanNotChangePollTypeAfterVoting',
      desc: '',
      args: [],
    );
  }

  /// `Voting is only possible while the poll is open.`
  String get errPollIsNotOpen {
    return Intl.message(
      'Voting is only possible while the poll is open.',
      name: 'errPollIsNotOpen',
      desc: '',
      args: [],
    );
  }

  /// `This option doesn't belong to this poll.`
  String get errOptionIsNotInPoll {
    return Intl.message(
      'This option doesn\'t belong to this poll.',
      name: 'errOptionIsNotInPoll',
      desc: '',
      args: [],
    );
  }

  /// `A vote has already been recorded for this person on this poll.`
  String get errAlreadyVoted {
    return Intl.message(
      'A vote has already been recorded for this person on this poll.',
      name: 'errAlreadyVoted',
      desc: '',
      args: [],
    );
  }

  /// `The meeting can't move from its current status to that one.`
  String get errMeetingStatusChangeNotAllowed {
    return Intl.message(
      'The meeting can\'t move from its current status to that one.',
      name: 'errMeetingStatusChangeNotAllowed',
      desc: '',
      args: [],
    );
  }

  /// `The hall is booked for another meeting at that time.`
  String get errHallIsBooked {
    return Intl.message(
      'The hall is booked for another meeting at that time.',
      name: 'errHallIsBooked',
      desc: '',
      args: [],
    );
  }

  /// `The hall can't seat all the committee's members.`
  String get errHallCapacityExceeded {
    return Intl.message(
      'The hall can\'t seat all the committee\'s members.',
      name: 'errHallCapacityExceeded',
      desc: '',
      args: [],
    );
  }

  /// `A meeting can't be held on a weekend day.`
  String get errMeetingOnWeekend {
    return Intl.message(
      'A meeting can\'t be held on a weekend day.',
      name: 'errMeetingOnWeekend',
      desc: '',
      args: [],
    );
  }

  /// `A meeting can't be held during a holiday.`
  String get errMeetingOnHoliday {
    return Intl.message(
      'A meeting can\'t be held during a holiday.',
      name: 'errMeetingOnHoliday',
      desc: '',
      args: [],
    );
  }

  /// `The committee is inactive, so it takes no new meetings.`
  String get errCommitteeIsInactive {
    return Intl.message(
      'The committee is inactive, so it takes no new meetings.',
      name: 'errCommitteeIsInactive',
      desc: '',
      args: [],
    );
  }

  /// `Choose Arabic or English for your notifications.`
  String get errNoticeLanguageNotSupported {
    return Intl.message(
      'Choose Arabic or English for your notifications.',
      name: 'errNoticeLanguageNotSupported',
      desc: '',
      args: [],
    );
  }

  /// `Unknown kind of notification.`
  String get errNoticeGroupUnknown {
    return Intl.message(
      'Unknown kind of notification.',
      name: 'errNoticeGroupUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Proposals are closed: the agenda is published or the meeting has started.`
  String get errAgendaRequestsClosed {
    return Intl.message(
      'Proposals are closed: the agenda is published or the meeting has started.',
      name: 'errAgendaRequestsClosed',
      desc: '',
      args: [],
    );
  }

  /// `This proposal has already been answered.`
  String get errAgendaRequestNotPending {
    return Intl.message(
      'This proposal has already been answered.',
      name: 'errAgendaRequestNotPending',
      desc: '',
      args: [],
    );
  }

  /// `Enter a title for the proposal.`
  String get errAgendaRequestTitleRequired {
    return Intl.message(
      'Enter a title for the proposal.',
      name: 'errAgendaRequestTitleRequired',
      desc: '',
      args: [],
    );
  }

  /// `Enter a reason.`
  String get errReasonRequired {
    return Intl.message(
      'Enter a reason.',
      name: 'errReasonRequired',
      desc: '',
      args: [],
    );
  }

  /// `Enter a number of at least 1 (a percentage up to 100).`
  String get errQuorumRuleInvalid {
    return Intl.message(
      'Enter a number of at least 1 (a percentage up to 100).',
      name: 'errQuorumRuleInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Choose a valid majority.`
  String get errVotingRuleInvalid {
    return Intl.message(
      'Choose a valid majority.',
      name: 'errVotingRuleInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Give a reason for objecting or abstaining.`
  String get errVoteReasonRequired {
    return Intl.message(
      'Give a reason for objecting or abstaining.',
      name: 'errVoteReasonRequired',
      desc: '',
      args: [],
    );
  }

  /// `The reason is too long (500 characters at most).`
  String get errVoteReasonTooLong {
    return Intl.message(
      'The reason is too long (500 characters at most).',
      name: 'errVoteReasonTooLong',
      desc: '',
      args: [],
    );
  }

  /// `This voter declared an interest in the item and can't vote on it.`
  String get errInterestDeclared {
    return Intl.message(
      'This voter declared an interest in the item and can\'t vote on it.',
      name: 'errInterestDeclared',
      desc: '',
      args: [],
    );
  }

  /// `An interest in this item is already declared.`
  String get errInterestAlreadyDeclared {
    return Intl.message(
      'An interest in this item is already declared.',
      name: 'errInterestAlreadyDeclared',
      desc: '',
      args: [],
    );
  }

  /// `The note is too long (500 characters at most).`
  String get errInterestNoteTooLong {
    return Intl.message(
      'The note is too long (500 characters at most).',
      name: 'errInterestNoteTooLong',
      desc: '',
      args: [],
    );
  }

  /// `Check-in is open only while the meeting is scheduled or running.`
  String get errCheckInClosed {
    return Intl.message(
      'Check-in is open only while the meeting is scheduled or running.',
      name: 'errCheckInClosed',
      desc: '',
      args: [],
    );
  }

  /// `The code is wrong or has expired. Scan it again.`
  String get errCheckInCodeInvalid {
    return Intl.message(
      'The code is wrong or has expired. Scan it again.',
      name: 'errCheckInCodeInvalid',
      desc: '',
      args: [],
    );
  }

  /// `You aren't invited to this meeting.`
  String get errCheckInNotInvited {
    return Intl.message(
      'You aren\'t invited to this meeting.',
      name: 'errCheckInNotInvited',
      desc: '',
      args: [],
    );
  }

  /// `Too many wrong codes. Try again in a few minutes.`
  String get errCheckInTooManyTries {
    return Intl.message(
      'Too many wrong codes. Try again in a few minutes.',
      name: 'errCheckInTooManyTries',
      desc: '',
      args: [],
    );
  }

  /// `This meeting has no online room.`
  String get errMeetingNotOnline {
    return Intl.message(
      'This meeting has no online room.',
      name: 'errMeetingNotOnline',
      desc: '',
      args: [],
    );
  }

  /// `The earlier decision must be a published decision of the same committee.`
  String get errDecisionLinkInvalid {
    return Intl.message(
      'The earlier decision must be a published decision of the same committee.',
      name: 'errDecisionLinkInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Give a reason for the reservation.`
  String get errReservationReasonRequired {
    return Intl.message(
      'Give a reason for the reservation.',
      name: 'errReservationReasonRequired',
      desc: '',
      args: [],
    );
  }

  /// `The reason can be at most 500 characters.`
  String get errReservationReasonTooLong {
    return Intl.message(
      'The reason can be at most 500 characters.',
      name: 'errReservationReasonTooLong',
      desc: '',
      args: [],
    );
  }

  /// `Give a reason for rejecting the minutes.`
  String get errMinuteRejectionReasonRequired {
    return Intl.message(
      'Give a reason for rejecting the minutes.',
      name: 'errMinuteRejectionReasonRequired',
      desc: '',
      args: [],
    );
  }

  /// `The reason can be at most 500 characters.`
  String get errMinuteReasonTooLong {
    return Intl.message(
      'The reason can be at most 500 characters.',
      name: 'errMinuteReasonTooLong',
      desc: '',
      args: [],
    );
  }

  /// `The deadline for answering has passed.`
  String get errMinuteApprovalClosed {
    return Intl.message(
      'The deadline for answering has passed.',
      name: 'errMinuteApprovalClosed',
      desc: '',
      args: [],
    );
  }

  /// `The chair approves after the other members.`
  String get errMinuteChairApprovesLast {
    return Intl.message(
      'The chair approves after the other members.',
      name: 'errMinuteChairApprovesLast',
      desc: '',
      args: [],
    );
  }

  /// `The minutes can't be confirmed until the approval path is complete.`
  String get errMinuteApprovalsPending {
    return Intl.message(
      'The minutes can\'t be confirmed until the approval path is complete.',
      name: 'errMinuteApprovalsPending',
      desc: '',
      args: [],
    );
  }

  /// `The minutes are already confirmed.`
  String get errMinuteAlreadyFinal {
    return Intl.message(
      'The minutes are already confirmed.',
      name: 'errMinuteAlreadyFinal',
      desc: '',
      args: [],
    );
  }

  /// `Enter a title.`
  String get errCirculationTitleRequired {
    return Intl.message(
      'Enter a title.',
      name: 'errCirculationTitleRequired',
      desc: '',
      args: [],
    );
  }

  /// `The title can be at most 300 characters.`
  String get errCirculationTitleTooLong {
    return Intl.message(
      'The title can be at most 300 characters.',
      name: 'errCirculationTitleTooLong',
      desc: '',
      args: [],
    );
  }

  /// `Enter the decision text.`
  String get errCirculationStatementRequired {
    return Intl.message(
      'Enter the decision text.',
      name: 'errCirculationStatementRequired',
      desc: '',
      args: [],
    );
  }

  /// `The deadline must be in the future.`
  String get errCirculationDeadlinePast {
    return Intl.message(
      'The deadline must be in the future.',
      name: 'errCirculationDeadlinePast',
      desc: '',
      args: [],
    );
  }

  /// `Only a draft can be changed, deleted or sent for votes.`
  String get errCirculationNotDraft {
    return Intl.message(
      'Only a draft can be changed, deleted or sent for votes.',
      name: 'errCirculationNotDraft',
      desc: '',
      args: [],
    );
  }

  /// `Voting on this decision is closed.`
  String get errCirculationNotOpen {
    return Intl.message(
      'Voting on this decision is closed.',
      name: 'errCirculationNotOpen',
      desc: '',
      args: [],
    );
  }

  /// `The committee has no members to vote.`
  String get errCirculationNoVoters {
    return Intl.message(
      'The committee has no members to vote.',
      name: 'errCirculationNoVoters',
      desc: '',
      args: [],
    );
  }

  /// `Choose approve, reject or abstain.`
  String get errCirculationChoiceInvalid {
    return Intl.message(
      'Choose approve, reject or abstain.',
      name: 'errCirculationChoiceInvalid',
      desc: '',
      args: [],
    );
  }

  /// `The reason can be at most 500 characters.`
  String get errCirculationReasonTooLong {
    return Intl.message(
      'The reason can be at most 500 characters.',
      name: 'errCirculationReasonTooLong',
      desc: '',
      args: [],
    );
  }

  /// `Each limit must be a whole number from 1 (warning from 0).`
  String get errComplianceRuleInvalid {
    return Intl.message(
      'Each limit must be a whole number from 1 (warning from 0).',
      name: 'errComplianceRuleInvalid',
      desc: '',
      args: [],
    );
  }

  /// `The decision must belong to the same committee as the task.`
  String get errTaskDecisionInvalid {
    return Intl.message(
      'The decision must belong to the same committee as the task.',
      name: 'errTaskDecisionInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Pick tasks assigned to this member, and another member of the committee to move them to.`
  String get errTaskReassignInvalid {
    return Intl.message(
      'Pick tasks assigned to this member, and another member of the committee to move them to.',
      name: 'errTaskReassignInvalid',
      desc: '',
      args: [],
    );
  }

  /// `The year must be between 1900 and 3000.`
  String get errReportYearInvalid {
    return Intl.message(
      'The year must be between 1900 and 3000.',
      name: 'errReportYearInvalid',
      desc: '',
      args: [],
    );
  }

  /// `This account is deactivated. Contact the system administrator.`
  String get errUserSuspended {
    return Intl.message(
      'This account is deactivated. Contact the system administrator.',
      name: 'errUserSuspended',
      desc: '',
      args: [],
    );
  }

  /// `This person can't be deactivated or reactivated now (it may be your own account, or already in that state).`
  String get errPartySuspendInvalid {
    return Intl.message(
      'This person can\'t be deactivated or reactivated now (it may be your own account, or already in that state).',
      name: 'errPartySuspendInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Check the dates: a term can't end before it starts, and a temporary committee needs an end date.`
  String get errLifecycleInvalid {
    return Intl.message(
      'Check the dates: a term can\'t end before it starts, and a temporary committee needs an end date.',
      name: 'errLifecycleInvalid',
      desc: '',
      args: [],
    );
  }

  /// `This delegation isn't possible: check the role, the member, the dates (up to a year, ending in the future), the scopes, and that it doesn't overlap another.`
  String get errDelegationInvalid {
    return Intl.message(
      'This delegation isn\'t possible: check the role, the member, the dates (up to a year, ending in the future), the scopes, and that it doesn\'t overlap another.',
      name: 'errDelegationInvalid',
      desc: '',
      args: [],
    );
  }

  /// `This committee can't be placed there: it would be under itself, or the structure would be deeper than 5 levels.`
  String get errSubcommitteeInvalid {
    return Intl.message(
      'This committee can\'t be placed there: it would be under itself, or the structure would be deeper than 5 levels.',
      name: 'errSubcommitteeInvalid',
      desc: '',
      args: [],
    );
  }

  /// `The recommendation can't be saved: the committee has no parent or is inactive, the text is missing or too long, or it was already answered.`
  String get errRecommendationInvalid {
    return Intl.message(
      'The recommendation can\'t be saved: the committee has no parent or is inactive, the text is missing or too long, or it was already answered.',
      name: 'errRecommendationInvalid',
      desc: '',
      args: [],
    );
  }

  /// `The template can't be saved: 1 to 12 meetings ahead, at most 30 items, each with a title up to 500 characters and up to 600 minutes.`
  String get errPeriodicTemplateInvalid {
    return Intl.message(
      'The template can\'t be saved: 1 to 12 meetings ahead, at most 30 items, each with a title up to 500 characters and up to 600 minutes.',
      name: 'errPeriodicTemplateInvalid',
      desc: '',
      args: [],
    );
  }

  /// `The request can't be saved: the meeting has no hall or is over, the equipment or quantity is wrong, details are missing or too long, or the request is already closed.`
  String get errHallServiceInvalid {
    return Intl.message(
      'The request can\'t be saved: the meeting has no hall or is over, the equipment or quantity is wrong, details are missing or too long, or the request is already closed.',
      name: 'errHallServiceInvalid',
      desc: '',
      args: [],
    );
  }

  /// `This can't be done now: the meeting isn't in progress, the item belongs to another meeting, or the length is outside 1 second to 8 hours.`
  String get errLiveInvalid {
    return Intl.message(
      'This can\'t be done now: the meeting isn\'t in progress, the item belongs to another meeting, or the length is outside 1 second to 8 hours.',
      name: 'errLiveInvalid',
      desc: '',
      args: [],
    );
  }

  /// `This step on the speaker queue doesn't apply now (the meeting isn't in progress, you have already asked, nobody is waiting, or the limit is over an hour).`
  String get errSpeakerInvalid {
    return Intl.message(
      'This step on the speaker queue doesn\'t apply now (the meeting isn\'t in progress, you have already asked, nobody is waiting, or the limit is over an hour).',
      name: 'errSpeakerInvalid',
      desc: '',
      args: [],
    );
  }

  /// `You don't have permission to do this.`
  String get errYouDoNotHavePermission {
    return Intl.message(
      'You don\'t have permission to do this.',
      name: 'errYouDoNotHavePermission',
      desc: '',
      args: [],
    );
  }

  /// `You aren't authorized to do this.`
  String get errUnauthorizedUser {
    return Intl.message(
      'You aren\'t authorized to do this.',
      name: 'errUnauthorizedUser',
      desc: '',
      args: [],
    );
  }

  /// `The item wasn't found.`
  String get errNotFound {
    return Intl.message(
      'The item wasn\'t found.',
      name: 'errNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Some of the data isn't valid.`
  String get errValidationError {
    return Intl.message(
      'Some of the data isn\'t valid.',
      name: 'errValidationError',
      desc: '',
      args: [],
    );
  }

  /// `In person`
  String get meetingModeInPerson {
    return Intl.message(
      'In person',
      name: 'meetingModeInPerson',
      desc: '',
      args: [],
    );
  }

  /// `Online`
  String get meetingModeOnline {
    return Intl.message(
      'Online',
      name: 'meetingModeOnline',
      desc: '',
      args: [],
    );
  }

  /// `Hybrid (in person and online)`
  String get meetingModeHybrid {
    return Intl.message(
      'Hybrid (in person and online)',
      name: 'meetingModeHybrid',
      desc: '',
      args: [],
    );
  }

  /// `Hijri`
  String get hijriDate {
    return Intl.message('Hijri', name: 'hijriDate', desc: '', args: []);
  }

  /// `Reason`
  String get voteReason {
    return Intl.message('Reason', name: 'voteReason', desc: '', args: []);
  }

  /// `Why do you object or abstain?`
  String get voteReasonHint {
    return Intl.message(
      'Why do you object or abstain?',
      name: 'voteReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `Passed`
  String get pollOutcomePassed {
    return Intl.message(
      'Passed',
      name: 'pollOutcomePassed',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get pollOutcomeRejected {
    return Intl.message(
      'Rejected',
      name: 'pollOutcomeRejected',
      desc: '',
      args: [],
    );
  }

  /// `Tied`
  String get pollOutcomeTied {
    return Intl.message('Tied', name: 'pollOutcomeTied', desc: '', args: []);
  }

  /// `decided by the chair`
  String get decidedByChair {
    return Intl.message(
      'decided by the chair',
      name: 'decidedByChair',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw`
  String get withdraw {
    return Intl.message('Withdraw', name: 'withdraw', desc: '', args: []);
  }

  /// `Withdraw this guest suggestion?`
  String get withdrawSuggestionConfirm {
    return Intl.message(
      'Withdraw this guest suggestion?',
      name: 'withdrawSuggestionConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Live now`
  String get liveNow {
    return Intl.message('Live now', name: 'liveNow', desc: '', args: []);
  }

  /// `Quorum met: {present} of {required}`
  String quorumMet(Object present, Object required) {
    return Intl.message(
      'Quorum met: $present of $required',
      name: 'quorumMet',
      desc: '',
      args: [present, required],
    );
  }

  /// `No quorum: {present} of {required}`
  String quorumNotMet(Object present, Object required) {
    return Intl.message(
      'No quorum: $present of $required',
      name: 'quorumNotMet',
      desc: '',
      args: [present, required],
    );
  }

  /// `No agenda item on screen`
  String get liveNoItem {
    return Intl.message(
      'No agenda item on screen',
      name: 'liveNoItem',
      desc: '',
      args: [],
    );
  }

  /// `On screen`
  String get liveCurrentItem {
    return Intl.message(
      'On screen',
      name: 'liveCurrentItem',
      desc: '',
      args: [],
    );
  }

  /// `Paused`
  String get livePaused {
    return Intl.message('Paused', name: 'livePaused', desc: '', args: []);
  }

  /// `Nobody has the floor`
  String get liveNobodySpeaking {
    return Intl.message(
      'Nobody has the floor',
      name: 'liveNobodySpeaking',
      desc: '',
      args: [],
    );
  }

  /// `Speaking`
  String get liveSpeaking {
    return Intl.message('Speaking', name: 'liveSpeaking', desc: '', args: []);
  }

  /// `Waiting ({count})`
  String liveQueue(Object count) {
    return Intl.message(
      'Waiting ($count)',
      name: 'liveQueue',
      desc: '',
      args: [count],
    );
  }

  /// `Point of order`
  String get pointOfOrder {
    return Intl.message(
      'Point of order',
      name: 'pointOfOrder',
      desc: '',
      args: [],
    );
  }

  /// `You have the floor`
  String get liveYourTurn {
    return Intl.message(
      'You have the floor',
      name: 'liveYourTurn',
      desc: '',
      args: [],
    );
  }

  /// `You are number {place} in the queue`
  String liveYourPlace(Object place) {
    return Intl.message(
      'You are number $place in the queue',
      name: 'liveYourPlace',
      desc: '',
      args: [place],
    );
  }

  /// `Your request was sent`
  String get liveRequestSent {
    return Intl.message(
      'Your request was sent',
      name: 'liveRequestSent',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw`
  String get liveWithdraw {
    return Intl.message('Withdraw', name: 'liveWithdraw', desc: '', args: []);
  }

  /// `Ask to speak`
  String get liveAskToSpeak {
    return Intl.message(
      'Ask to speak',
      name: 'liveAskToSpeak',
      desc: '',
      args: [],
    );
  }

  /// `Check in`
  String get checkIn {
    return Intl.message('Check in', name: 'checkIn', desc: '', args: []);
  }

  /// `Point the camera at the QR code at the hall door.`
  String get checkInScanHint {
    return Intl.message(
      'Point the camera at the QR code at the hall door.',
      name: 'checkInScanHint',
      desc: '',
      args: [],
    );
  }

  /// `Type the six-digit code shown under the QR`
  String get checkInTypeCode {
    return Intl.message(
      'Type the six-digit code shown under the QR',
      name: 'checkInTypeCode',
      desc: '',
      args: [],
    );
  }

  /// `This code is for another meeting.`
  String get checkInOtherMeeting {
    return Intl.message(
      'This code is for another meeting.',
      name: 'checkInOtherMeeting',
      desc: '',
      args: [],
    );
  }

  /// `Allow camera access in the settings to scan, or type the code below.`
  String get cameraPermissionDenied {
    return Intl.message(
      'Allow camera access in the settings to scan, or type the code below.',
      name: 'cameraPermissionDenied',
      desc: '',
      args: [],
    );
  }

  /// `The camera isn't available. Type the code below.`
  String get cameraUnavailable {
    return Intl.message(
      'The camera isn\'t available. Type the code below.',
      name: 'cameraUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `You're checked in`
  String get checkInDone {
    return Intl.message(
      'You\'re checked in',
      name: 'checkInDone',
      desc: '',
      args: [],
    );
  }

  /// `You were already checked in`
  String get checkInAlready {
    return Intl.message(
      'You were already checked in',
      name: 'checkInAlready',
      desc: '',
      args: [],
    );
  }

  /// `at`
  String get checkInAt {
    return Intl.message('at', name: 'checkInAt', desc: '', args: []);
  }

  /// `in the hall`
  String get checkInInHall {
    return Intl.message(
      'in the hall',
      name: 'checkInInHall',
      desc: '',
      args: [],
    );
  }

  /// `online`
  String get checkInOnline {
    return Intl.message('online', name: 'checkInOnline', desc: '', args: []);
  }

  /// `Record your arrival with the QR code at the hall door.`
  String get checkInCardHint {
    return Intl.message(
      'Record your arrival with the QR code at the hall door.',
      name: 'checkInCardHint',
      desc: '',
      args: [],
    );
  }

  /// `Checked in at`
  String get checkedInAt {
    return Intl.message(
      'Checked in at',
      name: 'checkedInAt',
      desc: '',
      args: [],
    );
  }

  /// `Hall check-in`
  String get checkInCardTitle {
    return Intl.message(
      'Hall check-in',
      name: 'checkInCardTitle',
      desc: '',
      args: [],
    );
  }

  /// `Scan the code`
  String get checkInScanButton {
    return Intl.message(
      'Scan the code',
      name: 'checkInScanButton',
      desc: '',
      args: [],
    );
  }

  /// `or`
  String get or {
    return Intl.message('or', name: 'or', desc: '', args: []);
  }

  /// `Declare an interest`
  String get declareInterest {
    return Intl.message(
      'Declare an interest',
      name: 'declareInterest',
      desc: '',
      args: [],
    );
  }

  /// `Declare`
  String get declare {
    return Intl.message('Declare', name: 'declare', desc: '', args: []);
  }

  /// `You will be left out of this item's quorum and majority, and you may not be able to vote on its polls.`
  String get declareInterestHint {
    return Intl.message(
      'You will be left out of this item\'s quorum and majority, and you may not be able to vote on its polls.',
      name: 'declareInterestHint',
      desc: '',
      args: [],
    );
  }

  /// `Note (optional)`
  String get interestNoteOptional {
    return Intl.message(
      'Note (optional)',
      name: 'interestNoteOptional',
      desc: '',
      args: [],
    );
  }

  /// `Briefly describe the interest`
  String get interestNoteHint {
    return Intl.message(
      'Briefly describe the interest',
      name: 'interestNoteHint',
      desc: '',
      args: [],
    );
  }

  /// `You declared an interest in this item`
  String get interestDeclared {
    return Intl.message(
      'You declared an interest in this item',
      name: 'interestDeclared',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw disclosure`
  String get withdrawInterest {
    return Intl.message(
      'Withdraw disclosure',
      name: 'withdrawInterest',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw your disclosure?`
  String get withdrawInterestTitle {
    return Intl.message(
      'Withdraw your disclosure?',
      name: 'withdrawInterestTitle',
      desc: '',
      args: [],
    );
  }

  /// `You will count again in this item's quorum and voting.`
  String get withdrawInterestDescription {
    return Intl.message(
      'You will count again in this item\'s quorum and voting.',
      name: 'withdrawInterestDescription',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get agendaRequestPending {
    return Intl.message(
      'Pending',
      name: 'agendaRequestPending',
      desc: '',
      args: [],
    );
  }

  /// `Accepted`
  String get agendaRequestAccepted {
    return Intl.message(
      'Accepted',
      name: 'agendaRequestAccepted',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get agendaRequestRejected {
    return Intl.message(
      'Rejected',
      name: 'agendaRequestRejected',
      desc: '',
      args: [],
    );
  }

  /// `Closed`
  String get agendaRequestClosed {
    return Intl.message(
      'Closed',
      name: 'agendaRequestClosed',
      desc: '',
      args: [],
    );
  }

  /// `Agenda proposals`
  String get agendaProposals {
    return Intl.message(
      'Agenda proposals',
      name: 'agendaProposals',
      desc: '',
      args: [],
    );
  }

  /// `Suggest an item before the agenda is published.`
  String get agendaProposalsHint {
    return Intl.message(
      'Suggest an item before the agenda is published.',
      name: 'agendaProposalsHint',
      desc: '',
      args: [],
    );
  }

  /// `Proposals are closed for this meeting.`
  String get agendaProposalsClosed {
    return Intl.message(
      'Proposals are closed for this meeting.',
      name: 'agendaProposalsClosed',
      desc: '',
      args: [],
    );
  }

  /// `Propose an item`
  String get proposeItem {
    return Intl.message(
      'Propose an item',
      name: 'proposeItem',
      desc: '',
      args: [],
    );
  }

  /// `The secretary reviews it and may add it to the agenda.`
  String get proposeItemHint {
    return Intl.message(
      'The secretary reviews it and may add it to the agenda.',
      name: 'proposeItemHint',
      desc: '',
      args: [],
    );
  }

  /// `My proposals ({count})`
  String myProposals(Object count) {
    return Intl.message(
      'My proposals ($count)',
      name: 'myProposals',
      desc: '',
      args: [count],
    );
  }

  /// `Withdraw`
  String get withdrawProposal {
    return Intl.message(
      'Withdraw',
      name: 'withdrawProposal',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw this proposal?`
  String get withdrawProposalTitle {
    return Intl.message(
      'Withdraw this proposal?',
      name: 'withdrawProposalTitle',
      desc: '',
      args: [],
    );
  }

  /// `Reason`
  String get rejectionReason {
    return Intl.message('Reason', name: 'rejectionReason', desc: '', args: []);
  }

  /// `Item title`
  String get proposalTitle {
    return Intl.message(
      'Item title',
      name: 'proposalTitle',
      desc: '',
      args: [],
    );
  }

  /// `What should be discussed?`
  String get proposalTitleHint {
    return Intl.message(
      'What should be discussed?',
      name: 'proposalTitleHint',
      desc: '',
      args: [],
    );
  }

  /// `Details (optional)`
  String get proposalNoteOptional {
    return Intl.message(
      'Details (optional)',
      name: 'proposalNoteOptional',
      desc: '',
      args: [],
    );
  }

  /// `Background, why it matters…`
  String get proposalNoteHint {
    return Intl.message(
      'Background, why it matters…',
      name: 'proposalNoteHint',
      desc: '',
      args: [],
    );
  }

  /// `Attach a file (optional)`
  String get attachFileOptional {
    return Intl.message(
      'Attach a file (optional)',
      name: 'attachFileOptional',
      desc: '',
      args: [],
    );
  }

  /// `Up to 10 MB`
  String get attachmentLimit {
    return Intl.message(
      'Up to 10 MB',
      name: 'attachmentLimit',
      desc: '',
      args: [],
    );
  }

  /// `The file is larger than 10 MB.`
  String get attachmentTooLarge {
    return Intl.message(
      'The file is larger than 10 MB.',
      name: 'attachmentTooLarge',
      desc: '',
      args: [],
    );
  }

  /// `Remove the file`
  String get removeAttachment {
    return Intl.message(
      'Remove the file',
      name: 'removeAttachment',
      desc: '',
      args: [],
    );
  }

  /// `Send proposal`
  String get sendProposal {
    return Intl.message(
      'Send proposal',
      name: 'sendProposal',
      desc: '',
      args: [],
    );
  }

  /// `Your proposal was sent`
  String get proposalSent {
    return Intl.message(
      'Your proposal was sent',
      name: 'proposalSent',
      desc: '',
      args: [],
    );
  }

  /// `Draft`
  String get circulationDraft {
    return Intl.message('Draft', name: 'circulationDraft', desc: '', args: []);
  }

  /// `Open`
  String get circulationOpen {
    return Intl.message('Open', name: 'circulationOpen', desc: '', args: []);
  }

  /// `Closed`
  String get circulationClosed {
    return Intl.message(
      'Closed',
      name: 'circulationClosed',
      desc: '',
      args: [],
    );
  }

  /// `Withdrawn`
  String get circulationWithdrawn {
    return Intl.message(
      'Withdrawn',
      name: 'circulationWithdrawn',
      desc: '',
      args: [],
    );
  }

  /// `Approve`
  String get circulationApprove {
    return Intl.message(
      'Approve',
      name: 'circulationApprove',
      desc: '',
      args: [],
    );
  }

  /// `Reject`
  String get circulationReject {
    return Intl.message(
      'Reject',
      name: 'circulationReject',
      desc: '',
      args: [],
    );
  }

  /// `Abstain`
  String get circulationAbstain {
    return Intl.message(
      'Abstain',
      name: 'circulationAbstain',
      desc: '',
      args: [],
    );
  }

  /// `Approved`
  String get circulationApproved {
    return Intl.message(
      'Approved',
      name: 'circulationApproved',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get circulationRejected {
    return Intl.message(
      'Rejected',
      name: 'circulationRejected',
      desc: '',
      args: [],
    );
  }

  /// `Decisions by circulation`
  String get circulations {
    return Intl.message(
      'Decisions by circulation',
      name: 'circulations',
      desc: '',
      args: [],
    );
  }

  /// `Vote on decisions without a meeting`
  String get circulationsSubtitle {
    return Intl.message(
      'Vote on decisions without a meeting',
      name: 'circulationsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `{count} awaiting your vote`
  String circulationsAwaiting(Object count) {
    return Intl.message(
      '$count awaiting your vote',
      name: 'circulationsAwaiting',
      desc: '',
      args: [count],
    );
  }

  /// `Decision by circulation`
  String get circulation {
    return Intl.message(
      'Decision by circulation',
      name: 'circulation',
      desc: '',
      args: [],
    );
  }

  /// `No decisions by circulation`
  String get noCirculations {
    return Intl.message(
      'No decisions by circulation',
      name: 'noCirculations',
      desc: '',
      args: [],
    );
  }

  /// `Decisions the secretary sends for votes will appear here.`
  String get noCirculationsDescription {
    return Intl.message(
      'Decisions the secretary sends for votes will appear here.',
      name: 'noCirculationsDescription',
      desc: '',
      args: [],
    );
  }

  /// `This decision couldn't be loaded`
  String get circulationNotFound {
    return Intl.message(
      'This decision couldn\'t be loaded',
      name: 'circulationNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Closes in {days}d {hours}h`
  String closesInDaysHours(Object days, Object hours) {
    return Intl.message(
      'Closes in ${days}d ${hours}h',
      name: 'closesInDaysHours',
      desc: '',
      args: [days, hours],
    );
  }

  /// `Closes in {hours}h {minutes}m`
  String closesInHoursMinutes(Object hours, Object minutes) {
    return Intl.message(
      'Closes in ${hours}h ${minutes}m',
      name: 'closesInHoursMinutes',
      desc: '',
      args: [hours, minutes],
    );
  }

  /// `Closes in {minutes}m`
  String closesInMinutes(Object minutes) {
    return Intl.message(
      'Closes in ${minutes}m',
      name: 'closesInMinutes',
      desc: '',
      args: [minutes],
    );
  }

  /// `Deadline passed`
  String get deadlinePassed {
    return Intl.message(
      'Deadline passed',
      name: 'deadlinePassed',
      desc: '',
      args: [],
    );
  }

  /// `No deadline`
  String get noDeadline {
    return Intl.message('No deadline', name: 'noDeadline', desc: '', args: []);
  }

  /// `Deadline`
  String get deadline {
    return Intl.message('Deadline', name: 'deadline', desc: '', args: []);
  }

  /// `Closed`
  String get closedAt {
    return Intl.message('Closed', name: 'closedAt', desc: '', args: []);
  }

  /// `{voted} of {total} voted`
  String votesCount(Object voted, Object total) {
    return Intl.message(
      '$voted of $total voted',
      name: 'votesCount',
      desc: '',
      args: [voted, total],
    );
  }

  /// `Awaiting your vote`
  String get awaitingYourVote {
    return Intl.message(
      'Awaiting your vote',
      name: 'awaitingYourVote',
      desc: '',
      args: [],
    );
  }

  /// `Your vote: {choice}`
  String yourVoteIs(Object choice) {
    return Intl.message(
      'Your vote: $choice',
      name: 'yourVoteIs',
      desc: '',
      args: [choice],
    );
  }

  /// `Approval`
  String get approvalWeight {
    return Intl.message('Approval', name: 'approvalWeight', desc: '', args: []);
  }

  /// `Approved when approvals pass half of all voters' weight. Abstaining and not voting count against.`
  String get approvalNeedsHalf {
    return Intl.message(
      'Approved when approvals pass half of all voters\' weight. Abstaining and not voting count against.',
      name: 'approvalNeedsHalf',
      desc: '',
      args: [],
    );
  }

  /// `Not voted`
  String get notVotedYet {
    return Intl.message('Not voted', name: 'notVotedYet', desc: '', args: []);
  }

  /// `Not voted yet ({count})`
  String notVotedYetCount(Object count) {
    return Intl.message(
      'Not voted yet ($count)',
      name: 'notVotedYetCount',
      desc: '',
      args: [count],
    );
  }

  /// `Result`
  String get circulationResult {
    return Intl.message(
      'Result',
      name: 'circulationResult',
      desc: '',
      args: [],
    );
  }

  /// `Tally so far`
  String get tallySoFar {
    return Intl.message('Tally so far', name: 'tallySoFar', desc: '', args: []);
  }

  /// `Decision text`
  String get decisionText {
    return Intl.message(
      'Decision text',
      name: 'decisionText',
      desc: '',
      args: [],
    );
  }

  /// `Attachment`
  String get attachment {
    return Intl.message('Attachment', name: 'attachment', desc: '', args: []);
  }

  /// `You voted {choice}. You can change it until it closes.`
  String youVotedCanChange(Object choice) {
    return Intl.message(
      'You voted $choice. You can change it until it closes.',
      name: 'youVotedCanChange',
      desc: '',
      args: [choice],
    );
  }

  /// `Reason (optional)`
  String get reasonOptional {
    return Intl.message(
      'Reason (optional)',
      name: 'reasonOptional',
      desc: '',
      args: [],
    );
  }

  /// `Add a short reason for your vote`
  String get circulationReasonHint {
    return Intl.message(
      'Add a short reason for your vote',
      name: 'circulationReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `Submit vote`
  String get submitVote {
    return Intl.message('Submit vote', name: 'submitVote', desc: '', args: []);
  }

  /// `Change vote`
  String get changeVote {
    return Intl.message('Change vote', name: 'changeVote', desc: '', args: []);
  }

  /// `Your vote was saved`
  String get circulationVoteSaved {
    return Intl.message(
      'Your vote was saved',
      name: 'circulationVoteSaved',
      desc: '',
      args: [],
    );
  }

  /// `You are not a voter on this decision.`
  String get notACirculationVoter {
    return Intl.message(
      'You are not a voter on this decision.',
      name: 'notACirculationVoter',
      desc: '',
      args: [],
    );
  }

  /// `The deadline has passed; voting is closed.`
  String get circulationVotingClosed {
    return Intl.message(
      'The deadline has passed; voting is closed.',
      name: 'circulationVotingClosed',
      desc: '',
      args: [],
    );
  }

  /// `Votes ({count})`
  String circulationVotes(Object count) {
    return Intl.message(
      'Votes ($count)',
      name: 'circulationVotes',
      desc: '',
      args: [count],
    );
  }

  /// `Try again`
  String get retry {
    return Intl.message('Try again', name: 'retry', desc: '', args: []);
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `Quorum`
  String get quorumTitle {
    return Intl.message('Quorum', name: 'quorumTitle', desc: '', args: []);
  }

  /// `Met`
  String get quorumStatusMet {
    return Intl.message('Met', name: 'quorumStatusMet', desc: '', args: []);
  }

  /// `Not met`
  String get quorumStatusNotMet {
    return Intl.message(
      'Not met',
      name: 'quorumStatusNotMet',
      desc: '',
      args: [],
    );
  }

  /// `{present} present of {required} required`
  String quorumPresentOfRequired(Object present, Object required) {
    return Intl.message(
      '$present present of $required required',
      name: 'quorumPresentOfRequired',
      desc: '',
      args: [present, required],
    );
  }

  /// `{hall} in the hall · {remote} remote`
  String quorumSplit(Object hall, Object remote) {
    return Intl.message(
      '$hall in the hall · $remote remote',
      name: 'quorumSplit',
      desc: '',
      args: [hall, remote],
    );
  }

  /// `Includes {count} by proxy`
  String quorumProxies(Object count) {
    return Intl.message(
      'Includes $count by proxy',
      name: 'quorumProxies',
      desc: '',
      args: [count],
    );
  }

  /// `The chair has to attend for the quorum to count.`
  String get quorumChairRequired {
    return Intl.message(
      'The chair has to attend for the quorum to count.',
      name: 'quorumChairRequired',
      desc: '',
      args: [],
    );
  }

  /// `Recorded when the meeting started, at {time}`
  String quorumRecordedAt(Object time) {
    return Intl.message(
      'Recorded when the meeting started, at $time',
      name: 'quorumRecordedAt',
      desc: '',
      args: [time],
    );
  }

  /// `Needs {value} members`
  String quorumRuleCount(Object value) {
    return Intl.message(
      'Needs $value members',
      name: 'quorumRuleCount',
      desc: '',
      args: [value],
    );
  }

  /// `Needs {value}% of {base} members`
  String quorumRulePercent(Object value, Object base) {
    return Intl.message(
      'Needs $value% of $base members',
      name: 'quorumRulePercent',
      desc: '',
      args: [value, base],
    );
  }

  /// `Controls`
  String get liveControls {
    return Intl.message('Controls', name: 'liveControls', desc: '', args: []);
  }

  /// `Start`
  String get liveStart {
    return Intl.message('Start', name: 'liveStart', desc: '', args: []);
  }

  /// `Pause`
  String get livePause {
    return Intl.message('Pause', name: 'livePause', desc: '', args: []);
  }

  /// `Reset`
  String get liveReset {
    return Intl.message('Reset', name: 'liveReset', desc: '', args: []);
  }

  /// `Reset this item's timer?`
  String get liveResetTitle {
    return Intl.message(
      'Reset this item\'s timer?',
      name: 'liveResetTitle',
      desc: '',
      args: [],
    );
  }

  /// `The time spent so far will be cleared.`
  String get liveResetDescription {
    return Intl.message(
      'The time spent so far will be cleared.',
      name: 'liveResetDescription',
      desc: '',
      args: [],
    );
  }

  /// `Take off a minute`
  String get liveMinusMinute {
    return Intl.message(
      'Take off a minute',
      name: 'liveMinusMinute',
      desc: '',
      args: [],
    );
  }

  /// `Add a minute`
  String get livePlusMinute {
    return Intl.message(
      'Add a minute',
      name: 'livePlusMinute',
      desc: '',
      args: [],
    );
  }

  /// `Change item`
  String get liveChangeItem {
    return Intl.message(
      'Change item',
      name: 'liveChangeItem',
      desc: '',
      args: [],
    );
  }

  /// `Put an item on screen`
  String get livePickItem {
    return Intl.message(
      'Put an item on screen',
      name: 'livePickItem',
      desc: '',
      args: [],
    );
  }

  /// `Item on screen`
  String get livePickItemTitle {
    return Intl.message(
      'Item on screen',
      name: 'livePickItemTitle',
      desc: '',
      args: [],
    );
  }

  /// `Clear the screen`
  String get liveClearScreen {
    return Intl.message(
      'Clear the screen',
      name: 'liveClearScreen',
      desc: '',
      args: [],
    );
  }

  /// `Next speaker`
  String get liveNextSpeaker {
    return Intl.message(
      'Next speaker',
      name: 'liveNextSpeaker',
      desc: '',
      args: [],
    );
  }

  /// `End turn`
  String get liveEndSpeaker {
    return Intl.message('End turn', name: 'liveEndSpeaker', desc: '', args: []);
  }

  /// `Give the floor`
  String get liveGiveFloor {
    return Intl.message(
      'Give the floor',
      name: 'liveGiveFloor',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get liveSkip {
    return Intl.message('Skip', name: 'liveSkip', desc: '', args: []);
  }

  /// `Time per speaker: {time}`
  String liveSpeakerLimit(Object time) {
    return Intl.message(
      'Time per speaker: $time',
      name: 'liveSpeakerLimit',
      desc: '',
      args: [time],
    );
  }

  /// `Time per speaker`
  String get liveSpeakerLimitTitle {
    return Intl.message(
      'Time per speaker',
      name: 'liveSpeakerLimitTitle',
      desc: '',
      args: [],
    );
  }

  /// `Applies to the next speakers.`
  String get liveSpeakerLimitHint {
    return Intl.message(
      'Applies to the next speakers.',
      name: 'liveSpeakerLimitHint',
      desc: '',
      args: [],
    );
  }

  /// `No limit`
  String get liveNoLimit {
    return Intl.message('No limit', name: 'liveNoLimit', desc: '', args: []);
  }

  /// `{count} min`
  String liveMinutes(Object count) {
    return Intl.message(
      '$count min',
      name: 'liveMinutes',
      desc: '',
      args: [count],
    );
  }

  /// `Hall QR`
  String get checkInCodeTitle {
    return Intl.message(
      'Hall QR',
      name: 'checkInCodeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Attendees scan this code with the app to check in.`
  String get checkInCodeHint {
    return Intl.message(
      'Attendees scan this code with the app to check in.',
      name: 'checkInCodeHint',
      desc: '',
      args: [],
    );
  }

  /// `New code in {seconds} s`
  String checkInCodeNext(Object seconds) {
    return Intl.message(
      'New code in $seconds s',
      name: 'checkInCodeNext',
      desc: '',
      args: [seconds],
    );
  }

  /// `The code isn't available`
  String get checkInCodeUnavailable {
    return Intl.message(
      'The code isn\'t available',
      name: 'checkInCodeUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Show the hall QR`
  String get checkInCodeShow {
    return Intl.message(
      'Show the hall QR',
      name: 'checkInCodeShow',
      desc: '',
      args: [],
    );
  }

  /// `Display it on a tablet at the door for check-in.`
  String get checkInCodeShowHint {
    return Intl.message(
      'Display it on a tablet at the door for check-in.',
      name: 'checkInCodeShowHint',
      desc: '',
      args: [],
    );
  }

  /// `Delegations`
  String get delegations {
    return Intl.message('Delegations', name: 'delegations', desc: '', args: []);
  }

  /// `No delegations`
  String get noDelegations {
    return Intl.message(
      'No delegations',
      name: 'noDelegations',
      desc: '',
      args: [],
    );
  }

  /// `Hand your role to another member for a period, for example before travelling.`
  String get noDelegationsDescription {
    return Intl.message(
      'Hand your role to another member for a period, for example before travelling.',
      name: 'noDelegationsDescription',
      desc: '',
      args: [],
    );
  }

  /// `Add delegation`
  String get addDelegation {
    return Intl.message(
      'Add delegation',
      name: 'addDelegation',
      desc: '',
      args: [],
    );
  }

  /// `You keep your role meanwhile. The member acts for you only in the areas you choose.`
  String get addDelegationHint {
    return Intl.message(
      'You keep your role meanwhile. The member acts for you only in the areas you choose.',
      name: 'addDelegationHint',
      desc: '',
      args: [],
    );
  }

  /// `Role`
  String get delegationRole {
    return Intl.message('Role', name: 'delegationRole', desc: '', args: []);
  }

  /// `Delegate to`
  String get delegateTo {
    return Intl.message('Delegate to', name: 'delegateTo', desc: '', args: []);
  }

  /// `There are no other members in this committee.`
  String get noDelegationCandidates {
    return Intl.message(
      'There are no other members in this committee.',
      name: 'noDelegationCandidates',
      desc: '',
      args: [],
    );
  }

  /// `Areas`
  String get delegationScopes {
    return Intl.message('Areas', name: 'delegationScopes', desc: '', args: []);
  }

  /// `Select all`
  String get selectAll {
    return Intl.message('Select all', name: 'selectAll', desc: '', args: []);
  }

  /// `Clear all`
  String get clearAll {
    return Intl.message('Clear all', name: 'clearAll', desc: '', args: []);
  }

  /// `Period`
  String get delegationPeriod {
    return Intl.message('Period', name: 'delegationPeriod', desc: '', args: []);
  }

  /// `Starts`
  String get delegationStarts {
    return Intl.message('Starts', name: 'delegationStarts', desc: '', args: []);
  }

  /// `Ends`
  String get delegationEnds {
    return Intl.message('Ends', name: 'delegationEnds', desc: '', args: []);
  }

  /// `Up to a year. It ends at the end of the last day.`
  String get delegationPeriodHint {
    return Intl.message(
      'Up to a year. It ends at the end of the last day.',
      name: 'delegationPeriodHint',
      desc: '',
      args: [],
    );
  }

  /// `Reason (optional)`
  String get delegationReasonOptional {
    return Intl.message(
      'Reason (optional)',
      name: 'delegationReasonOptional',
      desc: '',
      args: [],
    );
  }

  /// `For example: travelling for a conference`
  String get delegationReasonHint {
    return Intl.message(
      'For example: travelling for a conference',
      name: 'delegationReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `Delegate`
  String get delegateAction {
    return Intl.message('Delegate', name: 'delegateAction', desc: '', args: []);
  }

  /// `The delegation was added`
  String get delegationAdded {
    return Intl.message(
      'The delegation was added',
      name: 'delegationAdded',
      desc: '',
      args: [],
    );
  }

  /// `From {from} to {to}`
  String delegationFromTo(Object from, Object to) {
    return Intl.message(
      'From $from to $to',
      name: 'delegationFromTo',
      desc: '',
      args: [from, to],
    );
  }

  /// `All areas`
  String get delegationAllScopes {
    return Intl.message(
      'All areas',
      name: 'delegationAllScopes',
      desc: '',
      args: [],
    );
  }

  /// `Upcoming`
  String get delegationUpcoming {
    return Intl.message(
      'Upcoming',
      name: 'delegationUpcoming',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get delegationActive {
    return Intl.message('Active', name: 'delegationActive', desc: '', args: []);
  }

  /// `Ended`
  String get delegationEnded {
    return Intl.message('Ended', name: 'delegationEnded', desc: '', args: []);
  }

  /// `Revoked`
  String get delegationRevokedState {
    return Intl.message(
      'Revoked',
      name: 'delegationRevokedState',
      desc: '',
      args: [],
    );
  }

  /// `Revoke`
  String get revokeDelegation {
    return Intl.message('Revoke', name: 'revokeDelegation', desc: '', args: []);
  }

  /// `Revoke this delegation?`
  String get revokeDelegationTitle {
    return Intl.message(
      'Revoke this delegation?',
      name: 'revokeDelegationTitle',
      desc: '',
      args: [],
    );
  }

  /// `{name} will stop acting for you right away.`
  String revokeDelegationFromMe(Object name) {
    return Intl.message(
      '$name will stop acting for you right away.',
      name: 'revokeDelegationFromMe',
      desc: '',
      args: [name],
    );
  }

  /// `You will stop acting in this role right away.`
  String get revokeDelegationToMe {
    return Intl.message(
      'You will stop acting in this role right away.',
      name: 'revokeDelegationToMe',
      desc: '',
      args: [],
    );
  }

  /// `The delegation was revoked`
  String get delegationRevoked {
    return Intl.message(
      'The delegation was revoked',
      name: 'delegationRevoked',
      desc: '',
      args: [],
    );
  }

  /// `You are acting as {role}`
  String actingAs(Object role) {
    return Intl.message(
      'You are acting as $role',
      name: 'actingAs',
      desc: '',
      args: [role],
    );
  }

  /// `You are acting as {role} until {date}`
  String actingAsUntil(Object role, Object date) {
    return Intl.message(
      'You are acting as $role until $date',
      name: 'actingAsUntil',
      desc: '',
      args: [role, date],
    );
  }

  /// `Delegated by {name}`
  String delegatedBy(Object name) {
    return Intl.message(
      'Delegated by $name',
      name: 'delegatedBy',
      desc: '',
      args: [name],
    );
  }

  /// `Meetings`
  String get scopeMeetings {
    return Intl.message('Meetings', name: 'scopeMeetings', desc: '', args: []);
  }

  /// `Minutes`
  String get scopeMinutes {
    return Intl.message('Minutes', name: 'scopeMinutes', desc: '', args: []);
  }

  /// `Decisions`
  String get scopeDecisions {
    return Intl.message(
      'Decisions',
      name: 'scopeDecisions',
      desc: '',
      args: [],
    );
  }

  /// `Members`
  String get scopeMembers {
    return Intl.message('Members', name: 'scopeMembers', desc: '', args: []);
  }

  /// `Tasks`
  String get scopeTasks {
    return Intl.message('Tasks', name: 'scopeTasks', desc: '', args: []);
  }

  /// `Rules`
  String get scopeRules {
    return Intl.message('Rules', name: 'scopeRules', desc: '', args: []);
  }

  /// `Reports`
  String get scopeReports {
    return Intl.message('Reports', name: 'scopeReports', desc: '', args: []);
  }

  /// `Members' proposals`
  String get reviewProposals {
    return Intl.message(
      'Members\' proposals',
      name: 'reviewProposals',
      desc: '',
      args: [],
    );
  }

  /// `Reject with a reason, or accept once the item is on the agenda.`
  String get reviewProposalsHint {
    return Intl.message(
      'Reject with a reason, or accept once the item is on the agenda.',
      name: 'reviewProposalsHint',
      desc: '',
      args: [],
    );
  }

  /// `{count} pending`
  String pendingCount(Object count) {
    return Intl.message(
      '$count pending',
      name: 'pendingCount',
      desc: '',
      args: [count],
    );
  }

  /// `Reject`
  String get reject {
    return Intl.message('Reject', name: 'reject', desc: '', args: []);
  }

  /// `Reject this proposal?`
  String get rejectProposalTitle {
    return Intl.message(
      'Reject this proposal?',
      name: 'rejectProposalTitle',
      desc: '',
      args: [],
    );
  }

  /// `Tell the member why`
  String get rejectProposalHint {
    return Intl.message(
      'Tell the member why',
      name: 'rejectProposalHint',
      desc: '',
      args: [],
    );
  }

  /// `The proposal was rejected`
  String get proposalRejected {
    return Intl.message(
      'The proposal was rejected',
      name: 'proposalRejected',
      desc: '',
      args: [],
    );
  }

  /// `Accept`
  String get acceptProposal {
    return Intl.message('Accept', name: 'acceptProposal', desc: '', args: []);
  }

  /// `Add the item to the agenda on the web first, then accept the proposal here.`
  String get acceptNeedsAgendaItem {
    return Intl.message(
      'Add the item to the agenda on the web first, then accept the proposal here.',
      name: 'acceptNeedsAgendaItem',
      desc: '',
      args: [],
    );
  }

  /// `The proposal was accepted`
  String get proposalAccepted {
    return Intl.message(
      'The proposal was accepted',
      name: 'proposalAccepted',
      desc: '',
      args: [],
    );
  }

  /// `Which agenda item is it?`
  String get acceptProposalTitle {
    return Intl.message(
      'Which agenda item is it?',
      name: 'acceptProposalTitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose the item you added for this proposal.`
  String get acceptProposalHint {
    return Intl.message(
      'Choose the item you added for this proposal.',
      name: 'acceptProposalHint',
      desc: '',
      args: [],
    );
  }

  /// `Workload`
  String get workload {
    return Intl.message('Workload', name: 'workload', desc: '', args: []);
  }

  /// `Tasks per member`
  String get workloadSubtitle {
    return Intl.message(
      'Tasks per member',
      name: 'workloadSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `The workload isn't available`
  String get workloadUnavailable {
    return Intl.message(
      'The workload isn\'t available',
      name: 'workloadUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `No tasks yet`
  String get noWorkload {
    return Intl.message('No tasks yet', name: 'noWorkload', desc: '', args: []);
  }

  /// `Published tasks assigned in this committee will show here.`
  String get noWorkloadDescription {
    return Intl.message(
      'Published tasks assigned in this committee will show here.',
      name: 'noWorkloadDescription',
      desc: '',
      args: [],
    );
  }

  /// `Open`
  String get workloadOpen {
    return Intl.message('Open', name: 'workloadOpen', desc: '', args: []);
  }

  /// `Overdue`
  String get workloadOverdue {
    return Intl.message('Overdue', name: 'workloadOverdue', desc: '', args: []);
  }

  /// `Unassigned`
  String get workloadUnassigned {
    return Intl.message(
      'Unassigned',
      name: 'workloadUnassigned',
      desc: '',
      args: [],
    );
  }

  /// `{count} open`
  String workloadOpenCount(Object count) {
    return Intl.message(
      '$count open',
      name: 'workloadOpenCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count} overdue`
  String workloadOverdueCount(Object count) {
    return Intl.message(
      '$count overdue',
      name: 'workloadOverdueCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count} due this week`
  String workloadDueSoonCount(Object count) {
    return Intl.message(
      '$count due this week',
      name: 'workloadDueSoonCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count} done this year`
  String workloadDoneCount(Object count) {
    return Intl.message(
      '$count done this year',
      name: 'workloadDoneCount',
      desc: '',
      args: [count],
    );
  }

  /// `My tasks`
  String get myTasks {
    return Intl.message('My tasks', name: 'myTasks', desc: '', args: []);
  }

  /// `{name}'s tasks`
  String tasksOf(Object name) {
    return Intl.message(
      '$name\'s tasks',
      name: 'tasksOf',
      desc: '',
      args: [name],
    );
  }

  /// `No tasks`
  String get noTasks {
    return Intl.message('No tasks', name: 'noTasks', desc: '', args: []);
  }

  /// `Due {date}`
  String dueOn(Object date) {
    return Intl.message('Due $date', name: 'dueOn', desc: '', args: [date]);
  }

  /// `On hold`
  String get taskOnHold {
    return Intl.message('On hold', name: 'taskOnHold', desc: '', args: []);
  }

  /// `In progress`
  String get taskInProgress {
    return Intl.message(
      'In progress',
      name: 'taskInProgress',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled`
  String get taskCancelled {
    return Intl.message('Cancelled', name: 'taskCancelled', desc: '', args: []);
  }

  /// `Completed`
  String get taskCompleted {
    return Intl.message('Completed', name: 'taskCompleted', desc: '', args: []);
  }

  /// `Recommendations`
  String get recommendations {
    return Intl.message(
      'Recommendations',
      name: 'recommendations',
      desc: '',
      args: [],
    );
  }

  /// `Sub-committees`
  String get recommendationsSubtitle {
    return Intl.message(
      'Sub-committees',
      name: 'recommendationsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Raise a recommendation`
  String get raiseRecommendation {
    return Intl.message(
      'Raise a recommendation',
      name: 'raiseRecommendation',
      desc: '',
      args: [],
    );
  }

  /// `No recommendations`
  String get noRecommendations {
    return Intl.message(
      'No recommendations',
      name: 'noRecommendations',
      desc: '',
      args: [],
    );
  }

  /// `Recommendations raised to or from this committee will show here.`
  String get noRecommendationsDescription {
    return Intl.message(
      'Recommendations raised to or from this committee will show here.',
      name: 'noRecommendationsDescription',
      desc: '',
      args: [],
    );
  }

  /// `This committee has no parent or sub-committees.`
  String get noSubCommittees {
    return Intl.message(
      'This committee has no parent or sub-committees.',
      name: 'noSubCommittees',
      desc: '',
      args: [],
    );
  }

  /// `From sub-committees`
  String get recommendationsReceived {
    return Intl.message(
      'From sub-committees',
      name: 'recommendationsReceived',
      desc: '',
      args: [],
    );
  }

  /// `Raised by this committee`
  String get recommendationsSent {
    return Intl.message(
      'Raised by this committee',
      name: 'recommendationsSent',
      desc: '',
      args: [],
    );
  }

  /// `Parent committee`
  String get parentCommittee {
    return Intl.message(
      'Parent committee',
      name: 'parentCommittee',
      desc: '',
      args: [],
    );
  }

  /// `Sub-committees ({count})`
  String subCommitteesCount(Object count) {
    return Intl.message(
      'Sub-committees ($count)',
      name: 'subCommitteesCount',
      desc: '',
      args: [count],
    );
  }

  /// `From {name}`
  String fromCommittee(Object name) {
    return Intl.message(
      'From $name',
      name: 'fromCommittee',
      desc: '',
      args: [name],
    );
  }

  /// `To {name}`
  String toCommittee(Object name) {
    return Intl.message(
      'To $name',
      name: 'toCommittee',
      desc: '',
      args: [name],
    );
  }

  /// `Raised by {name}`
  String raisedBy(Object name) {
    return Intl.message(
      'Raised by $name',
      name: 'raisedBy',
      desc: '',
      args: [name],
    );
  }

  /// `Answered by {name}`
  String respondedBy(Object name) {
    return Intl.message(
      'Answered by $name',
      name: 'respondedBy',
      desc: '',
      args: [name],
    );
  }

  /// `Approve`
  String get approve {
    return Intl.message('Approve', name: 'approve', desc: '', args: []);
  }

  /// `Withdraw this recommendation?`
  String get withdrawRecommendationTitle {
    return Intl.message(
      'Withdraw this recommendation?',
      name: 'withdrawRecommendationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Approve this recommendation?`
  String get approveRecommendationTitle {
    return Intl.message(
      'Approve this recommendation?',
      name: 'approveRecommendationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Reject this recommendation?`
  String get rejectRecommendationTitle {
    return Intl.message(
      'Reject this recommendation?',
      name: 'rejectRecommendationTitle',
      desc: '',
      args: [],
    );
  }

  /// `A note for the sub-committee (optional)`
  String get responseNoteHint {
    return Intl.message(
      'A note for the sub-committee (optional)',
      name: 'responseNoteHint',
      desc: '',
      args: [],
    );
  }

  /// `Your answer was sent`
  String get responseSent {
    return Intl.message(
      'Your answer was sent',
      name: 'responseSent',
      desc: '',
      args: [],
    );
  }

  /// `The recommendation was raised`
  String get recommendationRaised {
    return Intl.message(
      'The recommendation was raised',
      name: 'recommendationRaised',
      desc: '',
      args: [],
    );
  }

  /// `Title`
  String get recommendationTitleHint {
    return Intl.message(
      'Title',
      name: 'recommendationTitleHint',
      desc: '',
      args: [],
    );
  }

  /// `Details (optional)`
  String get recommendationBodyHint {
    return Intl.message(
      'Details (optional)',
      name: 'recommendationBodyHint',
      desc: '',
      args: [],
    );
  }

  /// `Raise`
  String get raise {
    return Intl.message('Raise', name: 'raise', desc: '', args: []);
  }

  /// `Pending`
  String get recommendationPending {
    return Intl.message(
      'Pending',
      name: 'recommendationPending',
      desc: '',
      args: [],
    );
  }

  /// `Approved`
  String get recommendationApproved {
    return Intl.message(
      'Approved',
      name: 'recommendationApproved',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get recommendationRejected {
    return Intl.message(
      'Rejected',
      name: 'recommendationRejected',
      desc: '',
      args: [],
    );
  }

  /// `Withdrawn`
  String get recommendationWithdrawn {
    return Intl.message(
      'Withdrawn',
      name: 'recommendationWithdrawn',
      desc: '',
      args: [],
    );
  }

  /// `Hall services`
  String get hallServices {
    return Intl.message(
      'Hall services',
      name: 'hallServices',
      desc: '',
      args: [],
    );
  }

  /// `Ask facilities for hospitality or another service.`
  String get hallServicesHint {
    return Intl.message(
      'Ask facilities for hospitality or another service.',
      name: 'hallServicesHint',
      desc: '',
      args: [],
    );
  }

  /// `Request a service`
  String get requestService {
    return Intl.message(
      'Request a service',
      name: 'requestService',
      desc: '',
      args: [],
    );
  }

  /// `Facilities will confirm or reply here.`
  String get requestServiceHint {
    return Intl.message(
      'Facilities will confirm or reply here.',
      name: 'requestServiceHint',
      desc: '',
      args: [],
    );
  }

  /// `{name} × {count}`
  String equipmentQuantity(Object name, Object count) {
    return Intl.message(
      '$name × $count',
      name: 'equipmentQuantity',
      desc: '',
      args: [name, count],
    );
  }

  /// `Hospitality for {count}`
  String hospitalityFor(Object count) {
    return Intl.message(
      'Hospitality for $count',
      name: 'hospitalityFor',
      desc: '',
      args: [count],
    );
  }

  /// `Cancel request`
  String get cancelRequest {
    return Intl.message(
      'Cancel request',
      name: 'cancelRequest',
      desc: '',
      args: [],
    );
  }

  /// `Cancel this request?`
  String get cancelServiceTitle {
    return Intl.message(
      'Cancel this request?',
      name: 'cancelServiceTitle',
      desc: '',
      args: [],
    );
  }

  /// `The request was sent`
  String get serviceRequested {
    return Intl.message(
      'The request was sent',
      name: 'serviceRequested',
      desc: '',
      args: [],
    );
  }

  /// `Number of people`
  String get numberOfPeople {
    return Intl.message(
      'Number of people',
      name: 'numberOfPeople',
      desc: '',
      args: [],
    );
  }

  /// `For example: coffee and water at 10:00`
  String get hospitalityDetailsHint {
    return Intl.message(
      'For example: coffee and water at 10:00',
      name: 'hospitalityDetailsHint',
      desc: '',
      args: [],
    );
  }

  /// `What do you need?`
  String get serviceDetailsHint {
    return Intl.message(
      'What do you need?',
      name: 'serviceDetailsHint',
      desc: '',
      args: [],
    );
  }

  /// `Send request`
  String get sendRequest {
    return Intl.message(
      'Send request',
      name: 'sendRequest',
      desc: '',
      args: [],
    );
  }

  /// `Equipment`
  String get serviceEquipment {
    return Intl.message(
      'Equipment',
      name: 'serviceEquipment',
      desc: '',
      args: [],
    );
  }

  /// `Hospitality`
  String get serviceHospitality {
    return Intl.message(
      'Hospitality',
      name: 'serviceHospitality',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get serviceOther {
    return Intl.message('Other', name: 'serviceOther', desc: '', args: []);
  }

  /// `Requested`
  String get serviceRequestedState {
    return Intl.message(
      'Requested',
      name: 'serviceRequestedState',
      desc: '',
      args: [],
    );
  }

  /// `Confirmed`
  String get serviceConfirmed {
    return Intl.message(
      'Confirmed',
      name: 'serviceConfirmed',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get serviceRejected {
    return Intl.message(
      'Rejected',
      name: 'serviceRejected',
      desc: '',
      args: [],
    );
  }

  /// `Delivered`
  String get serviceDelivered {
    return Intl.message(
      'Delivered',
      name: 'serviceDelivered',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled`
  String get serviceCancelled {
    return Intl.message(
      'Cancelled',
      name: 'serviceCancelled',
      desc: '',
      args: [],
    );
  }

  /// `Absence requests`
  String get absenceRequests {
    return Intl.message(
      'Absence requests',
      name: 'absenceRequests',
      desc: '',
      args: [],
    );
  }

  /// `Members who asked to be excused from this meeting.`
  String get absenceRequestsHint {
    return Intl.message(
      'Members who asked to be excused from this meeting.',
      name: 'absenceRequestsHint',
      desc: '',
      args: [],
    );
  }

  /// `Accept`
  String get acceptAbsence {
    return Intl.message('Accept', name: 'acceptAbsence', desc: '', args: []);
  }

  /// `Accept this absence request?`
  String get acceptAbsenceTitle {
    return Intl.message(
      'Accept this absence request?',
      name: 'acceptAbsenceTitle',
      desc: '',
      args: [],
    );
  }

  /// `Reject this absence request?`
  String get rejectAbsenceTitle {
    return Intl.message(
      'Reject this absence request?',
      name: 'rejectAbsenceTitle',
      desc: '',
      args: [],
    );
  }

  /// `The absence was accepted`
  String get absenceAccepted {
    return Intl.message(
      'The absence was accepted',
      name: 'absenceAccepted',
      desc: '',
      args: [],
    );
  }

  /// `The absence was rejected`
  String get absenceRejected {
    return Intl.message(
      'The absence was rejected',
      name: 'absenceRejected',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get absencePending {
    return Intl.message('Pending', name: 'absencePending', desc: '', args: []);
  }

  /// `Excused`
  String get absenceAcceptedState {
    return Intl.message(
      'Excused',
      name: 'absenceAcceptedState',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get absenceRejectedState {
    return Intl.message(
      'Rejected',
      name: 'absenceRejectedState',
      desc: '',
      args: [],
    );
  }

  /// `Join as host`
  String get joinAsHost {
    return Intl.message('Join as host', name: 'joinAsHost', desc: '', args: []);
  }

  /// `Host`
  String get host {
    return Intl.message('Host', name: 'host', desc: '', args: []);
  }

  /// `Your presence is required for quorum.`
  String get quorumChairRequiredYou {
    return Intl.message(
      'Your presence is required for quorum.',
      name: 'quorumChairRequiredYou',
      desc: '',
      args: [],
    );
  }

  /// `Who voted`
  String get whoVoted {
    return Intl.message('Who voted', name: 'whoVoted', desc: '', args: []);
  }

  /// `No one chose this`
  String get noVoters {
    return Intl.message(
      'No one chose this',
      name: 'noVoters',
      desc: '',
      args: [],
    );
  }

  /// `Draft`
  String get draft {
    return Intl.message('Draft', name: 'draft', desc: '', args: []);
  }

  /// `Members can't see this yet.`
  String get draftHiddenFromMembers {
    return Intl.message(
      'Members can\'t see this yet.',
      name: 'draftHiddenFromMembers',
      desc: '',
      args: [],
    );
  }

  /// `Not open yet`
  String get pollNotOpenYet {
    return Intl.message(
      'Not open yet',
      name: 'pollNotOpenYet',
      desc: '',
      args: [],
    );
  }

  /// `Under review`
  String get minutesUnderReview {
    return Intl.message(
      'Under review',
      name: 'minutesUnderReview',
      desc: '',
      args: [],
    );
  }

  /// `Confirmed`
  String get minutesConfirmed {
    return Intl.message(
      'Confirmed',
      name: 'minutesConfirmed',
      desc: '',
      args: [],
    );
  }

  /// `Open the minutes`
  String get openMinutes {
    return Intl.message(
      'Open the minutes',
      name: 'openMinutes',
      desc: '',
      args: [],
    );
  }

  /// `{approved} of {total} approved`
  String minutesApprovedOf(Object approved, Object total) {
    return Intl.message(
      '$approved of $total approved',
      name: 'minutesApprovedOf',
      desc: '',
      args: [approved, total],
    );
  }

  /// `{count} rejected`
  String minutesRejectedCount(Object count) {
    return Intl.message(
      '$count rejected',
      name: 'minutesRejectedCount',
      desc: '',
      args: [count],
    );
  }

  /// `The deadline for answering has passed.`
  String get minutesAnswersClosed {
    return Intl.message(
      'The deadline for answering has passed.',
      name: 'minutesAnswersClosed',
      desc: '',
      args: [],
    );
  }

  /// `Answer by {date}`
  String minutesAnswerBy(Object date) {
    return Intl.message(
      'Answer by $date',
      name: 'minutesAnswerBy',
      desc: '',
      args: [date],
    );
  }

  /// `The chair approves after the other members.`
  String get minutesChairLast {
    return Intl.message(
      'The chair approves after the other members.',
      name: 'minutesChairLast',
      desc: '',
      args: [],
    );
  }

  /// `You can approve once the other members have answered. You can reject at any time.`
  String get minutesChairWaits {
    return Intl.message(
      'You can approve once the other members have answered. You can reject at any time.',
      name: 'minutesChairWaits',
      desc: '',
      args: [],
    );
  }

  /// `Your answer`
  String get yourAnswer {
    return Intl.message('Your answer', name: 'yourAnswer', desc: '', args: []);
  }

  /// `You approved`
  String get youApproved {
    return Intl.message(
      'You approved',
      name: 'youApproved',
      desc: '',
      args: [],
    );
  }

  /// `You rejected`
  String get youRejected {
    return Intl.message(
      'You rejected',
      name: 'youRejected',
      desc: '',
      args: [],
    );
  }

  /// `No answer yet`
  String get notAnsweredYet {
    return Intl.message(
      'No answer yet',
      name: 'notAnsweredYet',
      desc: '',
      args: [],
    );
  }

  /// `Reject the minutes?`
  String get rejectMinutesTitle {
    return Intl.message(
      'Reject the minutes?',
      name: 'rejectMinutesTitle',
      desc: '',
      args: [],
    );
  }

  /// `What should be corrected?`
  String get rejectMinutesHint {
    return Intl.message(
      'What should be corrected?',
      name: 'rejectMinutesHint',
      desc: '',
      args: [],
    );
  }

  /// `Your rejection was sent`
  String get minutesRejectedDone {
    return Intl.message(
      'Your rejection was sent',
      name: 'minutesRejectedDone',
      desc: '',
      args: [],
    );
  }

  /// `You approved the minutes`
  String get minutesApprovedDone {
    return Intl.message(
      'You approved the minutes',
      name: 'minutesApprovedDone',
      desc: '',
      args: [],
    );
  }

  /// `Members' answers`
  String get minutesApprovals {
    return Intl.message(
      'Members\' answers',
      name: 'minutesApprovals',
      desc: '',
      args: [],
    );
  }

  /// `Approved`
  String get approvedState {
    return Intl.message('Approved', name: 'approvedState', desc: '', args: []);
  }

  /// `Rejected`
  String get rejectedState {
    return Intl.message('Rejected', name: 'rejectedState', desc: '', args: []);
  }

  /// `Attendance`
  String get attendanceCompliance {
    return Intl.message(
      'Attendance',
      name: 'attendanceCompliance',
      desc: '',
      args: [],
    );
  }

  /// `Meetings this year and members at risk`
  String get attendanceSubtitleLead {
    return Intl.message(
      'Meetings this year and members at risk',
      name: 'attendanceSubtitleLead',
      desc: '',
      args: [],
    );
  }

  /// `Your attendance this year`
  String get attendanceSubtitleMember {
    return Intl.message(
      'Your attendance this year',
      name: 'attendanceSubtitleMember',
      desc: '',
      args: [],
    );
  }

  /// `Attendance isn't available`
  String get attendanceUnavailable {
    return Intl.message(
      'Attendance isn\'t available',
      name: 'attendanceUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Members at risk`
  String get membersAtRisk {
    return Intl.message(
      'Members at risk',
      name: 'membersAtRisk',
      desc: '',
      args: [],
    );
  }

  /// `My attendance`
  String get myAttendance {
    return Intl.message(
      'My attendance',
      name: 'myAttendance',
      desc: '',
      args: [],
    );
  }

  /// `All members`
  String get allMembers {
    return Intl.message('All members', name: 'allMembers', desc: '', args: []);
  }

  /// `Meetings this year`
  String get meetingsThisYear {
    return Intl.message(
      'Meetings this year',
      name: 'meetingsThisYear',
      desc: '',
      args: [],
    );
  }

  /// `Held`
  String get meetingsHeld {
    return Intl.message('Held', name: 'meetingsHeld', desc: '', args: []);
  }

  /// `Scheduled`
  String get meetingsScheduledLabel {
    return Intl.message(
      'Scheduled',
      name: 'meetingsScheduledLabel',
      desc: '',
      args: [],
    );
  }

  /// `Yearly minimum`
  String get meetingsMinimum {
    return Intl.message(
      'Yearly minimum',
      name: 'meetingsMinimum',
      desc: '',
      args: [],
    );
  }

  /// `{count} more needed to reach the minimum`
  String meetingsMissing(Object count) {
    return Intl.message(
      '$count more needed to reach the minimum',
      name: 'meetingsMissing',
      desc: '',
      args: [count],
    );
  }

  /// `This committee has no attendance rule.`
  String get noComplianceRule {
    return Intl.message(
      'This committee has no attendance rule.',
      name: 'noComplianceRule',
      desc: '',
      args: [],
    );
  }

  /// `Attended {attended} of {invited}`
  String attendedOf(Object attended, Object invited) {
    return Intl.message(
      'Attended $attended of $invited',
      name: 'attendedOf',
      desc: '',
      args: [attended, invited],
    );
  }

  /// `{count} absences`
  String absencesCount(Object count) {
    return Intl.message(
      '$count absences',
      name: 'absencesCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count} excused`
  String excusedCount(Object count) {
    return Intl.message(
      '$count excused',
      name: 'excusedCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count} in a row`
  String absencesInRow(Object count) {
    return Intl.message(
      '$count in a row',
      name: 'absencesInRow',
      desc: '',
      args: [count],
    );
  }

  /// `OK`
  String get complianceOk {
    return Intl.message('OK', name: 'complianceOk', desc: '', args: []);
  }

  /// `Near the limit`
  String get complianceWarning {
    return Intl.message(
      'Near the limit',
      name: 'complianceWarning',
      desc: '',
      args: [],
    );
  }

  /// `Over the limit`
  String get complianceReached {
    return Intl.message(
      'Over the limit',
      name: 'complianceReached',
      desc: '',
      args: [],
    );
  }

  /// `On track`
  String get meetingsOnTrack {
    return Intl.message(
      'On track',
      name: 'meetingsOnTrack',
      desc: '',
      args: [],
    );
  }

  /// `Behind`
  String get meetingsBehind {
    return Intl.message('Behind', name: 'meetingsBehind', desc: '', args: []);
  }

  /// `Short`
  String get meetingsShort {
    return Intl.message('Short', name: 'meetingsShort', desc: '', args: []);
  }

  /// `Remove from the queue`
  String get liveRemoveFromQueue {
    return Intl.message(
      'Remove from the queue',
      name: 'liveRemoveFromQueue',
      desc: '',
      args: [],
    );
  }

  /// `Their turn is passed over and recorded as skipped.`
  String get liveSkipHint {
    return Intl.message(
      'Their turn is passed over and recorded as skipped.',
      name: 'liveSkipHint',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw their request`
  String get liveWithdrawFor {
    return Intl.message(
      'Withdraw their request',
      name: 'liveWithdrawFor',
      desc: '',
      args: [],
    );
  }

  /// `As if they withdrew it themselves, for example when they leave.`
  String get liveWithdrawForHint {
    return Intl.message(
      'As if they withdrew it themselves, for example when they leave.',
      name: 'liveWithdrawForHint',
      desc: '',
      args: [],
    );
  }

  /// `{count} in the hall`
  String inHall(Object count) {
    return Intl.message(
      '$count in the hall',
      name: 'inHall',
      desc: '',
      args: [count],
    );
  }

  /// `Quantity`
  String get quantity {
    return Intl.message('Quantity', name: 'quantity', desc: '', args: []);
  }

  /// `Notes (optional)`
  String get equipmentDetailsHint {
    return Intl.message(
      'Notes (optional)',
      name: 'equipmentDetailsHint',
      desc: '',
      args: [],
    );
  }

  /// `Decisions`
  String get decisions {
    return Intl.message('Decisions', name: 'decisions', desc: '', args: []);
  }

  /// `{count} decisions`
  String decisionsCount(Object count) {
    return Intl.message(
      '$count decisions',
      name: 'decisionsCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count} reservations`
  String reservationsCount(Object count) {
    return Intl.message(
      '$count reservations',
      name: 'reservationsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Reserve`
  String get reserveOnDecision {
    return Intl.message(
      'Reserve',
      name: 'reserveOnDecision',
      desc: '',
      args: [],
    );
  }

  /// `Reserve on this decision?`
  String get reserveTitle {
    return Intl.message(
      'Reserve on this decision?',
      name: 'reserveTitle',
      desc: '',
      args: [],
    );
  }

  /// `Why do you reserve?`
  String get reserveHint {
    return Intl.message(
      'Why do you reserve?',
      name: 'reserveHint',
      desc: '',
      args: [],
    );
  }

  /// `Your reservation was recorded`
  String get reservationSent {
    return Intl.message(
      'Your reservation was recorded',
      name: 'reservationSent',
      desc: '',
      args: [],
    );
  }

  /// `Your reservation`
  String get yourReservation {
    return Intl.message(
      'Your reservation',
      name: 'yourReservation',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw`
  String get withdrawReservation {
    return Intl.message(
      'Withdraw',
      name: 'withdrawReservation',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw your reservation?`
  String get withdrawReservationTitle {
    return Intl.message(
      'Withdraw your reservation?',
      name: 'withdrawReservationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your reservation was withdrawn`
  String get reservationWithdrawn {
    return Intl.message(
      'Your reservation was withdrawn',
      name: 'reservationWithdrawn',
      desc: '',
      args: [],
    );
  }

  /// `Can't attend?`
  String get cantAttend {
    return Intl.message(
      'Can\'t attend?',
      name: 'cantAttend',
      desc: '',
      args: [],
    );
  }

  /// `Ask the chair to excuse you from this meeting.`
  String get cantAttendHint {
    return Intl.message(
      'Ask the chair to excuse you from this meeting.',
      name: 'cantAttendHint',
      desc: '',
      args: [],
    );
  }

  /// `Your absence request`
  String get yourAbsenceRequest {
    return Intl.message(
      'Your absence request',
      name: 'yourAbsenceRequest',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for the chair's answer.`
  String get absenceWaitingChair {
    return Intl.message(
      'Waiting for the chair\'s answer.',
      name: 'absenceWaitingChair',
      desc: '',
      args: [],
    );
  }

  /// `You're excused from this meeting.`
  String get absenceExcusedHint {
    return Intl.message(
      'You\'re excused from this meeting.',
      name: 'absenceExcusedHint',
      desc: '',
      args: [],
    );
  }

  /// `The chair didn't accept your request.`
  String get absenceRejectedHint {
    return Intl.message(
      'The chair didn\'t accept your request.',
      name: 'absenceRejectedHint',
      desc: '',
      args: [],
    );
  }

  /// `Request absence`
  String get requestAbsenceAction {
    return Intl.message(
      'Request absence',
      name: 'requestAbsenceAction',
      desc: '',
      args: [],
    );
  }

  /// `Request absence`
  String get requestAbsenceTitle {
    return Intl.message(
      'Request absence',
      name: 'requestAbsenceTitle',
      desc: '',
      args: [],
    );
  }

  /// `Why can't you attend?`
  String get requestAbsenceHint {
    return Intl.message(
      'Why can\'t you attend?',
      name: 'requestAbsenceHint',
      desc: '',
      args: [],
    );
  }

  /// `Your request was sent to the chair`
  String get absenceRequestSent {
    return Intl.message(
      'Your request was sent to the chair',
      name: 'absenceRequestSent',
      desc: '',
      args: [],
    );
  }

  /// `Annual report`
  String get committeeReport {
    return Intl.message(
      'Annual report',
      name: 'committeeReport',
      desc: '',
      args: [],
    );
  }

  /// `Meetings, decisions and tasks`
  String get committeeReportSubtitle {
    return Intl.message(
      'Meetings, decisions and tasks',
      name: 'committeeReportSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `The report isn't available`
  String get reportUnavailable {
    return Intl.message(
      'The report isn\'t available',
      name: 'reportUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Built {date}`
  String reportGeneratedAt(Object date) {
    return Intl.message(
      'Built $date',
      name: 'reportGeneratedAt',
      desc: '',
      args: [date],
    );
  }

  /// `Attendance`
  String get attendanceRate {
    return Intl.message(
      'Attendance',
      name: 'attendanceRate',
      desc: '',
      args: [],
    );
  }

  /// `Carried out`
  String get executionRate {
    return Intl.message(
      'Carried out',
      name: 'executionRate',
      desc: '',
      args: [],
    );
  }

  /// `Overdue`
  String get decisionsOverdue {
    return Intl.message(
      'Overdue',
      name: 'decisionsOverdue',
      desc: '',
      args: [],
    );
  }

  /// `Circulations approved`
  String get circulationsApprovedLabel {
    return Intl.message(
      'Circulations approved',
      name: 'circulationsApprovedLabel',
      desc: '',
      args: [],
    );
  }

  /// `{count} members over the absence limit`
  String membersAtLimit(Object count) {
    return Intl.message(
      '$count members over the absence limit',
      name: 'membersAtLimit',
      desc: '',
      args: [count],
    );
  }

  /// `{done} of {total} tasks done`
  String tasksDoneOf(Object done, Object total) {
    return Intl.message(
      '$done of $total tasks done',
      name: 'tasksDoneOf',
      desc: '',
      args: [done, total],
    );
  }

  /// `No tasks linked yet`
  String get noTasksForDecision {
    return Intl.message(
      'No tasks linked yet',
      name: 'noTasksForDecision',
      desc: '',
      args: [],
    );
  }

  /// `Committees, Meetings and Decisions in One Place`
  String get authTagline {
    return Intl.message(
      'Committees, Meetings and Decisions in One Place',
      name: 'authTagline',
      desc: '',
      args: [],
    );
  }

  /// `Version {version}`
  String authVersion(Object version) {
    return Intl.message(
      'Version $version',
      name: 'authVersion',
      desc: '',
      args: [version],
    );
  }

  /// `Change Language`
  String get authChangeLanguage {
    return Intl.message(
      'Change Language',
      name: 'authChangeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `العربية`
  String get authOtherLanguage {
    return Intl.message(
      'العربية',
      name: 'authOtherLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Back`
  String get authWelcome {
    return Intl.message(
      'Welcome Back',
      name: 'authWelcome',
      desc: '',
      args: [],
    );
  }

  /// `Your committees, meetings and votes, ready when you are.`
  String get authWelcomeSub {
    return Intl.message(
      'Your committees, meetings and votes, ready when you are.',
      name: 'authWelcomeSub',
      desc: '',
      args: [],
    );
  }

  /// `Secure`
  String get authSecure {
    return Intl.message('Secure', name: 'authSecure', desc: '', args: []);
  }

  /// `Secure sign-in by CoreTech-MENA`
  String get authSecureLine {
    return Intl.message(
      'Secure sign-in by CoreTech-MENA',
      name: 'authSecureLine',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get authSignIn {
    return Intl.message('Sign In', name: 'authSignIn', desc: '', args: []);
  }

  /// `Enter your account details to continue.`
  String get authSignInSub {
    return Intl.message(
      'Enter your account details to continue.',
      name: 'authSignInSub',
      desc: '',
      args: [],
    );
  }

  /// `Couldn’t sign you in`
  String get authErrTitle {
    return Intl.message(
      'Couldn’t sign you in',
      name: 'authErrTitle',
      desc: '',
      args: [],
    );
  }

  /// `The username or password is wrong.`
  String get authErrBody {
    return Intl.message(
      'The username or password is wrong.',
      name: 'authErrBody',
      desc: '',
      args: [],
    );
  }

  /// `Show password`
  String get authShowPassword {
    return Intl.message(
      'Show password',
      name: 'authShowPassword',
      desc: '',
      args: [],
    );
  }

  /// `Hide password`
  String get authHidePassword {
    return Intl.message(
      'Hide password',
      name: 'authHidePassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords are case sensitive.`
  String get authPassHint {
    return Intl.message(
      'Passwords are case sensitive.',
      name: 'authPassHint',
      desc: '',
      args: [],
    );
  }

  /// `The number registered to your account.`
  String get authPhoneHint {
    return Intl.message(
      'The number registered to your account.',
      name: 'authPhoneHint',
      desc: '',
      args: [],
    );
  }

  /// `Change`
  String get authChange {
    return Intl.message('Change', name: 'authChange', desc: '', args: []);
  }

  /// `Six-Digit Code`
  String get authCodeLabel {
    return Intl.message(
      'Six-Digit Code',
      name: 'authCodeLabel',
      desc: '',
      args: [],
    );
  }

  /// `No Code Yet?`
  String get authNoCode {
    return Intl.message('No Code Yet?', name: 'authNoCode', desc: '', args: []);
  }

  /// `Resend in`
  String get authResendIn {
    return Intl.message('Resend in', name: 'authResendIn', desc: '', args: []);
  }

  /// `Paste`
  String get authPaste {
    return Intl.message('Paste', name: 'authPaste', desc: '', args: []);
  }

  /// `New Password`
  String get authNewPass {
    return Intl.message(
      'New Password',
      name: 'authNewPass',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get authConfirmPass {
    return Intl.message(
      'Confirm New Password',
      name: 'authConfirmPass',
      desc: '',
      args: [],
    );
  }

  /// `Passwords match`
  String get authMatch {
    return Intl.message(
      'Passwords match',
      name: 'authMatch',
      desc: '',
      args: [],
    );
  }

  /// `Password Strength`
  String get authStrength {
    return Intl.message(
      'Password Strength',
      name: 'authStrength',
      desc: '',
      args: [],
    );
  }

  /// `Weak`
  String get authWeak {
    return Intl.message('Weak', name: 'authWeak', desc: '', args: []);
  }

  /// `Fair`
  String get authFair {
    return Intl.message('Fair', name: 'authFair', desc: '', args: []);
  }

  /// `Almost There`
  String get authAlmost {
    return Intl.message('Almost There', name: 'authAlmost', desc: '', args: []);
  }

  /// `Strong`
  String get authStrong {
    return Intl.message('Strong', name: 'authStrong', desc: '', args: []);
  }

  /// `8+ Characters`
  String get authRule8 {
    return Intl.message('8+ Characters', name: 'authRule8', desc: '', args: []);
  }

  /// `Uppercase A–Z`
  String get authRuleUpper {
    return Intl.message(
      'Uppercase A–Z',
      name: 'authRuleUpper',
      desc: '',
      args: [],
    );
  }

  /// `Lowercase a–z`
  String get authRuleLower {
    return Intl.message(
      'Lowercase a–z',
      name: 'authRuleLower',
      desc: '',
      args: [],
    );
  }

  /// `A Number 0–9`
  String get authRuleDigit {
    return Intl.message(
      'A Number 0–9',
      name: 'authRuleDigit',
      desc: '',
      args: [],
    );
  }

  /// `A Symbol ! @ #`
  String get authRuleSymbol {
    return Intl.message(
      'A Symbol ! @ #',
      name: 'authRuleSymbol',
      desc: '',
      args: [],
    );
  }

  /// `How It Works`
  String get authHowTitle {
    return Intl.message(
      'How It Works',
      name: 'authHowTitle',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get authHow1 {
    return Intl.message(
      'Enter your phone number',
      name: 'authHow1',
      desc: '',
      args: [],
    );
  }

  /// `The one registered to your account`
  String get authHow1Sub {
    return Intl.message(
      'The one registered to your account',
      name: 'authHow1Sub',
      desc: '',
      args: [],
    );
  }

  /// `Type the code we text you`
  String get authHow2 {
    return Intl.message(
      'Type the code we text you',
      name: 'authHow2',
      desc: '',
      args: [],
    );
  }

  /// `Six digits, sent by text message`
  String get authHow2Sub {
    return Intl.message(
      'Six digits, sent by text message',
      name: 'authHow2Sub',
      desc: '',
      args: [],
    );
  }

  /// `Choose a new password`
  String get authHow3 {
    return Intl.message(
      'Choose a new password',
      name: 'authHow3',
      desc: '',
      args: [],
    );
  }

  /// `Then sign in with it`
  String get authHow3Sub {
    return Intl.message(
      'Then sign in with it',
      name: 'authHow3Sub',
      desc: '',
      args: [],
    );
  }

  /// `Check that the number above is yours.`
  String get authTip1 {
    return Intl.message(
      'Check that the number above is yours.',
      name: 'authTip1',
      desc: '',
      args: [],
    );
  }

  /// `The message can take up to a minute.`
  String get authTip2 {
    return Intl.message(
      'The message can take up to a minute.',
      name: 'authTip2',
      desc: '',
      args: [],
    );
  }

  /// `Still nothing? Ask your secretary to update your number.`
  String get authTip3 {
    return Intl.message(
      'Still nothing? Ask your secretary to update your number.',
      name: 'authTip3',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get authStepPhone {
    return Intl.message('Phone', name: 'authStepPhone', desc: '', args: []);
  }

  /// `Code`
  String get authStepCode {
    return Intl.message('Code', name: 'authStepCode', desc: '', args: []);
  }

  /// `Password`
  String get authStepPassword {
    return Intl.message(
      'Password',
      name: 'authStepPassword',
      desc: '',
      args: [],
    );
  }

  /// `Step {n} of 3`
  String authStepOf(Object n) {
    return Intl.message(
      'Step $n of 3',
      name: 'authStepOf',
      desc: '',
      args: [n],
    );
  }

  /// `Forgot Password`
  String get authForgotBar {
    return Intl.message(
      'Forgot Password',
      name: 'authForgotBar',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get authResetBar {
    return Intl.message(
      'Reset Password',
      name: 'authResetBar',
      desc: '',
      args: [],
    );
  }

  /// `Recover Your Password`
  String get authRecoverTitle {
    return Intl.message(
      'Recover Your Password',
      name: 'authRecoverTitle',
      desc: '',
      args: [],
    );
  }

  /// `Enter your registered phone number and we’ll text you a 6-digit code.`
  String get authRecoverBody {
    return Intl.message(
      'Enter your registered phone number and we’ll text you a 6-digit code.',
      name: 'authRecoverBody',
      desc: '',
      args: [],
    );
  }

  /// `Send Code`
  String get authSendCode {
    return Intl.message('Send Code', name: 'authSendCode', desc: '', args: []);
  }

  /// `Enter the Code`
  String get authEnterCode {
    return Intl.message(
      'Enter the Code',
      name: 'authEnterCode',
      desc: '',
      args: [],
    );
  }

  /// `We sent a 6-digit code by SMS to this number.`
  String get authEnterCodeBody {
    return Intl.message(
      'We sent a 6-digit code by SMS to this number.',
      name: 'authEnterCodeBody',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get authVerify {
    return Intl.message('Verify', name: 'authVerify', desc: '', args: []);
  }

  /// `Create a New Password`
  String get authNewPassTitle {
    return Intl.message(
      'Create a New Password',
      name: 'authNewPassTitle',
      desc: '',
      args: [],
    );
  }

  /// `It has to meet every rule below.`
  String get authNewPassBody {
    return Intl.message(
      'It has to meet every rule below.',
      name: 'authNewPassBody',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get authChangePassword {
    return Intl.message(
      'Change Password',
      name: 'authChangePassword',
      desc: '',
      args: [],
    );
  }

  /// `Back to Sign In`
  String get authBackToSignIn {
    return Intl.message(
      'Back to Sign In',
      name: 'authBackToSignIn',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Your Account`
  String get authConfirmBar {
    return Intl.message(
      'Confirm Your Account',
      name: 'authConfirmBar',
      desc: '',
      args: [],
    );
  }

  /// `Password Changed`
  String get authDoneTitle {
    return Intl.message(
      'Password Changed',
      name: 'authDoneTitle',
      desc: '',
      args: [],
    );
  }

  /// `You’re all set. Your account is safe and ready.`
  String get authDoneBody {
    return Intl.message(
      'You’re all set. Your account is safe and ready.',
      name: 'authDoneBody',
      desc: '',
      args: [],
    );
  }

  /// `Account Confirmed`
  String get authVerifiedTitle {
    return Intl.message(
      'Account Confirmed',
      name: 'authVerifiedTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your account is ready. Sign in to continue.`
  String get authVerifiedBody {
    return Intl.message(
      'Your account is ready. Sign in to continue.',
      name: 'authVerifiedBody',
      desc: '',
      args: [],
    );
  }

  /// `New password saved`
  String get authDoneSaved {
    return Intl.message(
      'New password saved',
      name: 'authDoneSaved',
      desc: '',
      args: [],
    );
  }

  /// `Account confirmed`
  String get authDoneConfirmed {
    return Intl.message(
      'Account confirmed',
      name: 'authDoneConfirmed',
      desc: '',
      args: [],
    );
  }

  /// `Today at {time}`
  String authTodayAt(Object time) {
    return Intl.message(
      'Today at $time',
      name: 'authTodayAt',
      desc: '',
      args: [time],
    );
  }

  /// `Your account`
  String get authYourAccount {
    return Intl.message(
      'Your account',
      name: 'authYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Taking you to Sign In`
  String get authTakingYou {
    return Intl.message(
      'Taking you to Sign In',
      name: 'authTakingYou',
      desc: '',
      args: [],
    );
  }

  /// `{n} s`
  String authSecondsShort(Object n) {
    return Intl.message('$n s', name: 'authSecondsShort', desc: '', args: [n]);
  }

  /// `Sign In Now`
  String get authSignInNow {
    return Intl.message(
      'Sign In Now',
      name: 'authSignInNow',
      desc: '',
      args: [],
    );
  }

  /// `Didn’t do this? Contact your committee secretary.`
  String get authNotYou {
    return Intl.message(
      'Didn’t do this? Contact your committee secretary.',
      name: 'authNotYou',
      desc: '',
      args: [],
    );
  }

  /// `Code sent again`
  String get authCodeResent {
    return Intl.message(
      'Code sent again',
      name: 'authCodeResent',
      desc: '',
      args: [],
    );
  }

  /// `No code to paste`
  String get authNothingToPaste {
    return Intl.message(
      'No code to paste',
      name: 'authNothingToPaste',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get navHome {
    return Intl.message('Home', name: 'navHome', desc: '', args: []);
  }

  /// `Meeting Management System`
  String get homeProduct {
    return Intl.message(
      'Meeting Management System',
      name: 'homeProduct',
      desc: '',
      args: [],
    );
  }

  /// `Good Morning, {name}`
  String homeGoodMorning(Object name) {
    return Intl.message(
      'Good Morning, $name',
      name: 'homeGoodMorning',
      desc: '',
      args: [name],
    );
  }

  /// `Good Afternoon, {name}`
  String homeGoodAfternoon(Object name) {
    return Intl.message(
      'Good Afternoon, $name',
      name: 'homeGoodAfternoon',
      desc: '',
      args: [name],
    );
  }

  /// `Good Evening, {name}`
  String homeGoodEvening(Object name) {
    return Intl.message(
      'Good Evening, $name',
      name: 'homeGoodEvening',
      desc: '',
      args: [name],
    );
  }

  /// `Welcome, {name}`
  String homeWelcome(Object name) {
    return Intl.message(
      'Welcome, $name',
      name: 'homeWelcome',
      desc: '',
      args: [name],
    );
  }

  /// `Your account is ready.`
  String get homeEmptyHero {
    return Intl.message(
      'Your account is ready.',
      name: 'homeEmptyHero',
      desc: '',
      args: [],
    );
  }

  /// `Meetings Today`
  String get homeStatToday {
    return Intl.message(
      'Meetings Today',
      name: 'homeStatToday',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for You`
  String get homeStatWaiting {
    return Intl.message(
      'Waiting for You',
      name: 'homeStatWaiting',
      desc: '',
      args: [],
    );
  }

  /// `My Committees`
  String get homeStatCommittees {
    return Intl.message(
      'My Committees',
      name: 'homeStatCommittees',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get homeToday {
    return Intl.message('Today', name: 'homeToday', desc: '', args: []);
  }

  /// `Your role: {role}`
  String homeYourRole(Object role) {
    return Intl.message(
      'Your role: $role',
      name: 'homeYourRole',
      desc: '',
      args: [role],
    );
  }

  /// `Starts in`
  String get homeStartsIn {
    return Intl.message('Starts in', name: 'homeStartsIn', desc: '', args: []);
  }

  /// `min`
  String get homeMin {
    return Intl.message('min', name: 'homeMin', desc: '', args: []);
  }

  /// `h`
  String get homeHour {
    return Intl.message('h', name: 'homeHour', desc: '', args: []);
  }

  /// `now`
  String get homeNow {
    return Intl.message('now', name: 'homeNow', desc: '', args: []);
  }

  /// `Time`
  String get homeTime {
    return Intl.message('Time', name: 'homeTime', desc: '', args: []);
  }

  /// `Place`
  String get homePlace {
    return Intl.message('Place', name: 'homePlace', desc: '', args: []);
  }

  /// `Mode`
  String get homeMode {
    return Intl.message('Mode', name: 'homeMode', desc: '', args: []);
  }

  /// `{count, plural, =0{No one invited yet} =1{1 invited} other{{count} invited}}`
  String homeInvited(num count) {
    return Intl.plural(
      count,
      zero: 'No one invited yet',
      one: '1 invited',
      other: '$count invited',
      name: 'homeInvited',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =0{no agenda yet} =1{1 agenda item} other{{count} agenda items}}`
  String homeItems(num count) {
    return Intl.plural(
      count,
      zero: 'no agenda yet',
      one: '1 agenda item',
      other: '$count agenda items',
      name: 'homeItems',
      desc: '',
      args: [count],
    );
  }

  /// `Open Meeting`
  String get homeOpenMeeting {
    return Intl.message(
      'Open Meeting',
      name: 'homeOpenMeeting',
      desc: '',
      args: [],
    );
  }

  /// `View Agenda`
  String get homeViewAgenda {
    return Intl.message(
      'View Agenda',
      name: 'homeViewAgenda',
      desc: '',
      args: [],
    );
  }

  /// `Live Now`
  String get homeLiveNow {
    return Intl.message('Live Now', name: 'homeLiveNow', desc: '', args: []);
  }

  /// `{n} min`
  String homeLiveFor(Object n) {
    return Intl.message('$n min', name: 'homeLiveFor', desc: '', args: [n]);
  }

  /// `{count, plural, =0{Today} =1{Tomorrow} other{In {count} Days}}`
  String homeInDays(num count) {
    return Intl.plural(
      count,
      zero: 'Today',
      one: 'Tomorrow',
      other: 'In $count Days',
      name: 'homeInDays',
      desc: '',
      args: [count],
    );
  }

  /// `Hijri Date`
  String get homeHijri {
    return Intl.message('Hijri Date', name: 'homeHijri', desc: '', args: []);
  }

  /// `Needs Your Attention`
  String get homeAttention {
    return Intl.message(
      'Needs Your Attention',
      name: 'homeAttention',
      desc: '',
      args: [],
    );
  }

  /// `Meeting Vote`
  String get homeMeetingVote {
    return Intl.message(
      'Meeting Vote',
      name: 'homeMeetingVote',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 vote is open} other{{count} votes are open}}`
  String homeVotesOpen(num count) {
    return Intl.plural(
      count,
      one: '1 vote is open',
      other: '$count votes are open',
      name: 'homeVotesOpen',
      desc: '',
      args: [count],
    );
  }

  /// `Vote`
  String get homeVote {
    return Intl.message('Vote', name: 'homeVote', desc: '', args: []);
  }

  /// `Task`
  String get homeTask {
    return Intl.message('Task', name: 'homeTask', desc: '', args: []);
  }

  /// `Open`
  String get homeOpen {
    return Intl.message('Open', name: 'homeOpen', desc: '', args: []);
  }

  /// `Due {date}`
  String homeDue(Object date) {
    return Intl.message('Due $date', name: 'homeDue', desc: '', args: [date]);
  }

  /// `No due date`
  String get homeNoDue {
    return Intl.message('No due date', name: 'homeNoDue', desc: '', args: []);
  }

  /// `All Caught Up`
  String get homeCaughtTitle {
    return Intl.message(
      'All Caught Up',
      name: 'homeCaughtTitle',
      desc: '',
      args: [],
    );
  }

  /// `No votes or tasks are waiting for you.`
  String get homeCaughtSub {
    return Intl.message(
      'No votes or tasks are waiting for you.',
      name: 'homeCaughtSub',
      desc: '',
      args: [],
    );
  }

  /// `My Committees`
  String get homeMyCommittees {
    return Intl.message(
      'My Committees',
      name: 'homeMyCommittees',
      desc: '',
      args: [],
    );
  }

  /// `Calendar`
  String get homeCalendar {
    return Intl.message('Calendar', name: 'homeCalendar', desc: '', args: []);
  }

  /// `Next`
  String get homeNext {
    return Intl.message('Next', name: 'homeNext', desc: '', args: []);
  }

  /// `Next meeting`
  String get homeNextMeeting {
    return Intl.message(
      'Next meeting',
      name: 'homeNextMeeting',
      desc: '',
      args: [],
    );
  }

  /// `None set`
  String get homeNoNext {
    return Intl.message('None set', name: 'homeNoNext', desc: '', args: []);
  }

  /// `{count, plural, =1{1 member} other{{count} members}}`
  String homeMembers(num count) {
    return Intl.plural(
      count,
      one: '1 member',
      other: '$count members',
      name: 'homeMembers',
      desc: '',
      args: [count],
    );
  }

  /// `Meetings held in {year}`
  String homeHeldIn(Object year) {
    return Intl.message(
      'Meetings held in $year',
      name: 'homeHeldIn',
      desc: '',
      args: [year],
    );
  }

  /// `{held} of {total}`
  String homeHeldOf(Object held, Object total) {
    return Intl.message(
      '$held of $total',
      name: 'homeHeldOf',
      desc: '',
      args: [held, total],
    );
  }

  /// `No meetings this year yet`
  String get homeNoMeetingsYear {
    return Intl.message(
      'No meetings this year yet',
      name: 'homeNoMeetingsYear',
      desc: '',
      args: [],
    );
  }

  /// `Your Seat`
  String get homeYourSeat {
    return Intl.message('Your Seat', name: 'homeYourSeat', desc: '', args: []);
  }

  /// `Meetings`
  String get homeEMeet {
    return Intl.message('Meetings', name: 'homeEMeet', desc: '', args: []);
  }

  /// `Votes`
  String get homeEVote {
    return Intl.message('Votes', name: 'homeEVote', desc: '', args: []);
  }

  /// `Minutes`
  String get homeEMin {
    return Intl.message('Minutes', name: 'homeEMin', desc: '', args: []);
  }

  /// `No Committees Yet`
  String get homeEmptyTitle {
    return Intl.message(
      'No Committees Yet',
      name: 'homeEmptyTitle',
      desc: '',
      args: [],
    );
  }

  /// `When a committee secretary adds you, your committee shows here with its:`
  String get homeEmptySub {
    return Intl.message(
      'When a committee secretary adds you, your committee shows here with its:',
      name: 'homeEmptySub',
      desc: '',
      args: [],
    );
  }

  /// `Refresh`
  String get homeRefresh {
    return Intl.message('Refresh', name: 'homeRefresh', desc: '', args: []);
  }

  /// `While You Wait`
  String get homeHelpTitle {
    return Intl.message(
      'While You Wait',
      name: 'homeHelpTitle',
      desc: '',
      args: [],
    );
  }

  /// `Check Your Profile`
  String get homeH1 {
    return Intl.message(
      'Check Your Profile',
      name: 'homeH1',
      desc: '',
      args: [],
    );
  }

  /// `Your name, phone and email are what the secretary uses to add you.`
  String get homeH1s {
    return Intl.message(
      'Your name, phone and email are what the secretary uses to add you.',
      name: 'homeH1s',
      desc: '',
      args: [],
    );
  }

  /// `Turn On Notifications`
  String get homeH2 {
    return Intl.message(
      'Turn On Notifications',
      name: 'homeH2',
      desc: '',
      args: [],
    );
  }

  /// `So you hear about your first meeting invite right away.`
  String get homeH2s {
    return Intl.message(
      'So you hear about your first meeting invite right away.',
      name: 'homeH2s',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0{no meetings this month} =1{1 meeting this month} other{{count} meetings this month}}`
  String cmtMeetingsMonth(num count) {
    return Intl.plural(
      count,
      zero: 'no meetings this month',
      one: '1 meeting this month',
      other: '$count meetings this month',
      name: 'cmtMeetingsMonth',
      desc: '',
      args: [count],
    );
  }

  /// `All`
  String get cmtAll {
    return Intl.message('All', name: 'cmtAll', desc: '', args: []);
  }

  /// `Pull down to refresh the list.`
  String get cmtPullHint {
    return Intl.message(
      'Pull down to refresh the list.',
      name: 'cmtPullHint',
      desc: '',
      args: [],
    );
  }

  /// `No committees with this role.`
  String get cmtNoneInFilter {
    return Intl.message(
      'No committees with this role.',
      name: 'cmtNoneInFilter',
      desc: '',
      args: [],
    );
  }

  /// `Committee`
  String get cmtTitle {
    return Intl.message('Committee', name: 'cmtTitle', desc: '', args: []);
  }

  /// `Formed {date}`
  String cmtFormed(Object date) {
    return Intl.message(
      'Formed $date',
      name: 'cmtFormed',
      desc: '',
      args: [date],
    );
  }

  /// `{count, plural, =0{no leads} =1{1 lead} other{{count} leads}}`
  String cmtLeads(num count) {
    return Intl.plural(
      count,
      zero: 'no leads',
      one: '1 lead',
      other: '$count leads',
      name: 'cmtLeads',
      desc: '',
      args: [count],
    );
  }

  /// `{leads}, {members}`
  String cmtLeadsAndMembers(Object leads, Object members) {
    return Intl.message(
      '$leads, $members',
      name: 'cmtLeadsAndMembers',
      desc: '',
      args: [leads, members],
    );
  }

  /// `Meetings in {year}`
  String cmtMeetingsIn(Object year) {
    return Intl.message(
      'Meetings in $year',
      name: 'cmtMeetingsIn',
      desc: '',
      args: [year],
    );
  }

  /// `Next on {date}`
  String cmtNextOn(Object date) {
    return Intl.message(
      'Next on $date',
      name: 'cmtNextOn',
      desc: '',
      args: [date],
    );
  }

  /// `Next today at {time}`
  String cmtNextToday(Object time) {
    return Intl.message(
      'Next today at $time',
      name: 'cmtNextToday',
      desc: '',
      args: [time],
    );
  }

  /// `Nothing scheduled`
  String get cmtNoNext {
    return Intl.message(
      'Nothing scheduled',
      name: 'cmtNoNext',
      desc: '',
      args: [],
    );
  }

  /// `Circulations`
  String get cmtCirculations {
    return Intl.message(
      'Circulations',
      name: 'cmtCirculations',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for your vote`
  String get cmtWaitingVote {
    return Intl.message(
      'Waiting for your vote',
      name: 'cmtWaitingVote',
      desc: '',
      args: [],
    );
  }

  /// `Open for votes`
  String get cmtOpenVotes {
    return Intl.message(
      'Open for votes',
      name: 'cmtOpenVotes',
      desc: '',
      args: [],
    );
  }

  /// `None open`
  String get cmtNoneOpen {
    return Intl.message('None open', name: 'cmtNoneOpen', desc: '', args: []);
  }

  /// `Attendance`
  String get cmtAttendance {
    return Intl.message(
      'Attendance',
      name: 'cmtAttendance',
      desc: '',
      args: [],
    );
  }

  /// `{attended} of {held} attended`
  String cmtAttendedOf(Object attended, Object held) {
    return Intl.message(
      '$attended of $held attended',
      name: 'cmtAttendedOf',
      desc: '',
      args: [attended, held],
    );
  }

  /// `Committee average`
  String get cmtCommitteeAvg {
    return Intl.message(
      'Committee average',
      name: 'cmtCommitteeAvg',
      desc: '',
      args: [],
    );
  }

  /// `None held yet`
  String get cmtNoneHeld {
    return Intl.message(
      'None held yet',
      name: 'cmtNoneHeld',
      desc: '',
      args: [],
    );
  }

  /// `Committee sections`
  String get cmtSections {
    return Intl.message(
      'Committee sections',
      name: 'cmtSections',
      desc: '',
      args: [],
    );
  }

  /// `Overview`
  String get cmtOverview {
    return Intl.message('Overview', name: 'cmtOverview', desc: '', args: []);
  }

  /// `Goals`
  String get cmtGoals {
    return Intl.message('Goals', name: 'cmtGoals', desc: '', args: []);
  }

  /// `Documents`
  String get cmtDocs {
    return Intl.message('Documents', name: 'cmtDocs', desc: '', args: []);
  }

  /// `Lead Tools`
  String get cmtLeadTools {
    return Intl.message('Lead Tools', name: 'cmtLeadTools', desc: '', args: []);
  }

  /// `Tools`
  String get cmtTools {
    return Intl.message('Tools', name: 'cmtTools', desc: '', args: []);
  }

  /// `Description`
  String get cmtDescription {
    return Intl.message(
      'Description',
      name: 'cmtDescription',
      desc: '',
      args: [],
    );
  }

  /// `Committee Statement`
  String get cmtStatement {
    return Intl.message(
      'Committee Statement',
      name: 'cmtStatement',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0{No tasks yet} =1{1 task} other{{count} tasks}}`
  String cmtGoalTasks(num count) {
    return Intl.plural(
      count,
      zero: 'No tasks yet',
      one: '1 task',
      other: '$count tasks',
      name: 'cmtGoalTasks',
      desc: '',
      args: [count],
    );
  }

  /// `{pct}% of the time used`
  String cmtGoalTimeUsed(Object pct) {
    return Intl.message(
      '$pct% of the time used',
      name: 'cmtGoalTimeUsed',
      desc: '',
      args: [pct],
    );
  }

  /// `Past its date`
  String get cmtGoalOverdue {
    return Intl.message(
      'Past its date',
      name: 'cmtGoalOverdue',
      desc: '',
      args: [],
    );
  }

  /// `No date set`
  String get cmtGoalNoDate {
    return Intl.message(
      'No date set',
      name: 'cmtGoalNoDate',
      desc: '',
      args: [],
    );
  }

  /// `Time used`
  String get cmtGoalRing {
    return Intl.message('Time used', name: 'cmtGoalRing', desc: '', args: []);
  }

  /// `Not published yet`
  String get cmtDocNotPublished {
    return Intl.message(
      'Not published yet',
      name: 'cmtDocNotPublished',
      desc: '',
      args: [],
    );
  }

  /// `Attendance and Compliance`
  String get cmtToolCompliance {
    return Intl.message(
      'Attendance and Compliance',
      name: 'cmtToolCompliance',
      desc: '',
      args: [],
    );
  }

  /// `Each member against the rules`
  String get cmtToolComplianceSub {
    return Intl.message(
      'Each member against the rules',
      name: 'cmtToolComplianceSub',
      desc: '',
      args: [],
    );
  }

  /// `My Attendance`
  String get cmtToolMyAttendance {
    return Intl.message(
      'My Attendance',
      name: 'cmtToolMyAttendance',
      desc: '',
      args: [],
    );
  }

  /// `Your record against the rules`
  String get cmtToolMyAttendanceSub {
    return Intl.message(
      'Your record against the rules',
      name: 'cmtToolMyAttendanceSub',
      desc: '',
      args: [],
    );
  }

  /// `Annual Report`
  String get cmtToolReport {
    return Intl.message(
      'Annual Report',
      name: 'cmtToolReport',
      desc: '',
      args: [],
    );
  }

  /// `Meetings, decisions and tasks`
  String get cmtToolReportSub {
    return Intl.message(
      'Meetings, decisions and tasks',
      name: 'cmtToolReportSub',
      desc: '',
      args: [],
    );
  }

  /// `Workload`
  String get cmtToolWorkload {
    return Intl.message(
      'Workload',
      name: 'cmtToolWorkload',
      desc: '',
      args: [],
    );
  }

  /// `Tasks per member`
  String get cmtToolWorkloadSub {
    return Intl.message(
      'Tasks per member',
      name: 'cmtToolWorkloadSub',
      desc: '',
      args: [],
    );
  }

  /// `Recommendations`
  String get cmtToolRecs {
    return Intl.message(
      'Recommendations',
      name: 'cmtToolRecs',
      desc: '',
      args: [],
    );
  }

  /// `From sub-committees · you answer`
  String get cmtToolRecsLeadSub {
    return Intl.message(
      'From sub-committees · you answer',
      name: 'cmtToolRecsLeadSub',
      desc: '',
      args: [],
    );
  }

  /// `From sub-committees · to read`
  String get cmtToolRecsSub {
    return Intl.message(
      'From sub-committees · to read',
      name: 'cmtToolRecsSub',
      desc: '',
      args: [],
    );
  }

  /// `Search by name or job`
  String get cmtSearchMembers {
    return Intl.message(
      'Search by name or job',
      name: 'cmtSearchMembers',
      desc: '',
      args: [],
    );
  }

  /// `Leadership`
  String get cmtLeadership {
    return Intl.message(
      'Leadership',
      name: 'cmtLeadership',
      desc: '',
      args: [],
    );
  }

  /// `Call`
  String get cmtCall {
    return Intl.message('Call', name: 'cmtCall', desc: '', args: []);
  }

  /// `Email`
  String get cmtMail {
    return Intl.message('Email', name: 'cmtMail', desc: '', args: []);
  }

  /// `No one matches “{query}”.`
  String cmtNoMatch(Object query) {
    return Intl.message(
      'No one matches “$query”.',
      name: 'cmtNoMatch',
      desc: '',
      args: [query],
    );
  }

  /// `Clear search`
  String get cmtClearSearch {
    return Intl.message(
      'Clear search',
      name: 'cmtClearSearch',
      desc: '',
      args: [],
    );
  }

  /// `No members yet`
  String get cmtNoMembers {
    return Intl.message(
      'No members yet',
      name: 'cmtNoMembers',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0{No committees yet} =1{Meetings of your committee} other{Meetings across your {count} committees}}`
  String calSub(num count) {
    return Intl.plural(
      count,
      zero: 'No committees yet',
      one: 'Meetings of your committee',
      other: 'Meetings across your $count committees',
      name: 'calSub',
      desc: '',
      args: [count],
    );
  }

  /// `Go to Date`
  String get calGoTo {
    return Intl.message('Go to Date', name: 'calGoTo', desc: '', args: []);
  }

  /// `Previous month`
  String get calPrevMonth {
    return Intl.message(
      'Previous month',
      name: 'calPrevMonth',
      desc: '',
      args: [],
    );
  }

  /// `Next month`
  String get calNextMonth {
    return Intl.message('Next month', name: 'calNextMonth', desc: '', args: []);
  }

  /// `Choose a Month`
  String get calChooseMonth {
    return Intl.message(
      'Choose a Month',
      name: 'calChooseMonth',
      desc: '',
      args: [],
    );
  }

  /// `Pick a month, or change the year`
  String get calChooseMonthSub {
    return Intl.message(
      'Pick a month, or change the year',
      name: 'calChooseMonthSub',
      desc: '',
      args: [],
    );
  }

  /// `Open {month}`
  String calOpenMonth(Object month) {
    return Intl.message(
      'Open $month',
      name: 'calOpenMonth',
      desc: '',
      args: [month],
    );
  }

  /// `Show Day`
  String get calShowDay {
    return Intl.message('Show Day', name: 'calShowDay', desc: '', args: []);
  }

  /// `Tomorrow`
  String get calTomorrow {
    return Intl.message('Tomorrow', name: 'calTomorrow', desc: '', args: []);
  }

  /// `Next Meeting`
  String get calNextMeeting {
    return Intl.message(
      'Next Meeting',
      name: 'calNextMeeting',
      desc: '',
      args: [],
    );
  }

  /// `Meeting`
  String get calLegendMeeting {
    return Intl.message(
      'Meeting',
      name: 'calLegendMeeting',
      desc: '',
      args: [],
    );
  }

  /// `Weekend`
  String get calLegendWeekend {
    return Intl.message(
      'Weekend',
      name: 'calLegendWeekend',
      desc: '',
      args: [],
    );
  }

  /// `Show meetings of`
  String get calFilterBy {
    return Intl.message(
      'Show meetings of',
      name: 'calFilterBy',
      desc: '',
      args: [],
    );
  }

  /// `No Meetings on {day}`
  String calEmptyDay(Object day) {
    return Intl.message(
      'No Meetings on $day',
      name: 'calEmptyDay',
      desc: '',
      args: [day],
    );
  }

  /// `Days with a dot have meetings. Pick one to see them.`
  String get calEmptyHint {
    return Intl.message(
      'Days with a dot have meetings. Pick one to see them.',
      name: 'calEmptyHint',
      desc: '',
      args: [],
    );
  }

  /// `Next Meeting · {date}`
  String calNextOn(Object date) {
    return Intl.message(
      'Next Meeting · $date',
      name: 'calNextOn',
      desc: '',
      args: [date],
    );
  }

  /// `No meetings are coming up.`
  String get calNoUpcoming {
    return Intl.message(
      'No meetings are coming up.',
      name: 'calNoUpcoming',
      desc: '',
      args: [],
    );
  }

  /// `{day} · Today`
  String calDayToday(Object day) {
    return Intl.message(
      '$day · Today',
      name: 'calDayToday',
      desc: '',
      args: [day],
    );
  }

  /// `{count, plural, =1{In 1 min} other{In {count} min}}`
  String calInMinutes(num count) {
    return Intl.plural(
      count,
      one: 'In 1 min',
      other: 'In $count min',
      name: 'calInMinutes',
      desc: '',
      args: [count],
    );
  }

  /// `Live Now`
  String get calLiveNow {
    return Intl.message('Live Now', name: 'calLiveNow', desc: '', args: []);
  }

  /// `Minutes Published`
  String get calMinutesPublished {
    return Intl.message(
      'Minutes Published',
      name: 'calMinutesPublished',
      desc: '',
      args: [],
    );
  }

  /// `Committee Meetings`
  String get calCommitteeTitle {
    return Intl.message(
      'Committee Meetings',
      name: 'calCommitteeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Starts`
  String get mtStarts {
    return Intl.message('Starts', name: 'mtStarts', desc: '', args: []);
  }

  /// `Ends`
  String get mtEnds {
    return Intl.message('Ends', name: 'mtEnds', desc: '', args: []);
  }

  /// `Place`
  String get mtPlace {
    return Intl.message('Place', name: 'mtPlace', desc: '', args: []);
  }

  /// `Mode`
  String get mtMode {
    return Intl.message('Mode', name: 'mtMode', desc: '', args: []);
  }

  /// `Not set yet`
  String get mtNoPlace {
    return Intl.message('Not set yet', name: 'mtNoPlace', desc: '', args: []);
  }

  /// `{h} h {m} min`
  String mtDurHm(Object h, Object m) {
    return Intl.message('$h h $m min', name: 'mtDurHm', desc: '', args: [h, m]);
  }

  /// `{n, plural, one{1 hour} other{{n} hours}}`
  String mtHours(num n) {
    return Intl.plural(
      n,
      one: '1 hour',
      other: '$n hours',
      name: 'mtHours',
      desc: '',
      args: [n],
    );
  }

  /// `{n} min`
  String mtMins(Object n) {
    return Intl.message('$n min', name: 'mtMins', desc: '', args: [n]);
  }

  /// `Starts in`
  String get mtStartsIn {
    return Intl.message('Starts in', name: 'mtStartsIn', desc: '', args: []);
  }

  /// `{n, plural, one{min} other{min}}`
  String mtUnitMin(num n) {
    return Intl.plural(
      n,
      one: 'min',
      other: 'min',
      name: 'mtUnitMin',
      desc: '',
      args: [n],
    );
  }

  /// `{n, plural, one{hour} other{hours}}`
  String mtUnitHour(num n) {
    return Intl.plural(
      n,
      one: 'hour',
      other: 'hours',
      name: 'mtUnitHour',
      desc: '',
      args: [n],
    );
  }

  /// `{n, plural, one{day} other{days}}`
  String mtUnitDay(num n) {
    return Intl.plural(
      n,
      one: 'day',
      other: 'days',
      name: 'mtUnitDay',
      desc: '',
      args: [n],
    );
  }

  /// `Running for`
  String get mtLiveFor {
    return Intl.message('Running for', name: 'mtLiveFor', desc: '', args: []);
  }

  /// `Attendance`
  String get mtAttendance {
    return Intl.message('Attendance', name: 'mtAttendance', desc: '', args: []);
  }

  /// `attended`
  String get mtAttended {
    return Intl.message('attended', name: 'mtAttended', desc: '', args: []);
  }

  /// `Status`
  String get mtStatus {
    return Intl.message('Status', name: 'mtStatus', desc: '', args: []);
  }

  /// `Check In`
  String get mtCheckIn {
    return Intl.message('Check In', name: 'mtCheckIn', desc: '', args: []);
  }

  /// `Checked in {time}`
  String mtCheckedIn(Object time) {
    return Intl.message(
      'Checked in $time',
      name: 'mtCheckedIn',
      desc: '',
      args: [time],
    );
  }

  /// `Join Online`
  String get mtJoinOnline {
    return Intl.message(
      'Join Online',
      name: 'mtJoinOnline',
      desc: '',
      args: [],
    );
  }

  /// `Join as Host`
  String get mtJoinHost {
    return Intl.message('Join as Host', name: 'mtJoinHost', desc: '', args: []);
  }

  /// `Show Hall QR`
  String get mtHallQr {
    return Intl.message('Show Hall QR', name: 'mtHallQr', desc: '', args: []);
  }

  /// `Sign Minutes`
  String get mtSignMinutes {
    return Intl.message(
      'Sign Minutes',
      name: 'mtSignMinutes',
      desc: '',
      args: [],
    );
  }

  /// `View Minutes`
  String get mtViewMinutes {
    return Intl.message(
      'View Minutes',
      name: 'mtViewMinutes',
      desc: '',
      args: [],
    );
  }

  /// `Download`
  String get mtDownload {
    return Intl.message('Download', name: 'mtDownload', desc: '', args: []);
  }

  /// `Can’t attend?`
  String get mtCantAttend {
    return Intl.message(
      'Can’t attend?',
      name: 'mtCantAttend',
      desc: '',
      args: [],
    );
  }

  /// `Ask to be excused`
  String get mtAskExcused {
    return Intl.message(
      'Ask to be excused',
      name: 'mtAskExcused',
      desc: '',
      args: [],
    );
  }

  /// `Your absence request`
  String get mtExcuseState {
    return Intl.message(
      'Your absence request',
      name: 'mtExcuseState',
      desc: '',
      args: [],
    );
  }

  /// `{n, plural, =0{No requests} one{1 request} other{{n} requests}}`
  String mtRequestsN(num n) {
    return Intl.plural(
      n,
      zero: 'No requests',
      one: '1 request',
      other: '$n requests',
      name: 'mtRequestsN',
      desc: '',
      args: [n],
    );
  }

  /// `waiting for you`
  String get mtNeedsYou {
    return Intl.message(
      'waiting for you',
      name: 'mtNeedsYou',
      desc: '',
      args: [],
    );
  }

  /// `Manage`
  String get mtManage {
    return Intl.message('Manage', name: 'mtManage', desc: '', args: []);
  }

  /// `Review`
  String get mtReview {
    return Intl.message('Review', name: 'mtReview', desc: '', args: []);
  }

  /// `{n, plural, one{1 decision} other{{n} decisions}}`
  String mtDecisionsN(num n) {
    return Intl.plural(
      n,
      one: '1 decision',
      other: '$n decisions',
      name: 'mtDecisionsN',
      desc: '',
      args: [n],
    );
  }

  /// `View`
  String get mtView {
    return Intl.message('View', name: 'mtView', desc: '', args: []);
  }

  /// `Agenda`
  String get mtAgenda {
    return Intl.message('Agenda', name: 'mtAgenda', desc: '', args: []);
  }

  /// `People`
  String get mtPeople {
    return Intl.message('People', name: 'mtPeople', desc: '', args: []);
  }

  /// `Files`
  String get mtFiles {
    return Intl.message('Files', name: 'mtFiles', desc: '', args: []);
  }

  /// `Votes`
  String get mtVotes {
    return Intl.message('Votes', name: 'mtVotes', desc: '', args: []);
  }

  /// `Manage`
  String get mtManageTab {
    return Intl.message('Manage', name: 'mtManageTab', desc: '', args: []);
  }

  /// `Decisions`
  String get mtDecisions {
    return Intl.message('Decisions', name: 'mtDecisions', desc: '', args: []);
  }

  /// `Minutes`
  String get mtMinutes {
    return Intl.message('Minutes', name: 'mtMinutes', desc: '', args: []);
  }

  /// `Meeting sections`
  String get mtSections {
    return Intl.message(
      'Meeting sections',
      name: 'mtSections',
      desc: '',
      args: [],
    );
  }

  /// `{n, plural, one{1 item} other{{n} items}}`
  String mtItems(num n) {
    return Intl.plural(
      n,
      one: '1 item',
      other: '$n items',
      name: 'mtItems',
      desc: '',
      args: [n],
    );
  }

  /// `First up`
  String get mtFirstUp {
    return Intl.message('First up', name: 'mtFirstUp', desc: '', args: []);
  }

  /// `Now`
  String get mtNowOn {
    return Intl.message('Now', name: 'mtNowOn', desc: '', args: []);
  }

  /// `No agenda yet`
  String get mtNoAgenda {
    return Intl.message(
      'No agenda yet',
      name: 'mtNoAgenda',
      desc: '',
      args: [],
    );
  }

  /// `Items show here once the secretary adds them.`
  String get mtNoAgendaSub {
    return Intl.message(
      'Items show here once the secretary adds them.',
      name: 'mtNoAgendaSub',
      desc: '',
      args: [],
    );
  }

  /// `{n, plural, one{1 comment} other{{n} comments}}`
  String mtComments(num n) {
    return Intl.plural(
      n,
      one: '1 comment',
      other: '$n comments',
      name: 'mtComments',
      desc: '',
      args: [n],
    );
  }

  /// `{n} invited`
  String mtInvitedN(Object n) {
    return Intl.message('$n invited', name: 'mtInvitedN', desc: '', args: [n]);
  }

  /// `present`
  String get mtPresent {
    return Intl.message('present', name: 'mtPresent', desc: '', args: []);
  }

  /// `Checked in`
  String get mtCheckedInL {
    return Intl.message('Checked in', name: 'mtCheckedInL', desc: '', args: []);
  }

  /// `Excused`
  String get mtExcused {
    return Intl.message('Excused', name: 'mtExcused', desc: '', args: []);
  }

  /// `Not yet`
  String get mtNotYet {
    return Intl.message('Not yet', name: 'mtNotYet', desc: '', args: []);
  }

  /// `Absent`
  String get mtAbsent {
    return Intl.message('Absent', name: 'mtAbsent', desc: '', args: []);
  }

  /// `Attended`
  String get mtAttendedL {
    return Intl.message('Attended', name: 'mtAttendedL', desc: '', args: []);
  }

  /// `Online`
  String get mtOnline {
    return Intl.message('Online', name: 'mtOnline', desc: '', args: []);
  }

  /// `In the hall`
  String get mtInHall {
    return Intl.message('In the hall', name: 'mtInHall', desc: '', args: []);
  }

  /// `You`
  String get mtYou {
    return Intl.message('You', name: 'mtYou', desc: '', args: []);
  }

  /// `Members`
  String get mtMembers {
    return Intl.message('Members', name: 'mtMembers', desc: '', args: []);
  }

  /// `Guests`
  String get mtGuests {
    return Intl.message('Guests', name: 'mtGuests', desc: '', args: []);
  }

  /// `Suggested`
  String get mtSuggested {
    return Intl.message('Suggested', name: 'mtSuggested', desc: '', args: []);
  }

  /// `No attendees yet`
  String get mtNoPeople {
    return Intl.message(
      'No attendees yet',
      name: 'mtNoPeople',
      desc: '',
      args: [],
    );
  }

  /// `No files yet`
  String get mtNoFiles {
    return Intl.message('No files yet', name: 'mtNoFiles', desc: '', args: []);
  }

  /// `Meeting papers show here when they are shared.`
  String get mtNoFilesSub {
    return Intl.message(
      'Meeting papers show here when they are shared.',
      name: 'mtNoFilesSub',
      desc: '',
      args: [],
    );
  }

  /// `Not published`
  String get mtNotPublished {
    return Intl.message(
      'Not published',
      name: 'mtNotPublished',
      desc: '',
      args: [],
    );
  }

  /// `Discussions`
  String get mtDiscussions {
    return Intl.message(
      'Discussions',
      name: 'mtDiscussions',
      desc: '',
      args: [],
    );
  }

  /// `Each vote opens when the chair reaches its item. You will get a notice.`
  String get mtVotesNote {
    return Intl.message(
      'Each vote opens when the chair reaches its item. You will get a notice.',
      name: 'mtVotesNote',
      desc: '',
      args: [],
    );
  }

  /// `No votes in this meeting`
  String get mtNoVotes {
    return Intl.message(
      'No votes in this meeting',
      name: 'mtNoVotes',
      desc: '',
      args: [],
    );
  }

  /// `Votes show here when the secretary adds them.`
  String get mtNoVotesSub {
    return Intl.message(
      'Votes show here when the secretary adds them.',
      name: 'mtNoVotesSub',
      desc: '',
      args: [],
    );
  }

  /// `Vote Now`
  String get mtVoteNow {
    return Intl.message('Vote Now', name: 'mtVoteNow', desc: '', args: []);
  }

  /// `You voted: {option}`
  String mtYouVoted(Object option) {
    return Intl.message(
      'You voted: $option',
      name: 'mtYouVoted',
      desc: '',
      args: [option],
    );
  }

  /// `Results`
  String get mtResults {
    return Intl.message('Results', name: 'mtResults', desc: '', args: []);
  }

  /// `Not open yet`
  String get mtPollPending {
    return Intl.message(
      'Not open yet',
      name: 'mtPollPending',
      desc: '',
      args: [],
    );
  }

  /// `Open now`
  String get mtPollOpen {
    return Intl.message('Open now', name: 'mtPollOpen', desc: '', args: []);
  }

  /// `Closed`
  String get mtPollClosed {
    return Intl.message('Closed', name: 'mtPollClosed', desc: '', args: []);
  }

  /// `Nothing needs you`
  String get mtNoRequests {
    return Intl.message(
      'Nothing needs you',
      name: 'mtNoRequests',
      desc: '',
      args: [],
    );
  }

  /// `Requests for this meeting show here.`
  String get mtNoRequestsSub {
    return Intl.message(
      'Requests for this meeting show here.',
      name: 'mtNoRequestsSub',
      desc: '',
      args: [],
    );
  }

  /// `No decisions yet`
  String get mtNoDecisions {
    return Intl.message(
      'No decisions yet',
      name: 'mtNoDecisions',
      desc: '',
      args: [],
    );
  }

  /// `The minutes are not ready yet`
  String get mtNoMinutes {
    return Intl.message(
      'The minutes are not ready yet',
      name: 'mtNoMinutes',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get mtToday {
    return Intl.message('Today', name: 'mtToday', desc: '', args: []);
  }

  /// `Tomorrow`
  String get mtTomorrow {
    return Intl.message('Tomorrow', name: 'mtTomorrow', desc: '', args: []);
  }

  /// `Live now`
  String get mtLive {
    return Intl.message('Live now', name: 'mtLive', desc: '', args: []);
  }

  /// `Attendees`
  String get mtAttendees {
    return Intl.message('Attendees', name: 'mtAttendees', desc: '', args: []);
  }

  /// `Live Meeting`
  String get lvTitle {
    return Intl.message('Live Meeting', name: 'lvTitle', desc: '', args: []);
  }

  /// `Live`
  String get lvLive {
    return Intl.message('Live', name: 'lvLive', desc: '', args: []);
  }

  /// `Reconnecting…`
  String get lvReconnecting {
    return Intl.message(
      'Reconnecting…',
      name: 'lvReconnecting',
      desc: '',
      args: [],
    );
  }

  /// `Offline`
  String get lvOffline {
    return Intl.message('Offline', name: 'lvOffline', desc: '', args: []);
  }

  /// `Live updates are off. Tap to reconnect.`
  String get lvOff {
    return Intl.message(
      'Live updates are off. Tap to reconnect.',
      name: 'lvOff',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get lvRetry {
    return Intl.message('Retry', name: 'lvRetry', desc: '', args: []);
  }

  /// `Quorum met: {present} of {required}`
  String lvQuorumMet(Object present, Object required) {
    return Intl.message(
      'Quorum met: $present of $required',
      name: 'lvQuorumMet',
      desc: '',
      args: [present, required],
    );
  }

  /// `No quorum: {present} of {required}`
  String lvQuorumNotMet(Object present, Object required) {
    return Intl.message(
      'No quorum: $present of $required',
      name: 'lvQuorumNotMet',
      desc: '',
      args: [present, required],
    );
  }

  /// `{present} present of {required} required`
  String lvQuorumSub(Object present, Object required) {
    return Intl.message(
      '$present present of $required required',
      name: 'lvQuorumSub',
      desc: '',
      args: [present, required],
    );
  }

  /// `{n} present`
  String lvPresentN(Object n) {
    return Intl.message('$n present', name: 'lvPresentN', desc: '', args: [n]);
  }

  /// `The committee has no quorum rule.`
  String get lvNoRule {
    return Intl.message(
      'The committee has no quorum rule.',
      name: 'lvNoRule',
      desc: '',
      args: [],
    );
  }

  /// `{n} in the hall`
  String lvInHallN(Object n) {
    return Intl.message(
      '$n in the hall',
      name: 'lvInHallN',
      desc: '',
      args: [n],
    );
  }

  /// `{n} online`
  String lvRemoteN(Object n) {
    return Intl.message('$n online', name: 'lvRemoteN', desc: '', args: [n]);
  }

  /// `Met`
  String get lvMet {
    return Intl.message('Met', name: 'lvMet', desc: '', args: []);
  }

  /// `Not Met`
  String get lvNotMet {
    return Intl.message('Not Met', name: 'lvNotMet', desc: '', args: []);
  }

  /// `The chair has to attend for the quorum to count.`
  String get lvChairReq {
    return Intl.message(
      'The chair has to attend for the quorum to count.',
      name: 'lvChairReq',
      desc: '',
      args: [],
    );
  }

  /// `Your presence is required for quorum.`
  String get lvChairReqYou {
    return Intl.message(
      'Your presence is required for quorum.',
      name: 'lvChairReqYou',
      desc: '',
      args: [],
    );
  }

  /// `On Screen`
  String get lvOnScreen {
    return Intl.message('On Screen', name: 'lvOnScreen', desc: '', args: []);
  }

  /// `Running`
  String get lvRunning {
    return Intl.message('Running', name: 'lvRunning', desc: '', args: []);
  }

  /// `Paused`
  String get lvPaused {
    return Intl.message('Paused', name: 'lvPaused', desc: '', args: []);
  }

  /// `Over time`
  String get lvOver {
    return Intl.message('Over time', name: 'lvOver', desc: '', args: []);
  }

  /// `of {time}`
  String lvOf(Object time) {
    return Intl.message('of $time', name: 'lvOf', desc: '', args: [time]);
  }

  /// `elapsed`
  String get lvElapsed {
    return Intl.message('elapsed', name: 'lvElapsed', desc: '', args: []);
  }

  /// `Next:`
  String get lvNext {
    return Intl.message('Next:', name: 'lvNext', desc: '', args: []);
  }

  /// `No agenda item on screen`
  String get lvNoItem {
    return Intl.message(
      'No agenda item on screen',
      name: 'lvNoItem',
      desc: '',
      args: [],
    );
  }

  /// `The chair puts the first item on screen when the quorum is met.`
  String get lvNoItemSub {
    return Intl.message(
      'The chair puts the first item on screen when the quorum is met.',
      name: 'lvNoItemSub',
      desc: '',
      args: [],
    );
  }

  /// `1 Min Less`
  String get lvLess {
    return Intl.message('1 Min Less', name: 'lvLess', desc: '', args: []);
  }

  /// `Start`
  String get lvStart {
    return Intl.message('Start', name: 'lvStart', desc: '', args: []);
  }

  /// `Pause`
  String get lvPause {
    return Intl.message('Pause', name: 'lvPause', desc: '', args: []);
  }

  /// `Reset`
  String get lvReset {
    return Intl.message('Reset', name: 'lvReset', desc: '', args: []);
  }

  /// `1 Min More`
  String get lvMore {
    return Intl.message('1 Min More', name: 'lvMore', desc: '', args: []);
  }

  /// `Change Item`
  String get lvChange {
    return Intl.message('Change Item', name: 'lvChange', desc: '', args: []);
  }

  /// `Clear the Screen`
  String get lvClear {
    return Intl.message(
      'Clear the Screen',
      name: 'lvClear',
      desc: '',
      args: [],
    );
  }

  /// `Put an Item on Screen`
  String get lvPutOn {
    return Intl.message(
      'Put an Item on Screen',
      name: 'lvPutOn',
      desc: '',
      args: [],
    );
  }

  /// `Speaking`
  String get lvSpeaking {
    return Intl.message('Speaking', name: 'lvSpeaking', desc: '', args: []);
  }

  /// `{time} each`
  String lvEach(Object time) {
    return Intl.message('$time each', name: 'lvEach', desc: '', args: [time]);
  }

  /// `Left`
  String get lvLeft {
    return Intl.message('Left', name: 'lvLeft', desc: '', args: []);
  }

  /// `of`
  String get lvOfShort {
    return Intl.message('of', name: 'lvOfShort', desc: '', args: []);
  }

  /// `End Turn`
  String get lvEndTurn {
    return Intl.message('End Turn', name: 'lvEndTurn', desc: '', args: []);
  }

  /// `Next Speaker`
  String get lvNextSpk {
    return Intl.message('Next Speaker', name: 'lvNextSpk', desc: '', args: []);
  }

  /// `Nobody has the floor`
  String get lvNobody {
    return Intl.message(
      'Nobody has the floor',
      name: 'lvNobody',
      desc: '',
      args: [],
    );
  }

  /// `Ask to speak and the chair gives you the floor in turn.`
  String get lvNobodySub {
    return Intl.message(
      'Ask to speak and the chair gives you the floor in turn.',
      name: 'lvNobodySub',
      desc: '',
      args: [],
    );
  }

  /// `You have the floor`
  String get lvYourTurn {
    return Intl.message(
      'You have the floor',
      name: 'lvYourTurn',
      desc: '',
      args: [],
    );
  }

  /// `Speak now. The chair sees your time.`
  String get lvYourTurnSub {
    return Intl.message(
      'Speak now. The chair sees your time.',
      name: 'lvYourTurnSub',
      desc: '',
      args: [],
    );
  }

  /// `Speak now. The chair sees your time, and {name} speaks next.`
  String lvYourTurnNext(Object name) {
    return Intl.message(
      'Speak now. The chair sees your time, and $name speaks next.',
      name: 'lvYourTurnNext',
      desc: '',
      args: [name],
    );
  }

  /// `left of {time}`
  String lvLeftOf(Object time) {
    return Intl.message(
      'left of $time',
      name: 'lvLeftOf',
      desc: '',
      args: [time],
    );
  }

  /// `No time limit`
  String get lvNoLimitTurn {
    return Intl.message(
      'No time limit',
      name: 'lvNoLimitTurn',
      desc: '',
      args: [],
    );
  }

  /// `Waiting`
  String get lvWaiting {
    return Intl.message('Waiting', name: 'lvWaiting', desc: '', args: []);
  }

  /// `Per Speaker: {time}`
  String lvPerSpk(Object time) {
    return Intl.message(
      'Per Speaker: $time',
      name: 'lvPerSpk',
      desc: '',
      args: [time],
    );
  }

  /// `No limit`
  String get lvNoLimit {
    return Intl.message('No limit', name: 'lvNoLimit', desc: '', args: []);
  }

  /// `Point of Order`
  String get lvPoo {
    return Intl.message('Point of Order', name: 'lvPoo', desc: '', args: []);
  }

  /// `You`
  String get lvYou {
    return Intl.message('You', name: 'lvYou', desc: '', args: []);
  }

  /// `Give the floor`
  String get lvGiveFloor {
    return Intl.message(
      'Give the floor',
      name: 'lvGiveFloor',
      desc: '',
      args: [],
    );
  }

  /// `More actions`
  String get lvMoreActions {
    return Intl.message(
      'More actions',
      name: 'lvMoreActions',
      desc: '',
      args: [],
    );
  }

  /// `You are number {n} in the queue`
  String lvYourPlace(Object n) {
    return Intl.message(
      'You are number $n in the queue',
      name: 'lvYourPlace',
      desc: '',
      args: [n],
    );
  }

  /// `The chair gives the floor in turn.`
  String get lvSentWait {
    return Intl.message(
      'The chair gives the floor in turn.',
      name: 'lvSentWait',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw`
  String get lvWithdraw {
    return Intl.message('Withdraw', name: 'lvWithdraw', desc: '', args: []);
  }

  /// `Ask to Speak`
  String get lvAsk {
    return Intl.message('Ask to Speak', name: 'lvAsk', desc: '', args: []);
  }

  /// `In the hall`
  String get lvInHall {
    return Intl.message('In the hall', name: 'lvInHall', desc: '', args: []);
  }

  /// `Online`
  String get lvOnlineL {
    return Intl.message('Online', name: 'lvOnlineL', desc: '', args: []);
  }

  /// `Member`
  String get lvMember {
    return Intl.message('Member', name: 'lvMember', desc: '', args: []);
  }

  /// `A vote was opened`
  String get lvVoteOpened {
    return Intl.message(
      'A vote was opened',
      name: 'lvVoteOpened',
      desc: '',
      args: [],
    );
  }

  /// `Vote`
  String get lvVote {
    return Intl.message('Vote', name: 'lvVote', desc: '', args: []);
  }

  /// `Online Meeting`
  String get lvOnline {
    return Intl.message('Online Meeting', name: 'lvOnline', desc: '', args: []);
  }

  /// `{n} in the call`
  String lvInCall(Object n) {
    return Intl.message(
      '$n in the call',
      name: 'lvInCall',
      desc: '',
      args: [n],
    );
  }

  /// `You have not joined yet`
  String get lvNotJoined {
    return Intl.message(
      'You have not joined yet',
      name: 'lvNotJoined',
      desc: '',
      args: [],
    );
  }

  /// `Join`
  String get lvJoin {
    return Intl.message('Join', name: 'lvJoin', desc: '', args: []);
  }

  /// `Join as Host`
  String get lvJoinHost {
    return Intl.message('Join as Host', name: 'lvJoinHost', desc: '', args: []);
  }

  /// `Open`
  String get lvOpen {
    return Intl.message('Open', name: 'lvOpen', desc: '', args: []);
  }

  /// `Collapse`
  String get lvCollapse {
    return Intl.message('Collapse', name: 'lvCollapse', desc: '', args: []);
  }

  /// `Host`
  String get lvHost {
    return Intl.message('Host', name: 'lvHost', desc: '', args: []);
  }

  /// `Listen Only`
  String get lvListenOnly {
    return Intl.message(
      'Listen Only',
      name: 'lvListenOnly',
      desc: '',
      args: [],
    );
  }

  /// `Connected`
  String get lvConnected {
    return Intl.message('Connected', name: 'lvConnected', desc: '', args: []);
  }

  /// `Suspended`
  String get lvSuspended {
    return Intl.message('Suspended', name: 'lvSuspended', desc: '', args: []);
  }

  /// `Not connected`
  String get lvNotConnected {
    return Intl.message(
      'Not connected',
      name: 'lvNotConnected',
      desc: '',
      args: [],
    );
  }

  /// `Item on Screen`
  String get lvPickTitle {
    return Intl.message(
      'Item on Screen',
      name: 'lvPickTitle',
      desc: '',
      args: [],
    );
  }

  /// `Everyone in the hall and online sees it`
  String get lvPickSub {
    return Intl.message(
      'Everyone in the hall and online sees it',
      name: 'lvPickSub',
      desc: '',
      args: [],
    );
  }

  /// `Put on Screen`
  String get lvPutOnScreen {
    return Intl.message(
      'Put on Screen',
      name: 'lvPutOnScreen',
      desc: '',
      args: [],
    );
  }

  /// `Time per Speaker`
  String get lvLimitTitle {
    return Intl.message(
      'Time per Speaker',
      name: 'lvLimitTitle',
      desc: '',
      args: [],
    );
  }

  /// `Now {time}`
  String lvLimitSub(Object time) {
    return Intl.message(
      'Now $time',
      name: 'lvLimitSub',
      desc: '',
      args: [time],
    );
  }

  /// `Applies to the next speakers.`
  String get lvLimitHint {
    return Intl.message(
      'Applies to the next speakers.',
      name: 'lvLimitHint',
      desc: '',
      args: [],
    );
  }

  /// `Set`
  String get lvSet {
    return Intl.message('Set', name: 'lvSet', desc: '', args: []);
  }

  /// `{n} min`
  String lvMinN(Object n) {
    return Intl.message('$n min', name: 'lvMinN', desc: '', args: [n]);
  }

  /// `Request to Speak`
  String get lvRowTitle {
    return Intl.message(
      'Request to Speak',
      name: 'lvRowTitle',
      desc: '',
      args: [],
    );
  }

  /// `A point of order goes before the others`
  String get lvRowSub {
    return Intl.message(
      'A point of order goes before the others',
      name: 'lvRowSub',
      desc: '',
      args: [],
    );
  }

  /// `Give the Floor`
  String get lvGiveFloorT {
    return Intl.message(
      'Give the Floor',
      name: 'lvGiveFloorT',
      desc: '',
      args: [],
    );
  }

  /// `{name} speaks now and the timer starts.`
  String lvGiveFloorS(Object name) {
    return Intl.message(
      '$name speaks now and the timer starts.',
      name: 'lvGiveFloorS',
      desc: '',
      args: [name],
    );
  }

  /// `Skip`
  String get lvSkip {
    return Intl.message('Skip', name: 'lvSkip', desc: '', args: []);
  }

  /// `Their turn is passed over and recorded as skipped.`
  String get lvSkipS {
    return Intl.message(
      'Their turn is passed over and recorded as skipped.',
      name: 'lvSkipS',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw Their Request`
  String get lvWithdrawFor {
    return Intl.message(
      'Withdraw Their Request',
      name: 'lvWithdrawFor',
      desc: '',
      args: [],
    );
  }

  /// `As if they withdrew it themselves, for example when they leave.`
  String get lvWithdrawForS {
    return Intl.message(
      'As if they withdrew it themselves, for example when they leave.',
      name: 'lvWithdrawForS',
      desc: '',
      args: [],
    );
  }

  /// `Reset this item’s timer?`
  String get lvResetQ {
    return Intl.message(
      'Reset this item’s timer?',
      name: 'lvResetQ',
      desc: '',
      args: [],
    );
  }

  /// `The time spent so far will be cleared.`
  String get lvResetSub {
    return Intl.message(
      'The time spent so far will be cleared.',
      name: 'lvResetSub',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get lvCancel {
    return Intl.message('Cancel', name: 'lvCancel', desc: '', args: []);
  }

  /// `Done`
  String get lvDone {
    return Intl.message('Done', name: 'lvDone', desc: '', args: []);
  }

  /// `On screen now`
  String get lvNowOn {
    return Intl.message('On screen now', name: 'lvNowOn', desc: '', args: []);
  }

  /// `Votes and Polls`
  String get vtTitle {
    return Intl.message('Votes and Polls', name: 'vtTitle', desc: '', args: []);
  }

  /// `Votes sections`
  String get vtSections {
    return Intl.message(
      'Votes sections',
      name: 'vtSections',
      desc: '',
      args: [],
    );
  }

  /// `Awaiting You`
  String get vtAwaiting {
    return Intl.message('Awaiting You', name: 'vtAwaiting', desc: '', args: []);
  }

  /// `You Voted`
  String get vtVoted {
    return Intl.message('You Voted', name: 'vtVoted', desc: '', args: []);
  }

  /// `Results`
  String get vtResults {
    return Intl.message('Results', name: 'vtResults', desc: '', args: []);
  }

  /// `Polls`
  String get vtPolls {
    return Intl.message('Polls', name: 'vtPolls', desc: '', args: []);
  }

  /// `Published Results`
  String get vtPublished {
    return Intl.message(
      'Published Results',
      name: 'vtPublished',
      desc: '',
      args: [],
    );
  }

  /// `{n} voted`
  String vtVotedN(Object n) {
    return Intl.message('$n voted', name: 'vtVotedN', desc: '', args: [n]);
  }

  /// `Opened at {time}`
  String vtOpenedAt(Object time) {
    return Intl.message(
      'Opened at $time',
      name: 'vtOpenedAt',
      desc: '',
      args: [time],
    );
  }

  /// `Open`
  String get vtOpen {
    return Intl.message('Open', name: 'vtOpen', desc: '', args: []);
  }

  /// `Closed`
  String get vtClosed {
    return Intl.message('Closed', name: 'vtClosed', desc: '', args: []);
  }

  /// `Draft`
  String get vtDraft {
    return Intl.message('Draft', name: 'vtDraft', desc: '', args: []);
  }

  /// `Live`
  String get vtLive {
    return Intl.message('Live', name: 'vtLive', desc: '', args: []);
  }

  /// `Your Vote`
  String get vtYourVote {
    return Intl.message('Your Vote', name: 'vtYourVote', desc: '', args: []);
  }

  /// `Vote`
  String get vtVote {
    return Intl.message('Vote', name: 'vtVote', desc: '', args: []);
  }

  /// `Edit Vote`
  String get vtEditVote {
    return Intl.message('Edit Vote', name: 'vtEditVote', desc: '', args: []);
  }

  /// `Your vote is recorded`
  String get vtRecorded {
    return Intl.message(
      'Your vote is recorded',
      name: 'vtRecorded',
      desc: '',
      args: [],
    );
  }

  /// `Voting ended`
  String get vtEnded {
    return Intl.message('Voting ended', name: 'vtEnded', desc: '', args: []);
  }

  /// `Not open yet`
  String get vtNotYet {
    return Intl.message('Not open yet', name: 'vtNotYet', desc: '', args: []);
  }

  /// `Who Voted`
  String get vtWhoVoted {
    return Intl.message('Who Voted', name: 'vtWhoVoted', desc: '', args: []);
  }

  /// `Members can't see this yet. It shows to them once it is opened.`
  String get vtDraftNote {
    return Intl.message(
      'Members can\'t see this yet. It shows to them once it is opened.',
      name: 'vtDraftNote',
      desc: '',
      args: [],
    );
  }

  /// `Choose another option to change your vote while it is open.`
  String get vtEditHint {
    return Intl.message(
      'Choose another option to change your vote while it is open.',
      name: 'vtEditHint',
      desc: '',
      args: [],
    );
  }

  /// `Reason`
  String get vtReason {
    return Intl.message('Reason', name: 'vtReason', desc: '', args: []);
  }

  /// `Why do you object or abstain?`
  String get vtReasonHint {
    return Intl.message(
      'Why do you object or abstain?',
      name: 'vtReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `Decided by the Chair`
  String get vtByChair {
    return Intl.message(
      'Decided by the Chair',
      name: 'vtByChair',
      desc: '',
      args: [],
    );
  }

  /// `votes`
  String get vtVoteUnit {
    return Intl.message('votes', name: 'vtVoteUnit', desc: '', args: []);
  }

  /// `No one chose this`
  String get vtNoVoters {
    return Intl.message(
      'No one chose this',
      name: 'vtNoVoters',
      desc: '',
      args: [],
    );
  }

  /// `No votes for this meeting`
  String get vtEmptyT {
    return Intl.message(
      'No votes for this meeting',
      name: 'vtEmptyT',
      desc: '',
      args: [],
    );
  }

  /// `Polls will appear here when opened, and their results once published.`
  String get vtEmptyS {
    return Intl.message(
      'Polls will appear here when opened, and their results once published.',
      name: 'vtEmptyS',
      desc: '',
      args: [],
    );
  }

  /// `No polls yet`
  String get vtNoPolls {
    return Intl.message('No polls yet', name: 'vtNoPolls', desc: '', args: []);
  }

  /// `Polls show here once the chair opens them.`
  String get vtNoPollsSub {
    return Intl.message(
      'Polls show here once the chair opens them.',
      name: 'vtNoPollsSub',
      desc: '',
      args: [],
    );
  }

  /// `No results yet`
  String get vtNoResults {
    return Intl.message(
      'No results yet',
      name: 'vtNoResults',
      desc: '',
      args: [],
    );
  }

  /// `Results show here once they are published.`
  String get vtNoResultsSub {
    return Intl.message(
      'Results show here once they are published.',
      name: 'vtNoResultsSub',
      desc: '',
      args: [],
    );
  }

  /// `Passed`
  String get vtPassed {
    return Intl.message('Passed', name: 'vtPassed', desc: '', args: []);
  }

  /// `Rejected`
  String get vtRejected {
    return Intl.message('Rejected', name: 'vtRejected', desc: '', args: []);
  }

  /// `Tied`
  String get vtTied {
    return Intl.message('Tied', name: 'vtTied', desc: '', args: []);
  }

  /// `Published result`
  String get vtPublishedKick {
    return Intl.message(
      'Published result',
      name: 'vtPublishedKick',
      desc: '',
      args: [],
    );
  }

  /// `You`
  String get vtYou {
    return Intl.message('You', name: 'vtYou', desc: '', args: []);
  }

  /// `Couldn't load the voters.`
  String get vtVotersLoadFail {
    return Intl.message(
      'Couldn\'t load the voters.',
      name: 'vtVotersLoadFail',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get vtRetry {
    return Intl.message('Retry', name: 'vtRetry', desc: '', args: []);
  }

  /// `Unpublished`
  String get rdUnpublished {
    return Intl.message(
      'Unpublished',
      name: 'rdUnpublished',
      desc: '',
      args: [],
    );
  }

  /// `{n} reservations`
  String rdReservationsN(Object n) {
    return Intl.message(
      '$n reservations',
      name: 'rdReservationsN',
      desc: '',
      args: [n],
    );
  }

  /// `Your reservation`
  String get rdYourRes {
    return Intl.message(
      'Your reservation',
      name: 'rdYourRes',
      desc: '',
      args: [],
    );
  }

  /// `Who reserved and why`
  String get rdWhoRes {
    return Intl.message(
      'Who reserved and why',
      name: 'rdWhoRes',
      desc: '',
      args: [],
    );
  }

  /// `Reserve`
  String get rdReserve {
    return Intl.message('Reserve', name: 'rdReserve', desc: '', args: []);
  }

  /// `Withdraw`
  String get rdWithdraw {
    return Intl.message('Withdraw', name: 'rdWithdraw', desc: '', args: []);
  }

  /// `Cancel`
  String get rdCancel {
    return Intl.message('Cancel', name: 'rdCancel', desc: '', args: []);
  }

  /// `Reserve on This Decision?`
  String get rdReserveQ {
    return Intl.message(
      'Reserve on This Decision?',
      name: 'rdReserveQ',
      desc: '',
      args: [],
    );
  }

  /// `Why do you reserve?`
  String get rdReserveWhy {
    return Intl.message(
      'Why do you reserve?',
      name: 'rdReserveWhy',
      desc: '',
      args: [],
    );
  }

  /// `The chair and the secretary see your reason.`
  String get rdLeadsSee {
    return Intl.message(
      'The chair and the secretary see your reason.',
      name: 'rdLeadsSee',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw your reservation?`
  String get rdWithdrawQ {
    return Intl.message(
      'Withdraw your reservation?',
      name: 'rdWithdrawQ',
      desc: '',
      args: [],
    );
  }

  /// `Your reservation was recorded`
  String get rdReserved {
    return Intl.message(
      'Your reservation was recorded',
      name: 'rdReserved',
      desc: '',
      args: [],
    );
  }

  /// `Your reservation was withdrawn`
  String get rdWithdrawn {
    return Intl.message(
      'Your reservation was withdrawn',
      name: 'rdWithdrawn',
      desc: '',
      args: [],
    );
  }

  /// `No decisions yet`
  String get rdNoDecisions {
    return Intl.message(
      'No decisions yet',
      name: 'rdNoDecisions',
      desc: '',
      args: [],
    );
  }

  /// `Decisions taken in this meeting will show here.`
  String get rdNoDecisionsSub {
    return Intl.message(
      'Decisions taken in this meeting will show here.',
      name: 'rdNoDecisionsSub',
      desc: '',
      args: [],
    );
  }

  /// `Minutes`
  String get rdMinutes {
    return Intl.message('Minutes', name: 'rdMinutes', desc: '', args: []);
  }

  /// `Open the minutes`
  String get rdOpenMin {
    return Intl.message(
      'Open the minutes',
      name: 'rdOpenMin',
      desc: '',
      args: [],
    );
  }

  /// `approved`
  String get rdApprovedW {
    return Intl.message('approved', name: 'rdApprovedW', desc: '', args: []);
  }

  /// `{a} of {n} approved`
  String rdApprovedOf(Object a, Object n) {
    return Intl.message(
      '$a of $n approved',
      name: 'rdApprovedOf',
      desc: '',
      args: [a, n],
    );
  }

  /// `{n} rejected`
  String rdRejectedN(Object n) {
    return Intl.message(
      '$n rejected',
      name: 'rdRejectedN',
      desc: '',
      args: [n],
    );
  }

  /// `{n} pending`
  String rdPendingN(Object n) {
    return Intl.message('$n pending', name: 'rdPendingN', desc: '', args: [n]);
  }

  /// `Answer by {date}`
  String rdAnswerBy(Object date) {
    return Intl.message(
      'Answer by $date',
      name: 'rdAnswerBy',
      desc: '',
      args: [date],
    );
  }

  /// `The deadline for answering has passed.`
  String get rdClosed {
    return Intl.message(
      'The deadline for answering has passed.',
      name: 'rdClosed',
      desc: '',
      args: [],
    );
  }

  /// `Confirmed. Answers are closed.`
  String get rdConfirmedClosed {
    return Intl.message(
      'Confirmed. Answers are closed.',
      name: 'rdConfirmedClosed',
      desc: '',
      args: [],
    );
  }

  /// `The chair approves after the other members.`
  String get rdChairLast {
    return Intl.message(
      'The chair approves after the other members.',
      name: 'rdChairLast',
      desc: '',
      args: [],
    );
  }

  /// `Confirmed`
  String get rdConfirmed {
    return Intl.message('Confirmed', name: 'rdConfirmed', desc: '', args: []);
  }

  /// `Under Review`
  String get rdUnderReview {
    return Intl.message(
      'Under Review',
      name: 'rdUnderReview',
      desc: '',
      args: [],
    );
  }

  /// `Your answer`
  String get rdYourAnswer {
    return Intl.message(
      'Your answer',
      name: 'rdYourAnswer',
      desc: '',
      args: [],
    );
  }

  /// `You approved`
  String get rdYouApproved {
    return Intl.message(
      'You approved',
      name: 'rdYouApproved',
      desc: '',
      args: [],
    );
  }

  /// `You rejected`
  String get rdYouRejected {
    return Intl.message(
      'You rejected',
      name: 'rdYouRejected',
      desc: '',
      args: [],
    );
  }

  /// `No answer yet`
  String get rdNoAnswer {
    return Intl.message(
      'No answer yet',
      name: 'rdNoAnswer',
      desc: '',
      args: [],
    );
  }

  /// `No answer yet`
  String get rdNoAnswerOther {
    return Intl.message(
      'No answer yet',
      name: 'rdNoAnswerOther',
      desc: '',
      args: [],
    );
  }

  /// `You can approve once the other members have answered. You can reject at any time.`
  String get rdChairWaits {
    return Intl.message(
      'You can approve once the other members have answered. You can reject at any time.',
      name: 'rdChairWaits',
      desc: '',
      args: [],
    );
  }

  /// `Reject`
  String get rdReject {
    return Intl.message('Reject', name: 'rdReject', desc: '', args: []);
  }

  /// `Approve`
  String get rdApprove {
    return Intl.message('Approve', name: 'rdApprove', desc: '', args: []);
  }

  /// `Members' answers`
  String get rdAnswers {
    return Intl.message(
      'Members\' answers',
      name: 'rdAnswers',
      desc: '',
      args: [],
    );
  }

  /// `Approved`
  String get rdApprovedState {
    return Intl.message(
      'Approved',
      name: 'rdApprovedState',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get rdRejectedState {
    return Intl.message(
      'Rejected',
      name: 'rdRejectedState',
      desc: '',
      args: [],
    );
  }

  /// `Reject the Minutes?`
  String get rdRejectMinQ {
    return Intl.message(
      'Reject the Minutes?',
      name: 'rdRejectMinQ',
      desc: '',
      args: [],
    );
  }

  /// `What should be corrected?`
  String get rdFixWhat {
    return Intl.message(
      'What should be corrected?',
      name: 'rdFixWhat',
      desc: '',
      args: [],
    );
  }

  /// `You approved the minutes`
  String get rdMinApproved {
    return Intl.message(
      'You approved the minutes',
      name: 'rdMinApproved',
      desc: '',
      args: [],
    );
  }

  /// `Your rejection was sent`
  String get rdMinRejected {
    return Intl.message(
      'Your rejection was sent',
      name: 'rdMinRejected',
      desc: '',
      args: [],
    );
  }

  /// `Your reason: {reason}`
  String rdYourReason(Object reason) {
    return Intl.message(
      'Your reason: $reason',
      name: 'rdYourReason',
      desc: '',
      args: [reason],
    );
  }

  /// `Recommendations`
  String get rdRecs {
    return Intl.message('Recommendations', name: 'rdRecs', desc: '', args: []);
  }

  /// `{n} in total`
  String rdTotalN(Object n) {
    return Intl.message('$n in total', name: 'rdTotalN', desc: '', args: [n]);
  }

  /// `No recommendations yet`
  String get rdNoneYet {
    return Intl.message(
      'No recommendations yet',
      name: 'rdNoneYet',
      desc: '',
      args: [],
    );
  }

  /// `{n} to answer`
  String rdToAnswerN(Object n) {
    return Intl.message(
      '$n to answer',
      name: 'rdToAnswerN',
      desc: '',
      args: [n],
    );
  }

  /// `Parent committee`
  String get rdParentL {
    return Intl.message(
      'Parent committee',
      name: 'rdParentL',
      desc: '',
      args: [],
    );
  }

  /// `This committee`
  String get rdThisOne {
    return Intl.message(
      'This committee',
      name: 'rdThisOne',
      desc: '',
      args: [],
    );
  }

  /// `Sub-committees ({n})`
  String rdSubsL(Object n) {
    return Intl.message(
      'Sub-committees ($n)',
      name: 'rdSubsL',
      desc: '',
      args: [n],
    );
  }

  /// `Raise a Recommendation`
  String get rdRaise {
    return Intl.message(
      'Raise a Recommendation',
      name: 'rdRaise',
      desc: '',
      args: [],
    );
  }

  /// `To {name}`
  String rdToName(Object name) {
    return Intl.message('To $name', name: 'rdToName', desc: '', args: [name]);
  }

  /// `From {name}`
  String rdFromName(Object name) {
    return Intl.message(
      'From $name',
      name: 'rdFromName',
      desc: '',
      args: [name],
    );
  }

  /// `Received`
  String get rdReceived {
    return Intl.message('Received', name: 'rdReceived', desc: '', args: []);
  }

  /// `Raised by Us`
  String get rdRaisedTab {
    return Intl.message(
      'Raised by Us',
      name: 'rdRaisedTab',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get rdPending {
    return Intl.message('Pending', name: 'rdPending', desc: '', args: []);
  }

  /// `Approved`
  String get rdApprovedRec {
    return Intl.message('Approved', name: 'rdApprovedRec', desc: '', args: []);
  }

  /// `Rejected`
  String get rdRejectedRec {
    return Intl.message('Rejected', name: 'rdRejectedRec', desc: '', args: []);
  }

  /// `Withdrawn`
  String get rdWithdrawnRec {
    return Intl.message(
      'Withdrawn',
      name: 'rdWithdrawnRec',
      desc: '',
      args: [],
    );
  }

  /// `Raised by {name}`
  String rdRaisedBy(Object name) {
    return Intl.message(
      'Raised by $name',
      name: 'rdRaisedBy',
      desc: '',
      args: [name],
    );
  }

  /// `Answered by {name}`
  String rdAnsweredBy(Object name) {
    return Intl.message(
      'Answered by $name',
      name: 'rdAnsweredBy',
      desc: '',
      args: [name],
    );
  }

  /// `Waiting for the parent committee`
  String get rdWaitParent {
    return Intl.message(
      'Waiting for the parent committee',
      name: 'rdWaitParent',
      desc: '',
      args: [],
    );
  }

  /// `No recommendations`
  String get rdEmptyT {
    return Intl.message(
      'No recommendations',
      name: 'rdEmptyT',
      desc: '',
      args: [],
    );
  }

  /// `Recommendations raised to or from this committee will show here.`
  String get rdEmptyS {
    return Intl.message(
      'Recommendations raised to or from this committee will show here.',
      name: 'rdEmptyS',
      desc: '',
      args: [],
    );
  }

  /// `This committee has no parent or sub-committees.`
  String get rdNoTree {
    return Intl.message(
      'This committee has no parent or sub-committees.',
      name: 'rdNoTree',
      desc: '',
      args: [],
    );
  }

  /// `Nothing received yet`
  String get rdNoReceived {
    return Intl.message(
      'Nothing received yet',
      name: 'rdNoReceived',
      desc: '',
      args: [],
    );
  }

  /// `Nothing raised yet`
  String get rdNoRaised {
    return Intl.message(
      'Nothing raised yet',
      name: 'rdNoRaised',
      desc: '',
      args: [],
    );
  }

  /// `Title`
  String get rdTitleL {
    return Intl.message('Title', name: 'rdTitleL', desc: '', args: []);
  }

  /// `Details (optional)`
  String get rdDetailsL {
    return Intl.message(
      'Details (optional)',
      name: 'rdDetailsL',
      desc: '',
      args: [],
    );
  }

  /// `The parent committee sees the title and the details.`
  String get rdDetailsHint {
    return Intl.message(
      'The parent committee sees the title and the details.',
      name: 'rdDetailsHint',
      desc: '',
      args: [],
    );
  }

  /// `Raise`
  String get rdRaiseGo {
    return Intl.message('Raise', name: 'rdRaiseGo', desc: '', args: []);
  }

  /// `The recommendation was raised`
  String get rdRaisedDone {
    return Intl.message(
      'The recommendation was raised',
      name: 'rdRaisedDone',
      desc: '',
      args: [],
    );
  }

  /// `Approve This Recommendation?`
  String get rdApproveRecQ {
    return Intl.message(
      'Approve This Recommendation?',
      name: 'rdApproveRecQ',
      desc: '',
      args: [],
    );
  }

  /// `Reject This Recommendation?`
  String get rdRejectRecQ {
    return Intl.message(
      'Reject This Recommendation?',
      name: 'rdRejectRecQ',
      desc: '',
      args: [],
    );
  }

  /// `A note for the sub-committee (optional)`
  String get rdNoteL {
    return Intl.message(
      'A note for the sub-committee (optional)',
      name: 'rdNoteL',
      desc: '',
      args: [],
    );
  }

  /// `The sub-committee sees your answer and this note.`
  String get rdNoteHint {
    return Intl.message(
      'The sub-committee sees your answer and this note.',
      name: 'rdNoteHint',
      desc: '',
      args: [],
    );
  }

  /// `Your answer was sent`
  String get rdAnswerSent {
    return Intl.message(
      'Your answer was sent',
      name: 'rdAnswerSent',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw this recommendation?`
  String get rdWithdrawRecQ {
    return Intl.message(
      'Withdraw this recommendation?',
      name: 'rdWithdrawRecQ',
      desc: '',
      args: [],
    );
  }

  /// `The parent committee will no longer see it.`
  String get rdWithdrawRecS {
    return Intl.message(
      'The parent committee will no longer see it.',
      name: 'rdWithdrawRecS',
      desc: '',
      args: [],
    );
  }

  /// `The recommendation was withdrawn`
  String get rdRecWithdrawn {
    return Intl.message(
      'The recommendation was withdrawn',
      name: 'rdRecWithdrawn',
      desc: '',
      args: [],
    );
  }

  /// `More decisions`
  String get crMore {
    return Intl.message('More decisions', name: 'crMore', desc: '', args: []);
  }

  /// `Closes in`
  String get crClosesIn {
    return Intl.message('Closes in', name: 'crClosesIn', desc: '', args: []);
  }

  /// `Vote now`
  String get crVoteNow {
    return Intl.message('Vote now', name: 'crVoteNow', desc: '', args: []);
  }

  /// `You haven't voted yet`
  String get crYouNotVoted {
    return Intl.message(
      'You haven\'t voted yet',
      name: 'crYouNotVoted',
      desc: '',
      args: [],
    );
  }

  /// `{n} decisions`
  String crCountN(Object n) {
    return Intl.message('$n decisions', name: 'crCountN', desc: '', args: [n]);
  }

  /// `{n} awaiting your vote`
  String crAwaitingN(Object n) {
    return Intl.message(
      '$n awaiting your vote',
      name: 'crAwaitingN',
      desc: '',
      args: [n],
    );
  }

  /// `Vote on decisions without a meeting`
  String get crSub {
    return Intl.message(
      'Vote on decisions without a meeting',
      name: 'crSub',
      desc: '',
      args: [],
    );
  }

  /// `Show decisions`
  String get crFilterBy {
    return Intl.message(
      'Show decisions',
      name: 'crFilterBy',
      desc: '',
      args: [],
    );
  }

  /// `No decisions with this status`
  String get crEmptyFilter {
    return Intl.message(
      'No decisions with this status',
      name: 'crEmptyFilter',
      desc: '',
      args: [],
    );
  }

  /// `Check your connection and try again.`
  String get crNfS {
    return Intl.message(
      'Check your connection and try again.',
      name: 'crNfS',
      desc: '',
      args: [],
    );
  }

  /// `Days`
  String get crDays {
    return Intl.message('Days', name: 'crDays', desc: '', args: []);
  }

  /// `Hours`
  String get crHours {
    return Intl.message('Hours', name: 'crHours', desc: '', args: []);
  }

  /// `Minutes`
  String get crMinutes {
    return Intl.message('Minutes', name: 'crMinutes', desc: '', args: []);
  }

  /// `{d}d {h}h`
  String crLeftDH(Object d, Object h) {
    return Intl.message(
      '${d}d ${h}h',
      name: 'crLeftDH',
      desc: '',
      args: [d, h],
    );
  }

  /// `{h}h {m}m`
  String crLeftHM(Object h, Object m) {
    return Intl.message(
      '${h}h ${m}m',
      name: 'crLeftHM',
      desc: '',
      args: [h, m],
    );
  }

  /// `{m}m`
  String crLeftM(Object m) {
    return Intl.message('${m}m', name: 'crLeftM', desc: '', args: [m]);
  }

  /// `Deadline · {time}`
  String crDeadlineAt(Object time) {
    return Intl.message(
      'Deadline · $time',
      name: 'crDeadlineAt',
      desc: '',
      args: [time],
    );
  }

  /// `Closed · {outcome}`
  String crClosedOn(Object outcome) {
    return Intl.message(
      'Closed · $outcome',
      name: 'crClosedOn',
      desc: '',
      args: [outcome],
    );
  }

  /// `Approval`
  String get crApproval {
    return Intl.message('Approval', name: 'crApproval', desc: '', args: []);
  }

  /// `{a} of {b} approve`
  String crApproveOf(Object a, Object b) {
    return Intl.message(
      '$a of $b approve',
      name: 'crApproveOf',
      desc: '',
      args: [a, b],
    );
  }

  /// `Not a voter`
  String get crNotVoterT {
    return Intl.message('Not a voter', name: 'crNotVoterT', desc: '', args: []);
  }

  /// `Voting closed`
  String get crClosedT {
    return Intl.message('Voting closed', name: 'crClosedT', desc: '', args: []);
  }

  /// `Tap to open`
  String get crOpenFile {
    return Intl.message('Tap to open', name: 'crOpenFile', desc: '', args: []);
  }

  /// `No votes yet`
  String get crNoReasons {
    return Intl.message(
      'No votes yet',
      name: 'crNoReasons',
      desc: '',
      args: [],
    );
  }

  /// `This week`
  String get rpThisWeek {
    return Intl.message('This week', name: 'rpThisWeek', desc: '', args: []);
  }

  /// `Done this year`
  String get rpDoneYear {
    return Intl.message(
      'Done this year',
      name: 'rpDoneYear',
      desc: '',
      args: [],
    );
  }

  /// `Due this week`
  String get rpDueWeek {
    return Intl.message('Due this week', name: 'rpDueWeek', desc: '', args: []);
  }

  /// `{open} open · {overdue} overdue · {soon} due this week`
  String rpTasksSub(Object open, Object overdue, Object soon) {
    return Intl.message(
      '$open open · $overdue overdue · $soon due this week',
      name: 'rpTasksSub',
      desc: '',
      args: [open, overdue, soon],
    );
  }

  /// `Your tasks in this committee`
  String get rpYourTasks {
    return Intl.message(
      'Your tasks in this committee',
      name: 'rpYourTasks',
      desc: '',
      args: [],
    );
  }

  /// `Tasks per member`
  String get rpPerMember {
    return Intl.message(
      'Tasks per member',
      name: 'rpPerMember',
      desc: '',
      args: [],
    );
  }

  /// `{n} open tasks`
  String rpOpenTasksN(Object n) {
    return Intl.message(
      '$n open tasks',
      name: 'rpOpenTasksN',
      desc: '',
      args: [n],
    );
  }

  /// `Overdue · Due {date}`
  String rpOverdueDue(Object date) {
    return Intl.message(
      'Overdue · Due $date',
      name: 'rpOverdueDue',
      desc: '',
      args: [date],
    );
  }

  /// `{n} meetings held`
  String rpHeldN(Object n) {
    return Intl.message(
      '$n meetings held',
      name: 'rpHeldN',
      desc: '',
      args: [n],
    );
  }

  /// `{n} at risk`
  String rpAtRiskN(Object n) {
    return Intl.message('$n at risk', name: 'rpAtRiskN', desc: '', args: [n]);
  }

  /// `Your attendance this year`
  String get rpYourAttendance {
    return Intl.message(
      'Your attendance this year',
      name: 'rpYourAttendance',
      desc: '',
      args: [],
    );
  }

  /// `At risk`
  String get rpAtRisk {
    return Intl.message('At risk', name: 'rpAtRisk', desc: '', args: []);
  }

  /// `No one is near the absence limit`
  String get rpNoneAtRisk {
    return Intl.message(
      'No one is near the absence limit',
      name: 'rpNoneAtRisk',
      desc: '',
      args: [],
    );
  }

  /// `Previous year`
  String get rpPrevYear {
    return Intl.message(
      'Previous year',
      name: 'rpPrevYear',
      desc: '',
      args: [],
    );
  }

  /// `Next year`
  String get rpNextYear {
    return Intl.message('Next year', name: 'rpNextYear', desc: '', args: []);
  }

  /// `Year`
  String get rpYear {
    return Intl.message('Year', name: 'rpYear', desc: '', args: []);
  }

  /// `Report sections`
  String get rpSections {
    return Intl.message(
      'Report sections',
      name: 'rpSections',
      desc: '',
      args: [],
    );
  }

  /// `Open tasks`
  String get rpOpenTasks {
    return Intl.message('Open tasks', name: 'rpOpenTasks', desc: '', args: []);
  }

  /// `Overdue tasks`
  String get rpOverdueTasks {
    return Intl.message(
      'Overdue tasks',
      name: 'rpOverdueTasks',
      desc: '',
      args: [],
    );
  }

  /// `Overdue decisions`
  String get rpOverdueDecisions {
    return Intl.message(
      'Overdue decisions',
      name: 'rpOverdueDecisions',
      desc: '',
      args: [],
    );
  }

  /// `Approved by circulation`
  String get rpApprovedCirc {
    return Intl.message(
      'Approved by circulation',
      name: 'rpApprovedCirc',
      desc: '',
      args: [],
    );
  }

  /// `Meetings held`
  String get rpMeetingsHeld {
    return Intl.message(
      'Meetings held',
      name: 'rpMeetingsHeld',
      desc: '',
      args: [],
    );
  }

  /// `Attendance`
  String get rpAttendance {
    return Intl.message('Attendance', name: 'rpAttendance', desc: '', args: []);
  }

  /// `Carried out`
  String get rpCarriedOut {
    return Intl.message(
      'Carried out',
      name: 'rpCarriedOut',
      desc: '',
      args: [],
    );
  }

  /// `Meetings, decisions and tasks`
  String get rpMeetingsInsights {
    return Intl.message(
      'Meetings, decisions and tasks',
      name: 'rpMeetingsInsights',
      desc: '',
      args: [],
    );
  }

  /// `No meetings this year`
  String get rpNoMeetings {
    return Intl.message(
      'No meetings this year',
      name: 'rpNoMeetings',
      desc: '',
      args: [],
    );
  }

  /// `No decisions this year`
  String get rpNoDecisions {
    return Intl.message(
      'No decisions this year',
      name: 'rpNoDecisions',
      desc: '',
      args: [],
    );
  }

  /// `No decisions by circulation this year`
  String get rpNoCircs {
    return Intl.message(
      'No decisions by circulation this year',
      name: 'rpNoCircs',
      desc: '',
      args: [],
    );
  }

  /// `Decisions`
  String get rpDecisionsTab {
    return Intl.message(
      'Decisions',
      name: 'rpDecisionsTab',
      desc: '',
      args: [],
    );
  }

  /// `Meetings`
  String get rpMeetingsTab {
    return Intl.message('Meetings', name: 'rpMeetingsTab', desc: '', args: []);
  }

  /// `Circulations`
  String get rpCircsTab {
    return Intl.message('Circulations', name: 'rpCircsTab', desc: '', args: []);
  }

  /// `{done} of {total} tasks done · {overdue} overdue`
  String rpTasksOverdueTail(Object done, Object total, Object overdue) {
    return Intl.message(
      '$done of $total tasks done · $overdue overdue',
      name: 'rpTasksOverdueTail',
      desc: '',
      args: [done, total, overdue],
    );
  }

  /// `No open tasks`
  String get rpNoTasksMember {
    return Intl.message(
      'No open tasks',
      name: 'rpNoTasksMember',
      desc: '',
      args: [],
    );
  }

  /// `{held} of {min}`
  String rpVsMinimum(Object held, Object min) {
    return Intl.message(
      '$held of $min',
      name: 'rpVsMinimum',
      desc: '',
      args: [held, min],
    );
  }

  /// `now`
  String get ntNow {
    return Intl.message('now', name: 'ntNow', desc: '', args: []);
  }

  /// `{n} new updates`
  String ntNewN(Object n) {
    return Intl.message('$n new updates', name: 'ntNewN', desc: '', args: [n]);
  }

  /// `All marked as seen`
  String get ntAllSeen {
    return Intl.message(
      'All marked as seen',
      name: 'ntAllSeen',
      desc: '',
      args: [],
    );
  }

  /// `{n} this week`
  String ntWeekN(Object n) {
    return Intl.message('$n this week', name: 'ntWeekN', desc: '', args: [n]);
  }

  /// `All caught up`
  String get ntCaughtUp {
    return Intl.message(
      'All caught up',
      name: 'ntCaughtUp',
      desc: '',
      args: [],
    );
  }

  /// `Nothing new yet`
  String get ntNothingNew {
    return Intl.message(
      'Nothing new yet',
      name: 'ntNothingNew',
      desc: '',
      args: [],
    );
  }

  /// `Updating…`
  String get ntUpdating {
    return Intl.message('Updating…', name: 'ntUpdating', desc: '', args: []);
  }

  /// `Checking for new notifications`
  String get ntLoadT {
    return Intl.message(
      'Checking for new notifications',
      name: 'ntLoadT',
      desc: '',
      args: [],
    );
  }

  /// `Notifications will appear here as they arrive.`
  String get ntEmptyS {
    return Intl.message(
      'Notifications will appear here as they arrive.',
      name: 'ntEmptyS',
      desc: '',
      args: [],
    );
  }

  /// `Pull down to refresh`
  String get ntPull {
    return Intl.message(
      'Pull down to refresh',
      name: 'ntPull',
      desc: '',
      args: [],
    );
  }

  /// `New`
  String get ntNew {
    return Intl.message('New', name: 'ntNew', desc: '', args: []);
  }

  /// `Push alerts for every update`
  String get stPushOn {
    return Intl.message(
      'Push alerts for every update',
      name: 'stPushOn',
      desc: '',
      args: [],
    );
  }

  /// `Off · no push alerts on your phone`
  String get stPushOff {
    return Intl.message(
      'Off · no push alerts on your phone',
      name: 'stPushOff',
      desc: '',
      args: [],
    );
  }

  /// `Could not save the change. Try again.`
  String get stSaveFail {
    return Intl.message(
      'Could not save the change. Try again.',
      name: 'stSaveFail',
      desc: '',
      args: [],
    );
  }

  /// `Dark mode`
  String get stDarkMode {
    return Intl.message('Dark mode', name: 'stDarkMode', desc: '', args: []);
  }

  /// `Light mode`
  String get stLightMode {
    return Intl.message('Light mode', name: 'stLightMode', desc: '', args: []);
  }

  /// `Dark colours, easier at night`
  String get stDarkOn {
    return Intl.message(
      'Dark colours, easier at night',
      name: 'stDarkOn',
      desc: '',
      args: [],
    );
  }

  /// `Light colours`
  String get stDarkOff {
    return Intl.message('Light colours', name: 'stDarkOff', desc: '', args: []);
  }

  /// `Call support`
  String get stCallSupport {
    return Intl.message(
      'Call support',
      name: 'stCallSupport',
      desc: '',
      args: [],
    );
  }

  /// `Choose the app language`
  String get stLangSub {
    return Intl.message(
      'Choose the app language',
      name: 'stLangSub',
      desc: '',
      args: [],
    );
  }

  /// `Arabic · right to left`
  String get stLangArSub {
    return Intl.message(
      'Arabic · right to left',
      name: 'stLangArSub',
      desc: '',
      args: [],
    );
  }

  /// `Left to right`
  String get stLangEnSub {
    return Intl.message(
      'Left to right',
      name: 'stLangEnSub',
      desc: '',
      args: [],
    );
  }

  /// `Powered by`
  String get stPoweredBy {
    return Intl.message('Powered by', name: 'stPoweredBy', desc: '', args: []);
  }

  /// `Version {version}`
  String stVersion(Object version) {
    return Intl.message(
      'Version $version',
      name: 'stVersion',
      desc: '',
      args: [version],
    );
  }

  /// `Not saved`
  String get stNotSaved {
    return Intl.message('Not saved', name: 'stNotSaved', desc: '', args: []);
  }

  /// `Saving your photo…`
  String get stSavingPhoto {
    return Intl.message(
      'Saving your photo…',
      name: 'stSavingPhoto',
      desc: '',
      args: [],
    );
  }

  /// `1 change`
  String get stOneChange {
    return Intl.message('1 change', name: 'stOneChange', desc: '', args: []);
  }

  /// `Save Changes`
  String get stSave {
    return Intl.message('Save Changes', name: 'stSave', desc: '', args: []);
  }

  /// `Changes saved`
  String get stSaved {
    return Intl.message('Changes saved', name: 'stSaved', desc: '', args: []);
  }

  /// `Photo updated`
  String get stPhotoSaved {
    return Intl.message(
      'Photo updated',
      name: 'stPhotoSaved',
      desc: '',
      args: [],
    );
  }

  /// `Meeting Management System`
  String get tbProduct {
    return Intl.message(
      'Meeting Management System',
      name: 'tbProduct',
      desc: '',
      args: [],
    );
  }

  /// `Main`
  String get tbMain {
    return Intl.message('Main', name: 'tbMain', desc: '', args: []);
  }

  /// `My Work`
  String get tbMyWork {
    return Intl.message('My Work', name: 'tbMyWork', desc: '', args: []);
  }

  /// `Account`
  String get tbAccount {
    return Intl.message('Account', name: 'tbAccount', desc: '', args: []);
  }

  /// `Committees`
  String get tbCommittees {
    return Intl.message('Committees', name: 'tbCommittees', desc: '', args: []);
  }

  /// `Collapse menu`
  String get tbCollapse {
    return Intl.message(
      'Collapse menu',
      name: 'tbCollapse',
      desc: '',
      args: [],
    );
  }

  /// `Expand menu`
  String get tbExpand {
    return Intl.message('Expand menu', name: 'tbExpand', desc: '', args: []);
  }

  /// `Live Meeting`
  String get auLive {
    return Intl.message('Live Meeting', name: 'auLive', desc: '', args: []);
  }

  /// `Reports`
  String get auReports {
    return Intl.message('Reports', name: 'auReports', desc: '', args: []);
  }

  /// `Live, Secure Meetings`
  String get auKicker {
    return Intl.message(
      'Live, Secure Meetings',
      name: 'auKicker',
      desc: '',
      args: [],
    );
  }

  /// `Every Committee, Meeting and Vote in One Place`
  String get auHeadline {
    return Intl.message(
      'Every Committee, Meeting and Vote in One Place',
      name: 'auHeadline',
      desc: '',
      args: [],
    );
  }

  /// `Check in, follow the agenda live, vote, and sign the minutes, from your tablet or phone.`
  String get auHeadSub {
    return Intl.message(
      'Check in, follow the agenda live, vote, and sign the minutes, from your tablet or phone.',
      name: 'auHeadSub',
      desc: '',
      args: [],
    );
  }

  /// `Secure by Design`
  String get auFeatSecure {
    return Intl.message(
      'Secure by Design',
      name: 'auFeatSecure',
      desc: '',
      args: [],
    );
  }

  /// `Live Meetings`
  String get auFeatLive {
    return Intl.message(
      'Live Meetings',
      name: 'auFeatLive',
      desc: '',
      args: [],
    );
  }

  /// `Arabic and English`
  String get auFeatLang {
    return Intl.message(
      'Arabic and English',
      name: 'auFeatLang',
      desc: '',
      args: [],
    );
  }

  /// `Secure Sign-In`
  String get auSecureSignIn {
    return Intl.message(
      'Secure Sign-In',
      name: 'auSecureSignIn',
      desc: '',
      args: [],
    );
  }

  /// `More options`
  String get moreOptions {
    return Intl.message(
      'More options',
      name: 'moreOptions',
      desc: '',
      args: [],
    );
  }

  /// `Appearance`
  String get appearance {
    return Intl.message('Appearance', name: 'appearance', desc: '', args: []);
  }

  /// `Light`
  String get themeLight {
    return Intl.message('Light', name: 'themeLight', desc: '', args: []);
  }

  /// `Dark`
  String get themeDark {
    return Intl.message('Dark', name: 'themeDark', desc: '', args: []);
  }

  /// `System`
  String get themeSystem {
    return Intl.message('System', name: 'themeSystem', desc: '', args: []);
  }

  /// `Loading`
  String get loading {
    return Intl.message('Loading', name: 'loading', desc: '', args: []);
  }

  /// `Widget gallery`
  String get dsGalleryTitle {
    return Intl.message(
      'Widget gallery',
      name: 'dsGalleryTitle',
      desc: '',
      args: [],
    );
  }

  /// `Buttons`
  String get dsGalButtons {
    return Intl.message('Buttons', name: 'dsGalButtons', desc: '', args: []);
  }

  /// `Inputs`
  String get dsGalInputs {
    return Intl.message('Inputs', name: 'dsGalInputs', desc: '', args: []);
  }

  /// `Lists`
  String get dsGalLists {
    return Intl.message('Lists', name: 'dsGalLists', desc: '', args: []);
  }

  /// `Status`
  String get dsGalStatus {
    return Intl.message('Status', name: 'dsGalStatus', desc: '', args: []);
  }

  /// `Calendar`
  String get dsGalCalendar {
    return Intl.message('Calendar', name: 'dsGalCalendar', desc: '', args: []);
  }

  /// `Feedback`
  String get dsGalFeedback {
    return Intl.message('Feedback', name: 'dsGalFeedback', desc: '', args: []);
  }

  /// `Open sheet`
  String get dsGalOpenSheet {
    return Intl.message(
      'Open sheet',
      name: 'dsGalOpenSheet',
      desc: '',
      args: [],
    );
  }

  /// `Show toast`
  String get dsGalShowToast {
    return Intl.message(
      'Show toast',
      name: 'dsGalShowToast',
      desc: '',
      args: [],
    );
  }

  /// `Check in`
  String get dsSampleCheckIn {
    return Intl.message(
      'Check in',
      name: 'dsSampleCheckIn',
      desc: '',
      args: [],
    );
  }

  /// `Join online`
  String get dsSampleJoin {
    return Intl.message(
      'Join online',
      name: 'dsSampleJoin',
      desc: '',
      args: [],
    );
  }

  /// `Next meeting`
  String get dsSampleNextMeeting {
    return Intl.message(
      'Next meeting',
      name: 'dsSampleNextMeeting',
      desc: '',
      args: [],
    );
  }

  /// `Fourth Quarterly Meeting`
  String get dsSampleMeeting {
    return Intl.message(
      'Fourth Quarterly Meeting',
      name: 'dsSampleMeeting',
      desc: '',
      args: [],
    );
  }

  /// `Audit Committee · Board Room, 3rd Floor`
  String get dsSampleMeetingSub {
    return Intl.message(
      'Audit Committee · Board Room, 3rd Floor',
      name: 'dsSampleMeetingSub',
      desc: '',
      args: [],
    );
  }

  /// `Starts in 25 min`
  String get dsSampleStartsIn {
    return Intl.message(
      'Starts in 25 min',
      name: 'dsSampleStartsIn',
      desc: '',
      args: [],
    );
  }

  /// `Live · 38 min`
  String get dsSampleLiveFor {
    return Intl.message(
      'Live · 38 min',
      name: 'dsSampleLiveFor',
      desc: '',
      args: [],
    );
  }

  /// `Work email`
  String get dsSampleWorkEmail {
    return Intl.message(
      'Work email',
      name: 'dsSampleWorkEmail',
      desc: '',
      args: [],
    );
  }

  /// `Your password`
  String get dsSamplePassword {
    return Intl.message(
      'Your password',
      name: 'dsSamplePassword',
      desc: '',
      args: [],
    );
  }

  /// `Show password`
  String get dsSampleShowPassword {
    return Intl.message(
      'Show password',
      name: 'dsSampleShowPassword',
      desc: '',
      args: [],
    );
  }

  /// `Wrong email or password. 2 tries left before the account locks for 15 minutes.`
  String get dsSampleSignInError {
    return Intl.message(
      'Wrong email or password. 2 tries left before the account locks for 15 minutes.',
      name: 'dsSampleSignInError',
      desc: '',
      args: [],
    );
  }

  /// `Needs you · 3`
  String get dsSampleNeedsYou {
    return Intl.message(
      'Needs you · 3',
      name: 'dsSampleNeedsYou',
      desc: '',
      args: [],
    );
  }

  /// `See all`
  String get dsSampleSeeAll {
    return Intl.message('See all', name: 'dsSampleSeeAll', desc: '', args: []);
  }

  /// `2 votes are open`
  String get dsSampleVotesOpen {
    return Intl.message(
      '2 votes are open',
      name: 'dsSampleVotesOpen',
      desc: '',
      args: [],
    );
  }

  /// `Fourth Quarterly Meeting · closes 12:00`
  String get dsSampleVotesOpenSub {
    return Intl.message(
      'Fourth Quarterly Meeting · closes 12:00',
      name: 'dsSampleVotesOpenSub',
      desc: '',
      args: [],
    );
  }

  /// `Approve the 2027 budget`
  String get dsSampleBudget {
    return Intl.message(
      'Approve the 2027 budget',
      name: 'dsSampleBudget',
      desc: '',
      args: [],
    );
  }

  /// `By circulation · closes in 2 days`
  String get dsSampleBudgetSub {
    return Intl.message(
      'By circulation · closes in 2 days',
      name: 'dsSampleBudgetSub',
      desc: '',
      args: [],
    );
  }

  /// `Lina Hassan`
  String get dsSampleName {
    return Intl.message(
      'Lina Hassan',
      name: 'dsSampleName',
      desc: '',
      args: [],
    );
  }

  /// `Head of Risk`
  String get dsSampleJob {
    return Intl.message(
      'Head of Risk',
      name: 'dsSampleJob',
      desc: '',
      args: [],
    );
  }

  /// `Push notifications`
  String get dsSamplePush {
    return Intl.message(
      'Push notifications',
      name: 'dsSamplePush',
      desc: '',
      args: [],
    );
  }

  /// `Dates show in both Gregorian and Hijri in either language.`
  String get dsSampleLangNote {
    return Intl.message(
      'Dates show in both Gregorian and Hijri in either language.',
      name: 'dsSampleLangNote',
      desc: '',
      args: [],
    );
  }

  /// `For`
  String get dsSampleFor {
    return Intl.message('For', name: 'dsSampleFor', desc: '', args: []);
  }

  /// `Against`
  String get dsSampleAgainst {
    return Intl.message('Against', name: 'dsSampleAgainst', desc: '', args: []);
  }

  /// `Abstain`
  String get dsSampleAbstain {
    return Intl.message('Abstain', name: 'dsSampleAbstain', desc: '', args: []);
  }

  /// `Submit vote`
  String get dsSampleSubmitVote {
    return Intl.message(
      'Submit vote',
      name: 'dsSampleSubmitVote',
      desc: '',
      args: [],
    );
  }

  /// `Open`
  String get dsSampleOpen {
    return Intl.message('Open', name: 'dsSampleOpen', desc: '', args: []);
  }

  /// `Secret`
  String get dsSampleSecret {
    return Intl.message('Secret', name: 'dsSampleSecret', desc: '', args: []);
  }

  /// `Overdue`
  String get dsSampleOverdue {
    return Intl.message('Overdue', name: 'dsSampleOverdue', desc: '', args: []);
  }

  /// `Passed`
  String get dsSamplePassed {
    return Intl.message('Passed', name: 'dsSamplePassed', desc: '', args: []);
  }

  /// `All caught up`
  String get dsSampleCaughtTitle {
    return Intl.message(
      'All caught up',
      name: 'dsSampleCaughtTitle',
      desc: '',
      args: [],
    );
  }

  /// `No votes, minutes or tasks are waiting for you.`
  String get dsSampleCaughtSub {
    return Intl.message(
      'No votes, minutes or tasks are waiting for you.',
      name: 'dsSampleCaughtSub',
      desc: '',
      args: [],
    );
  }

  /// `Refresh`
  String get dsSampleRefresh {
    return Intl.message('Refresh', name: 'dsSampleRefresh', desc: '', args: []);
  }

  /// `Profile saved`
  String get dsSampleSaved {
    return Intl.message(
      'Profile saved',
      name: 'dsSampleSaved',
      desc: '',
      args: [],
    );
  }

  /// `now`
  String get dsSampleNow {
    return Intl.message('now', name: 'dsSampleNow', desc: '', args: []);
  }

  /// `Your vote is needed`
  String get dsSamplePushTitle {
    return Intl.message(
      'Your vote is needed',
      name: 'dsSamplePushTitle',
      desc: '',
      args: [],
    );
  }

  /// `Approve the updated delegation of authority matrix.`
  String get dsSamplePushBody {
    return Intl.message(
      'Approve the updated delegation of authority matrix.',
      name: 'dsSamplePushBody',
      desc: '',
      args: [],
    );
  }

  /// `Log out of MeetCore?`
  String get dsSampleLogoutTitle {
    return Intl.message(
      'Log out of MeetCore?',
      name: 'dsSampleLogoutTitle',
      desc: '',
      args: [],
    );
  }

  /// `You’ll need your email and password to sign in again.`
  String get dsSampleLogoutBody {
    return Intl.message(
      'You’ll need your email and password to sign in again.',
      name: 'dsSampleLogoutBody',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get dsSampleLogout {
    return Intl.message('Log out', name: 'dsSampleLogout', desc: '', args: []);
  }

  /// `Cancel`
  String get dsSampleCancel {
    return Intl.message('Cancel', name: 'dsSampleCancel', desc: '', args: []);
  }

  /// `Verification code`
  String get dsSampleCode {
    return Intl.message(
      'Verification code',
      name: 'dsSampleCode',
      desc: '',
      args: [],
    );
  }

  /// `Send to`
  String get dsSampleSendTo {
    return Intl.message('Send to', name: 'dsSampleSendTo', desc: '', args: []);
  }

  /// `Board of Directors`
  String get dsSampleBoard {
    return Intl.message(
      'Board of Directors',
      name: 'dsSampleBoard',
      desc: '',
      args: [],
    );
  }

  /// `Add a short note`
  String get dsSampleNote {
    return Intl.message(
      'Add a short note',
      name: 'dsSampleNote',
      desc: '',
      args: [],
    );
  }

  /// `Main`
  String get navMain {
    return Intl.message('Main', name: 'navMain', desc: '', args: []);
  }

  /// `My profile`
  String get navMyProfile {
    return Intl.message('My profile', name: 'navMyProfile', desc: '', args: []);
  }

  /// `Matches your device setting.`
  String get themeSystemNote {
    return Intl.message(
      'Matches your device setting.',
      name: 'themeSystemNote',
      desc: '',
      args: [],
    );
  }

  /// `Dates show in both Gregorian and Hijri in either language.`
  String get langDatesNote {
    return Intl.message(
      'Dates show in both Gregorian and Hijri in either language.',
      name: 'langDatesNote',
      desc: '',
      args: [],
    );
  }

  /// `Navigation`
  String get dsGalNavigation {
    return Intl.message(
      'Navigation',
      name: 'dsGalNavigation',
      desc: '',
      args: [],
    );
  }

  /// `Meeting Management System`
  String get siProduct {
    return Intl.message(
      'Meeting Management System',
      name: 'siProduct',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get siTitle {
    return Intl.message('Sign in', name: 'siTitle', desc: '', args: []);
  }

  /// `Use your work email and password.`
  String get siSub {
    return Intl.message(
      'Use your work email and password.',
      name: 'siSub',
      desc: '',
      args: [],
    );
  }

  /// `Work email`
  String get siEmail {
    return Intl.message('Work email', name: 'siEmail', desc: '', args: []);
  }

  /// `Password`
  String get siPassword {
    return Intl.message('Password', name: 'siPassword', desc: '', args: []);
  }

  /// `Your password`
  String get siPasswordHint {
    return Intl.message(
      'Your password',
      name: 'siPasswordHint',
      desc: '',
      args: [],
    );
  }

  /// `Show password`
  String get siShowPassword {
    return Intl.message(
      'Show password',
      name: 'siShowPassword',
      desc: '',
      args: [],
    );
  }

  /// `Hide password`
  String get siHidePassword {
    return Intl.message(
      'Hide password',
      name: 'siHidePassword',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get siForgot {
    return Intl.message(
      'Forgot password?',
      name: 'siForgot',
      desc: '',
      args: [],
    );
  }

  /// `Trouble signing in? Ask your committee secretary.`
  String get siHelp {
    return Intl.message(
      'Trouble signing in? Ask your committee secretary.',
      name: 'siHelp',
      desc: '',
      args: [],
    );
  }

  /// `Wrong email or password.`
  String get siFailed {
    return Intl.message(
      'Wrong email or password.',
      name: 'siFailed',
      desc: '',
      args: [],
    );
  }

  /// `Every meeting, vote and decision in one place.`
  String get siHero {
    return Intl.message(
      'Every meeting, vote and decision in one place.',
      name: 'siHero',
      desc: '',
      args: [],
    );
  }

  /// `See your next meeting and check in`
  String get siPointMeeting {
    return Intl.message(
      'See your next meeting and check in',
      name: 'siPointMeeting',
      desc: '',
      args: [],
    );
  }

  /// `Vote in the room or by circulation`
  String get siPointVote {
    return Intl.message(
      'Vote in the room or by circulation',
      name: 'siPointVote',
      desc: '',
      args: [],
    );
  }

  /// `Approve minutes from anywhere`
  String get siPointMinutes {
    return Intl.message(
      'Approve minutes from anywhere',
      name: 'siPointMinutes',
      desc: '',
      args: [],
    );
  }

  /// `Reset your password`
  String get siResetTitle {
    return Intl.message(
      'Reset your password',
      name: 'siResetTitle',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number. We’ll send you a 6-digit code by SMS.`
  String get siResetSub {
    return Intl.message(
      'Enter your phone number. We’ll send you a 6-digit code by SMS.',
      name: 'siResetSub',
      desc: '',
      args: [],
    );
  }

  /// `Phone number`
  String get siPhone {
    return Intl.message('Phone number', name: 'siPhone', desc: '', args: []);
  }

  /// `Send code`
  String get siSendCode {
    return Intl.message('Send code', name: 'siSendCode', desc: '', args: []);
  }

  /// `Enter the code`
  String get siCodeTitle {
    return Intl.message(
      'Enter the code',
      name: 'siCodeTitle',
      desc: '',
      args: [],
    );
  }

  /// `We sent a 6-digit code by SMS to`
  String get siCodeSub {
    return Intl.message(
      'We sent a 6-digit code by SMS to',
      name: 'siCodeSub',
      desc: '',
      args: [],
    );
  }

  /// `Resend code in`
  String get siResendIn {
    return Intl.message(
      'Resend code in',
      name: 'siResendIn',
      desc: '',
      args: [],
    );
  }

  /// `Resend code`
  String get siResend {
    return Intl.message('Resend code', name: 'siResend', desc: '', args: []);
  }

  /// `Verify`
  String get siVerify {
    return Intl.message('Verify', name: 'siVerify', desc: '', args: []);
  }

  /// `Set a new password`
  String get siNewTitle {
    return Intl.message(
      'Set a new password',
      name: 'siNewTitle',
      desc: '',
      args: [],
    );
  }

  /// `Pick a password you haven’t used here before.`
  String get siNewSub {
    return Intl.message(
      'Pick a password you haven’t used here before.',
      name: 'siNewSub',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get siNewLabel {
    return Intl.message('New password', name: 'siNewLabel', desc: '', args: []);
  }

  /// `Type it again`
  String get siNewAgain {
    return Intl.message(
      'Type it again',
      name: 'siNewAgain',
      desc: '',
      args: [],
    );
  }

  /// `Save password`
  String get siSave {
    return Intl.message('Save password', name: 'siSave', desc: '', args: []);
  }

  /// `At least 8 characters`
  String get siRuleLength {
    return Intl.message(
      'At least 8 characters',
      name: 'siRuleLength',
      desc: '',
      args: [],
    );
  }

  /// `A capital letter`
  String get siRuleUpper {
    return Intl.message(
      'A capital letter',
      name: 'siRuleUpper',
      desc: '',
      args: [],
    );
  }

  /// `A small letter`
  String get siRuleLower {
    return Intl.message(
      'A small letter',
      name: 'siRuleLower',
      desc: '',
      args: [],
    );
  }

  /// `A number`
  String get siRuleNumber {
    return Intl.message('A number', name: 'siRuleNumber', desc: '', args: []);
  }

  /// `A symbol, like ! or #`
  String get siRuleSymbol {
    return Intl.message(
      'A symbol, like ! or #',
      name: 'siRuleSymbol',
      desc: '',
      args: [],
    );
  }

  /// `Password changed`
  String get siDoneTitle {
    return Intl.message(
      'Password changed',
      name: 'siDoneTitle',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with your new password.`
  String get siDoneSub {
    return Intl.message(
      'Sign in with your new password.',
      name: 'siDoneSub',
      desc: '',
      args: [],
    );
  }

  /// `Go to sign in`
  String get siToSignIn {
    return Intl.message(
      'Go to sign in',
      name: 'siToSignIn',
      desc: '',
      args: [],
    );
  }

  /// `name@company.com`
  String get siEmailHint {
    return Intl.message(
      'name@company.com',
      name: 'siEmailHint',
      desc: '',
      args: [],
    );
  }

  /// `Good morning, {name}`
  String hmGoodMorning(Object name) {
    return Intl.message(
      'Good morning, $name',
      name: 'hmGoodMorning',
      desc: '',
      args: [name],
    );
  }

  /// `Good afternoon, {name}`
  String hmGoodAfternoon(Object name) {
    return Intl.message(
      'Good afternoon, $name',
      name: 'hmGoodAfternoon',
      desc: '',
      args: [name],
    );
  }

  /// `Good evening, {name}`
  String hmGoodEvening(Object name) {
    return Intl.message(
      'Good evening, $name',
      name: 'hmGoodEvening',
      desc: '',
      args: [name],
    );
  }

  /// `Welcome, {name}`
  String hmWelcome(Object name) {
    return Intl.message(
      'Welcome, $name',
      name: 'hmWelcome',
      desc: '',
      args: [name],
    );
  }

  /// `{count, plural, =0{Notifications} =1{Notifications, 1 new} other{Notifications, {count} new}}`
  String hmNotifNew(num count) {
    return Intl.plural(
      count,
      zero: 'Notifications',
      one: 'Notifications, 1 new',
      other: 'Notifications, $count new',
      name: 'hmNotifNew',
      desc: '',
      args: [count],
    );
  }

  /// `Next meeting`
  String get hmNextH {
    return Intl.message('Next meeting', name: 'hmNextH', desc: '', args: []);
  }

  /// `Happening now`
  String get hmNowH {
    return Intl.message('Happening now', name: 'hmNowH', desc: '', args: []);
  }

  /// `{n, plural, =1{Starts in 1 min} other{Starts in {n} min}}`
  String hmStartsInMin(num n) {
    return Intl.plural(
      n,
      one: 'Starts in 1 min',
      other: 'Starts in $n min',
      name: 'hmStartsInMin',
      desc: '',
      args: [n],
    );
  }

  /// `{n, plural, =1{Starts in 1 hour} other{Starts in {n} hours}}`
  String hmStartsInHours(num n) {
    return Intl.plural(
      n,
      one: 'Starts in 1 hour',
      other: 'Starts in $n hours',
      name: 'hmStartsInHours',
      desc: '',
      args: [n],
    );
  }

  /// `Starting now`
  String get hmStartingNow {
    return Intl.message(
      'Starting now',
      name: 'hmStartingNow',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get hmToday {
    return Intl.message('Today', name: 'hmToday', desc: '', args: []);
  }

  /// `Check in`
  String get hmCheckIn {
    return Intl.message('Check in', name: 'hmCheckIn', desc: '', args: []);
  }

  /// `Join online`
  String get hmJoin {
    return Intl.message('Join online', name: 'hmJoin', desc: '', args: []);
  }

  /// `Open meeting`
  String get hmOpenMeeting {
    return Intl.message(
      'Open meeting',
      name: 'hmOpenMeeting',
      desc: '',
      args: [],
    );
  }

  /// `{n, plural, =1{Live · 1 min} other{Live · {n} min}}`
  String hmLiveFor(num n) {
    return Intl.plural(
      n,
      one: 'Live · 1 min',
      other: 'Live · $n min',
      name: 'hmLiveFor',
      desc: '',
      args: [n],
    );
  }

  /// `you chair it`
  String get hmYouChair {
    return Intl.message('you chair it', name: 'hmYouChair', desc: '', args: []);
  }

  /// `Needs you · {count}`
  String hmNeedsCount(Object count) {
    return Intl.message(
      'Needs you · $count',
      name: 'hmNeedsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Needs you`
  String get hmNeeds {
    return Intl.message('Needs you', name: 'hmNeeds', desc: '', args: []);
  }

  /// `See all`
  String get hmSeeAll {
    return Intl.message('See all', name: 'hmSeeAll', desc: '', args: []);
  }

  /// `All caught up`
  String get hmCaughtT {
    return Intl.message('All caught up', name: 'hmCaughtT', desc: '', args: []);
  }

  /// `No votes, minutes or tasks are waiting for you.`
  String get hmCaughtS {
    return Intl.message(
      'No votes, minutes or tasks are waiting for you.',
      name: 'hmCaughtS',
      desc: '',
      args: [],
    );
  }

  /// `No committees yet`
  String get hmEmptyT {
    return Intl.message(
      'No committees yet',
      name: 'hmEmptyT',
      desc: '',
      args: [],
    );
  }

  /// `When a committee secretary adds you, your meetings, votes and minutes show here.`
  String get hmEmptyS {
    return Intl.message(
      'When a committee secretary adds you, your meetings, votes and minutes show here.',
      name: 'hmEmptyS',
      desc: '',
      args: [],
    );
  }

  /// `Refresh`
  String get hmRefresh {
    return Intl.message('Refresh', name: 'hmRefresh', desc: '', args: []);
  }

  /// `While you wait`
  String get hmWaitH {
    return Intl.message('While you wait', name: 'hmWaitH', desc: '', args: []);
  }

  /// `Check your profile`
  String get hmProfileT {
    return Intl.message(
      'Check your profile',
      name: 'hmProfileT',
      desc: '',
      args: [],
    );
  }

  /// `The secretary uses your name and email to add you.`
  String get hmProfileS {
    return Intl.message(
      'The secretary uses your name and email to add you.',
      name: 'hmProfileS',
      desc: '',
      args: [],
    );
  }

  /// `Turn on notifications`
  String get hmNotifT {
    return Intl.message(
      'Turn on notifications',
      name: 'hmNotifT',
      desc: '',
      args: [],
    );
  }

  /// `So you hear about your first invite right away.`
  String get hmNotifS {
    return Intl.message(
      'So you hear about your first invite right away.',
      name: 'hmNotifS',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 vote is open} other{{count} votes are open}}`
  String hmVotesOpen(num count) {
    return Intl.plural(
      count,
      one: '1 vote is open',
      other: '$count votes are open',
      name: 'hmVotesOpen',
      desc: '',
      args: [count],
    );
  }

  /// `by {date}`
  String hmTaskBy(Object date) {
    return Intl.message('by $date', name: 'hmTaskBy', desc: '', args: [date]);
  }

  /// `No due date`
  String get hmNoDue {
    return Intl.message('No due date', name: 'hmNoDue', desc: '', args: []);
  }

  /// `This week`
  String get hmWeekH {
    return Intl.message('This week', name: 'hmWeekH', desc: '', args: []);
  }

  /// `No meetings in the next seven days.`
  String get hmWeekEmpty {
    return Intl.message(
      'No meetings in the next seven days.',
      name: 'hmWeekEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Open calendar`
  String get hmOpenCal {
    return Intl.message('Open calendar', name: 'hmOpenCal', desc: '', args: []);
  }

  /// `{count, plural, =0{No one invited yet} =1{1 invited} other{{count} invited}}`
  String hmInvited(num count) {
    return Intl.plural(
      count,
      zero: 'No one invited yet',
      one: '1 invited',
      other: '$count invited',
      name: 'hmInvited',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =0{no agenda yet} =1{1 agenda item} other{{count} agenda items}}`
  String hmItems(num count) {
    return Intl.plural(
      count,
      zero: 'no agenda yet',
      one: '1 agenda item',
      other: '$count agenda items',
      name: 'hmItems',
      desc: '',
      args: [count],
    );
  }

  /// `Committees`
  String get cmTitle {
    return Intl.message('Committees', name: 'cmTitle', desc: '', args: []);
  }

  /// `{count, plural, =1{You are on 1 committee} other{You are on {count} committees}}`
  String cmOnN(num count) {
    return Intl.plural(
      count,
      one: 'You are on 1 committee',
      other: 'You are on $count committees',
      name: 'cmOnN',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =0{No members} =1{1 member} other{{count} members}}`
  String cmMembers(num count) {
    return Intl.plural(
      count,
      zero: 'No members',
      one: '1 member',
      other: '$count members',
      name: 'cmMembers',
      desc: '',
      args: [count],
    );
  }

  /// `Next: {when}`
  String cmNext(Object when) {
    return Intl.message('Next: $when', name: 'cmNext', desc: '', args: [when]);
  }

  /// `Today, {time}`
  String cmToday(Object time) {
    return Intl.message(
      'Today, $time',
      name: 'cmToday',
      desc: '',
      args: [time],
    );
  }

  /// `Today`
  String get cmTodayWord {
    return Intl.message('Today', name: 'cmTodayWord', desc: '', args: []);
  }

  /// `{date}, {time}`
  String cmDateTime(Object date, Object time) {
    return Intl.message(
      '$date, $time',
      name: 'cmDateTime',
      desc: '',
      args: [date, time],
    );
  }

  /// `No meeting planned`
  String get cmNoNext {
    return Intl.message(
      'No meeting planned',
      name: 'cmNoNext',
      desc: '',
      args: [],
    );
  }

  /// `Not planned yet`
  String get cmNoneTitle {
    return Intl.message(
      'Not planned yet',
      name: 'cmNoneTitle',
      desc: '',
      args: [],
    );
  }

  /// `The secretary will send a date`
  String get cmNoneSub {
    return Intl.message(
      'The secretary will send a date',
      name: 'cmNoneSub',
      desc: '',
      args: [],
    );
  }

  /// `You are a member`
  String get cmYouMember {
    return Intl.message(
      'You are a member',
      name: 'cmYouMember',
      desc: '',
      args: [],
    );
  }

  /// `You chair this committee`
  String get cmYouChair {
    return Intl.message(
      'You chair this committee',
      name: 'cmYouChair',
      desc: '',
      args: [],
    );
  }

  /// `You are the secretary`
  String get cmYouSecretary {
    return Intl.message(
      'You are the secretary',
      name: 'cmYouSecretary',
      desc: '',
      args: [],
    );
  }

  /// `You are a guest`
  String get cmYouGuest {
    return Intl.message(
      'You are a guest',
      name: 'cmYouGuest',
      desc: '',
      args: [],
    );
  }

  /// `chaired by {name}`
  String cmChairedBy(Object name) {
    return Intl.message(
      'chaired by $name',
      name: 'cmChairedBy',
      desc: '',
      args: [name],
    );
  }

  /// `More options`
  String get cmMore {
    return Intl.message('More options', name: 'cmMore', desc: '', args: []);
  }

  /// `Next meeting`
  String get cmNextMeeting {
    return Intl.message(
      'Next meeting',
      name: 'cmNextMeeting',
      desc: '',
      args: [],
    );
  }

  /// `Lead tools`
  String get cmLeadTools {
    return Intl.message('Lead tools', name: 'cmLeadTools', desc: '', args: []);
  }

  /// `Committee`
  String get cmCommittee {
    return Intl.message('Committee', name: 'cmCommittee', desc: '', args: []);
  }

  /// `Attendance and compliance`
  String get cmCompliance {
    return Intl.message(
      'Attendance and compliance',
      name: 'cmCompliance',
      desc: '',
      args: [],
    );
  }

  /// `Who attends and who misses meetings`
  String get cmComplianceSub {
    return Intl.message(
      'Who attends and who misses meetings',
      name: 'cmComplianceSub',
      desc: '',
      args: [],
    );
  }

  /// `Workload`
  String get cmWorkload {
    return Intl.message('Workload', name: 'cmWorkload', desc: '', args: []);
  }

  /// `{count, plural, =0{No open tasks} =1{1 open task} other{{count} open tasks}}`
  String cmOpenTasks(num count) {
    return Intl.plural(
      count,
      zero: 'No open tasks',
      one: '1 open task',
      other: '$count open tasks',
      name: 'cmOpenTasks',
      desc: '',
      args: [count],
    );
  }

  /// `Annual report`
  String get cmAnnual {
    return Intl.message('Annual report', name: 'cmAnnual', desc: '', args: []);
  }

  /// `Meetings, decisions and tasks`
  String get cmAnnualSub {
    return Intl.message(
      'Meetings, decisions and tasks',
      name: 'cmAnnualSub',
      desc: '',
      args: [],
    );
  }

  /// `Delegations`
  String get cmDelegations {
    return Intl.message(
      'Delegations',
      name: 'cmDelegations',
      desc: '',
      args: [],
    );
  }

  /// `Let someone act for you`
  String get cmDelegationsSub {
    return Intl.message(
      'Let someone act for you',
      name: 'cmDelegationsSub',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 active} other{{count} active}}`
  String cmDelegationsActive(num count) {
    return Intl.plural(
      count,
      one: '1 active',
      other: '$count active',
      name: 'cmDelegationsActive',
      desc: '',
      args: [count],
    );
  }

  /// `Meetings`
  String get cmMeetings {
    return Intl.message('Meetings', name: 'cmMeetings', desc: '', args: []);
  }

  /// `Decisions and minutes`
  String get cmRecords {
    return Intl.message(
      'Decisions and minutes',
      name: 'cmRecords',
      desc: '',
      args: [],
    );
  }

  /// `Decisions by circulation`
  String get cmCirculation {
    return Intl.message(
      'Decisions by circulation',
      name: 'cmCirculation',
      desc: '',
      args: [],
    );
  }

  /// `Recommendations`
  String get cmRecs {
    return Intl.message('Recommendations', name: 'cmRecs', desc: '', args: []);
  }

  /// `Members`
  String get cmMembersRow {
    return Intl.message('Members', name: 'cmMembersRow', desc: '', args: []);
  }

  /// `Goals and documents`
  String get cmGoalsDocs {
    return Intl.message(
      'Goals and documents',
      name: 'cmGoalsDocs',
      desc: '',
      args: [],
    );
  }

  /// `My reports`
  String get cmMyReports {
    return Intl.message('My reports', name: 'cmMyReports', desc: '', args: []);
  }

  /// `Reports`
  String get cmReports {
    return Intl.message('Reports', name: 'cmReports', desc: '', args: []);
  }

  /// `My attendance`
  String get cmMyAttendanceTitle {
    return Intl.message(
      'My attendance',
      name: 'cmMyAttendanceTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your record against the attendance rules`
  String get cmMyAttendanceSub {
    return Intl.message(
      'Your record against the attendance rules',
      name: 'cmMyAttendanceSub',
      desc: '',
      args: [],
    );
  }

  /// `Open tasks for each member`
  String get cmWorkloadSub {
    return Intl.message(
      'Open tasks for each member',
      name: 'cmWorkloadSub',
      desc: '',
      args: [],
    );
  }

  /// `Your attendance this year: {came} of {count} meetings`
  String cmYearAttendance(Object came, Object count) {
    return Intl.message(
      'Your attendance this year: $came of $count meetings',
      name: 'cmYearAttendance',
      desc: '',
      args: [came, count],
    );
  }

  /// `No meetings held this year yet`
  String get cmYearNone {
    return Intl.message(
      'No meetings held this year yet',
      name: 'cmYearNone',
      desc: '',
      args: [],
    );
  }

  /// `See all members`
  String get cmAllMembers {
    return Intl.message(
      'See all members',
      name: 'cmAllMembers',
      desc: '',
      args: [],
    );
  }

  /// `This year`
  String get cmThisYear {
    return Intl.message('This year', name: 'cmThisYear', desc: '', args: []);
  }

  /// `meetings`
  String get cmStatMeetings {
    return Intl.message('meetings', name: 'cmStatMeetings', desc: '', args: []);
  }

  /// `decisions`
  String get cmStatDecisions {
    return Intl.message(
      'decisions',
      name: 'cmStatDecisions',
      desc: '',
      args: [],
    );
  }

  /// `open tasks`
  String get cmStatTasks {
    return Intl.message('open tasks', name: 'cmStatTasks', desc: '', args: []);
  }

  /// `About the committee`
  String get cmAbout {
    return Intl.message(
      'About the committee',
      name: 'cmAbout',
      desc: '',
      args: [],
    );
  }

  /// `Formed {date}`
  String cmFormed(Object date) {
    return Intl.message(
      'Formed $date',
      name: 'cmFormed',
      desc: '',
      args: [date],
    );
  }

  /// `Goals · {count}`
  String cmGoalsN(Object count) {
    return Intl.message(
      'Goals · $count',
      name: 'cmGoalsN',
      desc: '',
      args: [count],
    );
  }

  /// `Documents · {count}`
  String cmDocsN(Object count) {
    return Intl.message(
      'Documents · $count',
      name: 'cmDocsN',
      desc: '',
      args: [count],
    );
  }

  /// `{from} → {to}`
  String cmGoalDates(Object from, Object to) {
    return Intl.message(
      '$from → $to',
      name: 'cmGoalDates',
      desc: '',
      args: [from, to],
    );
  }

  /// `Search members`
  String get cmSearchMembers {
    return Intl.message(
      'Search members',
      name: 'cmSearchMembers',
      desc: '',
      args: [],
    );
  }

  /// `Name or job`
  String get cmSearchHint {
    return Intl.message(
      'Name or job',
      name: 'cmSearchHint',
      desc: '',
      args: [],
    );
  }

  /// `you`
  String get cmYou {
    return Intl.message('you', name: 'cmYou', desc: '', args: []);
  }

  /// `No phone number or email is recorded for this member.`
  String get cmNoContact {
    return Intl.message(
      'No phone number or email is recorded for this member.',
      name: 'cmNoContact',
      desc: '',
      args: [],
    );
  }

  /// `Add a delegation`
  String get cmDlgHead {
    return Intl.message(
      'Add a delegation',
      name: 'cmDlgHead',
      desc: '',
      args: [],
    );
  }

  /// `Someone acts for you as {role} while you are away.`
  String cmDlgSub(Object role) {
    return Intl.message(
      'Someone acts for you as $role while you are away.',
      name: 'cmDlgSub',
      desc: '',
      args: [role],
    );
  }

  /// `Who acts for you`
  String get cmDlgWho {
    return Intl.message(
      'Who acts for you',
      name: 'cmDlgWho',
      desc: '',
      args: [],
    );
  }

  /// `Choose a member`
  String get cmDlgWhoHint {
    return Intl.message(
      'Choose a member',
      name: 'cmDlgWhoHint',
      desc: '',
      args: [],
    );
  }

  /// `From`
  String get cmDlgFrom {
    return Intl.message('From', name: 'cmDlgFrom', desc: '', args: []);
  }

  /// `To`
  String get cmDlgTo {
    return Intl.message('To', name: 'cmDlgTo', desc: '', args: []);
  }

  /// `What they can do`
  String get cmDlgAreas {
    return Intl.message(
      'What they can do',
      name: 'cmDlgAreas',
      desc: '',
      args: [],
    );
  }

  /// `Reason`
  String get cmDlgWhy {
    return Intl.message('Reason', name: 'cmDlgWhy', desc: '', args: []);
  }

  /// `Travelling for a conference`
  String get cmDlgWhyHint {
    return Intl.message(
      'Travelling for a conference',
      name: 'cmDlgWhyHint',
      desc: '',
      args: [],
    );
  }

  /// `{name} can act for you in these areas between these dates.`
  String cmDlgInfo(Object name) {
    return Intl.message(
      '$name can act for you in these areas between these dates.',
      name: 'cmDlgInfo',
      desc: '',
      args: [name],
    );
  }

  /// `The person you choose acts for you only between these dates.`
  String get cmDlgInfoNone {
    return Intl.message(
      'The person you choose acts for you only between these dates.',
      name: 'cmDlgInfoNone',
      desc: '',
      args: [],
    );
  }

  /// `Add delegation`
  String get cmDlgAdd {
    return Intl.message('Add delegation', name: 'cmDlgAdd', desc: '', args: []);
  }

  /// `{name} will act as {role}`
  String cmDlgDone(Object name, Object role) {
    return Intl.message(
      '$name will act as $role',
      name: 'cmDlgDone',
      desc: '',
      args: [name, role],
    );
  }

  /// `Back to committee`
  String get cmDlgBack {
    return Intl.message(
      'Back to committee',
      name: 'cmDlgBack',
      desc: '',
      args: [],
    );
  }

  /// `No delegations yet`
  String get cmDlgNone {
    return Intl.message(
      'No delegations yet',
      name: 'cmDlgNone',
      desc: '',
      args: [],
    );
  }

  /// `Hand your role to another member for a period, for example before travelling.`
  String get cmDlgNoneSub {
    return Intl.message(
      'Hand your role to another member for a period, for example before travelling.',
      name: 'cmDlgNoneSub',
      desc: '',
      args: [],
    );
  }

  /// `Revoke`
  String get cmDlgRevoke {
    return Intl.message('Revoke', name: 'cmDlgRevoke', desc: '', args: []);
  }

  /// `Calendar`
  String get clTitle {
    return Intl.message('Calendar', name: 'clTitle', desc: '', args: []);
  }

  /// `Today`
  String get clToday {
    return Intl.message('Today', name: 'clToday', desc: '', args: []);
  }

  /// `Filter committees`
  String get clFilter {
    return Intl.message(
      'Filter committees',
      name: 'clFilter',
      desc: '',
      args: [],
    );
  }

  /// `Previous month`
  String get clPrev {
    return Intl.message('Previous month', name: 'clPrev', desc: '', args: []);
  }

  /// `Next month`
  String get clNext {
    return Intl.message('Next month', name: 'clNext', desc: '', args: []);
  }

  /// `Pick a month`
  String get clPickMonth {
    return Intl.message(
      'Pick a month',
      name: 'clPickMonth',
      desc: '',
      args: [],
    );
  }

  /// `Previous year`
  String get clPrevYear {
    return Intl.message(
      'Previous year',
      name: 'clPrevYear',
      desc: '',
      args: [],
    );
  }

  /// `Next year`
  String get clNextYear {
    return Intl.message('Next year', name: 'clNextYear', desc: '', args: []);
  }

  /// `A free day`
  String get clFreeTitle {
    return Intl.message('A free day', name: 'clFreeTitle', desc: '', args: []);
  }

  /// `No meetings on this day. Days with a dot have meetings.`
  String get clFreeSub {
    return Intl.message(
      'No meetings on this day. Days with a dot have meetings.',
      name: 'clFreeSub',
      desc: '',
      args: [],
    );
  }

  /// `No meetings on this day.`
  String get clFreeSubTablet {
    return Intl.message(
      'No meetings on this day.',
      name: 'clFreeSubTablet',
      desc: '',
      args: [],
    );
  }

  /// `Show meetings from`
  String get clFilterTitle {
    return Intl.message(
      'Show meetings from',
      name: 'clFilterTitle',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0{Choose a committee} =1{Show 1 committee} other{Show {count} committees}}`
  String clShowN(num count) {
    return Intl.plural(
      count,
      zero: 'Choose a committee',
      one: 'Show 1 committee',
      other: 'Show $count committees',
      name: 'clShowN',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 meeting} other{{count} meetings}}`
  String clMeetingsN(num count) {
    return Intl.plural(
      count,
      one: '1 meeting',
      other: '$count meetings',
      name: 'clMeetingsN',
      desc: '',
      args: [count],
    );
  }

  /// `{day}, has meetings`
  String clHasMeetings(Object day) {
    return Intl.message(
      '$day, has meetings',
      name: 'clHasMeetings',
      desc: '',
      args: [day],
    );
  }

  /// `{name} · meetings`
  String clCommitteeSub(Object name) {
    return Intl.message(
      '$name · meetings',
      name: 'clCommitteeSub',
      desc: '',
      args: [name],
    );
  }

  /// `Sun`
  String get clWd0 {
    return Intl.message('Sun', name: 'clWd0', desc: '', args: []);
  }

  /// `Mon`
  String get clWd1 {
    return Intl.message('Mon', name: 'clWd1', desc: '', args: []);
  }

  /// `Tue`
  String get clWd2 {
    return Intl.message('Tue', name: 'clWd2', desc: '', args: []);
  }

  /// `Wed`
  String get clWd3 {
    return Intl.message('Wed', name: 'clWd3', desc: '', args: []);
  }

  /// `Thu`
  String get clWd4 {
    return Intl.message('Thu', name: 'clWd4', desc: '', args: []);
  }

  /// `Fri`
  String get clWd5 {
    return Intl.message('Fri', name: 'clWd5', desc: '', args: []);
  }

  /// `Sat`
  String get clWd6 {
    return Intl.message('Sat', name: 'clWd6', desc: '', args: []);
  }

  /// `Live now`
  String get mgLive {
    return Intl.message('Live now', name: 'mgLive', desc: '', args: []);
  }

  /// `Ended`
  String get mgEnded {
    return Intl.message('Ended', name: 'mgEnded', desc: '', args: []);
  }

  /// `Ended · {duration}`
  String mgEndedFor(Object duration) {
    return Intl.message(
      'Ended · $duration',
      name: 'mgEndedFor',
      desc: '',
      args: [duration],
    );
  }

  /// `Starting now`
  String get mgStartingNow {
    return Intl.message(
      'Starting now',
      name: 'mgStartingNow',
      desc: '',
      args: [],
    );
  }

  /// `{n, plural, =1{Starts in 1 min} other{Starts in {n} min}}`
  String mgStartsInMin(num n) {
    return Intl.plural(
      n,
      one: 'Starts in 1 min',
      other: 'Starts in $n min',
      name: 'mgStartsInMin',
      desc: '',
      args: [n],
    );
  }

  /// `{n, plural, =1{Starts in 1 hour} other{Starts in {n} hours}}`
  String mgStartsInHours(num n) {
    return Intl.plural(
      n,
      one: 'Starts in 1 hour',
      other: 'Starts in $n hours',
      name: 'mgStartsInHours',
      desc: '',
      args: [n],
    );
  }

  /// `{n, plural, =1{Starts tomorrow} other{Starts in {n} days}}`
  String mgStartsInDays(num n) {
    return Intl.plural(
      n,
      one: 'Starts tomorrow',
      other: 'Starts in $n days',
      name: 'mgStartsInDays',
      desc: '',
      args: [n],
    );
  }

  /// `{m} min`
  String mgDurM(Object m) {
    return Intl.message('$m min', name: 'mgDurM', desc: '', args: [m]);
  }

  /// `{h, plural, =1{1 h} other{{h} h}}`
  String mgDurH(num h) {
    return Intl.plural(
      h,
      one: '1 h',
      other: '$h h',
      name: 'mgDurH',
      desc: '',
      args: [h],
    );
  }

  /// `{h} h {m} min`
  String mgDurHM(Object h, Object m) {
    return Intl.message('$h h $m min', name: 'mgDurHM', desc: '', args: [h, m]);
  }

  /// `In the room`
  String get mgModeInPerson {
    return Intl.message(
      'In the room',
      name: 'mgModeInPerson',
      desc: '',
      args: [],
    );
  }

  /// `Online`
  String get mgModeOnline {
    return Intl.message('Online', name: 'mgModeOnline', desc: '', args: []);
  }

  /// `Hybrid · in the room and online`
  String get mgModeHybrid {
    return Intl.message(
      'Hybrid · in the room and online',
      name: 'mgModeHybrid',
      desc: '',
      args: [],
    );
  }

  /// `{n} of {total} attended`
  String mgAttendedOf(Object n, Object total) {
    return Intl.message(
      '$n of $total attended',
      name: 'mgAttendedOf',
      desc: '',
      args: [n, total],
    );
  }

  /// `quorum met`
  String get mgQuorumMet {
    return Intl.message('quorum met', name: 'mgQuorumMet', desc: '', args: []);
  }

  /// `quorum not met`
  String get mgQuorumNotMet {
    return Intl.message(
      'quorum not met',
      name: 'mgQuorumNotMet',
      desc: '',
      args: [],
    );
  }

  /// `Meeting sections`
  String get mgSections {
    return Intl.message(
      'Meeting sections',
      name: 'mgSections',
      desc: '',
      args: [],
    );
  }

  /// `Agenda · {n}`
  String mgAgendaN(Object n) {
    return Intl.message('Agenda · $n', name: 'mgAgendaN', desc: '', args: [n]);
  }

  /// `Agenda · {n}`
  String mgAgendaFullN(Object n) {
    return Intl.message(
      'Agenda · $n',
      name: 'mgAgendaFullN',
      desc: '',
      args: [n],
    );
  }

  /// `People · {n}`
  String mgPeopleN(Object n) {
    return Intl.message('People · $n', name: 'mgPeopleN', desc: '', args: [n]);
  }

  /// `Files · {n}`
  String mgFilesN(Object n) {
    return Intl.message('Files · $n', name: 'mgFilesN', desc: '', args: [n]);
  }

  /// `No agenda yet`
  String get mgNoAgenda {
    return Intl.message(
      'No agenda yet',
      name: 'mgNoAgenda',
      desc: '',
      args: [],
    );
  }

  /// `The secretary will add the items.`
  String get mgNoAgendaSub {
    return Intl.message(
      'The secretary will add the items.',
      name: 'mgNoAgendaSub',
      desc: '',
      args: [],
    );
  }

  /// `No one is invited yet`
  String get mgNoPeople {
    return Intl.message(
      'No one is invited yet',
      name: 'mgNoPeople',
      desc: '',
      args: [],
    );
  }

  /// `No files yet`
  String get mgNoFiles {
    return Intl.message('No files yet', name: 'mgNoFiles', desc: '', args: []);
  }

  /// `The meeting's files will show here.`
  String get mgNoFilesSub {
    return Intl.message(
      'The meeting\'s files will show here.',
      name: 'mgNoFilesSub',
      desc: '',
      args: [],
    );
  }

  /// `Invited`
  String get mgInvited {
    return Intl.message('Invited', name: 'mgInvited', desc: '', args: []);
  }

  /// `you`
  String get mgYou {
    return Intl.message('you', name: 'mgYou', desc: '', args: []);
  }

  /// `Checked in`
  String get mgCheckedIn {
    return Intl.message('Checked in', name: 'mgCheckedIn', desc: '', args: []);
  }

  /// `Online`
  String get mgOnline {
    return Intl.message('Online', name: 'mgOnline', desc: '', args: []);
  }

  /// `Excused`
  String get mgExcused {
    return Intl.message('Excused', name: 'mgExcused', desc: '', args: []);
  }

  /// `Asked to be excused`
  String get mgAskedExcuse {
    return Intl.message(
      'Asked to be excused',
      name: 'mgAskedExcuse',
      desc: '',
      args: [],
    );
  }

  /// `Attended`
  String get mgAttended {
    return Intl.message('Attended', name: 'mgAttended', desc: '', args: []);
  }

  /// `Attended online`
  String get mgAttendedOnline {
    return Intl.message(
      'Attended online',
      name: 'mgAttendedOnline',
      desc: '',
      args: [],
    );
  }

  /// `Absent`
  String get mgAbsent {
    return Intl.message('Absent', name: 'mgAbsent', desc: '', args: []);
  }

  /// `Guest`
  String get mgGuest {
    return Intl.message('Guest', name: 'mgGuest', desc: '', args: []);
  }

  /// `Suggested guest`
  String get mgSuggestedGuest {
    return Intl.message(
      'Suggested guest',
      name: 'mgSuggestedGuest',
      desc: '',
      args: [],
    );
  }

  /// `Not published yet`
  String get mgNotPublished {
    return Intl.message(
      'Not published yet',
      name: 'mgNotPublished',
      desc: '',
      args: [],
    );
  }

  /// `Discussions`
  String get mgDiscussions {
    return Intl.message(
      'Discussions',
      name: 'mgDiscussions',
      desc: '',
      args: [],
    );
  }

  /// `Votes`
  String get mgVotes {
    return Intl.message('Votes', name: 'mgVotes', desc: '', args: []);
  }

  /// `Minutes and decisions`
  String get mgRecords {
    return Intl.message(
      'Minutes and decisions',
      name: 'mgRecords',
      desc: '',
      args: [],
    );
  }

  /// `Meeting tools`
  String get mgTools {
    return Intl.message('Meeting tools', name: 'mgTools', desc: '', args: []);
  }

  /// `Agenda proposals`
  String get mgRequests {
    return Intl.message(
      'Agenda proposals',
      name: 'mgRequests',
      desc: '',
      args: [],
    );
  }

  /// `Quorum`
  String get mgQuorum {
    return Intl.message('Quorum', name: 'mgQuorum', desc: '', args: []);
  }

  /// `Join online`
  String get mgJoin {
    return Intl.message('Join online', name: 'mgJoin', desc: '', args: []);
  }

  /// `Host online`
  String get mgJoinHost {
    return Intl.message('Host online', name: 'mgJoinHost', desc: '', args: []);
  }

  /// `Check in`
  String get mgCheckIn {
    return Intl.message('Check in', name: 'mgCheckIn', desc: '', args: []);
  }

  /// `Checked in · {time}`
  String mgCheckedInAt(Object time) {
    return Intl.message(
      'Checked in · $time',
      name: 'mgCheckedInAt',
      desc: '',
      args: [time],
    );
  }

  /// `Show QR`
  String get mgShowQr {
    return Intl.message('Show QR', name: 'mgShowQr', desc: '', args: []);
  }

  /// `More options`
  String get mgMore {
    return Intl.message('More options', name: 'mgMore', desc: '', args: []);
  }

  /// `I can’t attend`
  String get mgCantAttend {
    return Intl.message(
      'I can’t attend',
      name: 'mgCantAttend',
      desc: '',
      args: [],
    );
  }

  /// `Download the minutes`
  String get mgDownloadMinutes {
    return Intl.message(
      'Download the minutes',
      name: 'mgDownloadMinutes',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get mgCancel {
    return Intl.message('Cancel', name: 'mgCancel', desc: '', args: []);
  }

  /// `Can’t attend?`
  String get mgAbsTitle {
    return Intl.message(
      'Can’t attend?',
      name: 'mgAbsTitle',
      desc: '',
      args: [],
    );
  }

  /// `{name}, the chair, will get your apology.`
  String mgAbsSub(Object name) {
    return Intl.message(
      '$name, the chair, will get your apology.',
      name: 'mgAbsSub',
      desc: '',
      args: [name],
    );
  }

  /// `The chair will get your apology.`
  String get mgAbsSubNoName {
    return Intl.message(
      'The chair will get your apology.',
      name: 'mgAbsSubNoName',
      desc: '',
      args: [],
    );
  }

  /// `Reason`
  String get mgReason {
    return Intl.message('Reason', name: 'mgReason', desc: '', args: []);
  }

  /// `For example: travelling for work`
  String get mgReasonHint {
    return Intl.message(
      'For example: travelling for work',
      name: 'mgReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `Send apology`
  String get mgSendAbs {
    return Intl.message('Send apology', name: 'mgSendAbs', desc: '', args: []);
  }

  /// `Your apology was sent`
  String get mgAbsSent {
    return Intl.message(
      'Your apology was sent',
      name: 'mgAbsSent',
      desc: '',
      args: [],
    );
  }

  /// `Your apology: {status}`
  String mgAbsState(Object status) {
    return Intl.message(
      'Your apology: $status',
      name: 'mgAbsState',
      desc: '',
      args: [status],
    );
  }

  /// `Item {n}`
  String mgItemN(Object n) {
    return Intl.message('Item $n', name: 'mgItemN', desc: '', args: [n]);
  }

  /// `Sub-items`
  String get mgSubItems {
    return Intl.message('Sub-items', name: 'mgSubItems', desc: '', args: []);
  }

  /// `{n, plural, =1{1 sub-item} other{{n} sub-items}}`
  String mgSubItemsN(num n) {
    return Intl.plural(
      n,
      one: '1 sub-item',
      other: '$n sub-items',
      name: 'mgSubItemsN',
      desc: '',
      args: [n],
    );
  }

  /// `{n, plural, =1{1 comment} other{{n} comments}}`
  String mgCommentsN(num n) {
    return Intl.plural(
      n,
      one: '1 comment',
      other: '$n comments',
      name: 'mgCommentsN',
      desc: '',
      args: [n],
    );
  }

  /// `{n} min`
  String mgMin(Object n) {
    return Intl.message('$n min', name: 'mgMin', desc: '', args: [n]);
  }

  /// `Nothing needs you now`
  String get mgNoTools {
    return Intl.message(
      'Nothing needs you now',
      name: 'mgNoTools',
      desc: '',
      args: [],
    );
  }

  /// `No minutes or decisions yet`
  String get mgNoRecords {
    return Intl.message(
      'No minutes or decisions yet',
      name: 'mgNoRecords',
      desc: '',
      args: [],
    );
  }

  /// `Scan the room code`
  String get ciScanTitle {
    return Intl.message(
      'Scan the room code',
      name: 'ciScanTitle',
      desc: '',
      args: [],
    );
  }

  /// `Point your camera at the QR code on the screen in the room.`
  String get ciScanSub {
    return Intl.message(
      'Point your camera at the QR code on the screen in the room.',
      name: 'ciScanSub',
      desc: '',
      args: [],
    );
  }

  /// `Camera view`
  String get ciCamera {
    return Intl.message('Camera view', name: 'ciCamera', desc: '', args: []);
  }

  /// `Enter the code instead`
  String get ciUseCode {
    return Intl.message(
      'Enter the code instead',
      name: 'ciUseCode',
      desc: '',
      args: [],
    );
  }

  /// `Enter the room code`
  String get ciCodeTitle {
    return Intl.message(
      'Enter the room code',
      name: 'ciCodeTitle',
      desc: '',
      args: [],
    );
  }

  /// `The secretary shows a 6-digit code on the screen.`
  String get ciCodeSub {
    return Intl.message(
      'The secretary shows a 6-digit code on the screen.',
      name: 'ciCodeSub',
      desc: '',
      args: [],
    );
  }

  /// `Scan the QR code instead`
  String get ciUseScan {
    return Intl.message(
      'Scan the QR code instead',
      name: 'ciUseScan',
      desc: '',
      args: [],
    );
  }

  /// `You’re checked in`
  String get ciDoneTitle {
    return Intl.message(
      'You’re checked in',
      name: 'ciDoneTitle',
      desc: '',
      args: [],
    );
  }

  /// `You were already checked in`
  String get ciAlreadyTitle {
    return Intl.message(
      'You were already checked in',
      name: 'ciAlreadyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Open the meeting`
  String get ciOpen {
    return Intl.message('Open the meeting', name: 'ciOpen', desc: '', args: []);
  }

  /// `Room code`
  String get ciCodeTitleQr {
    return Intl.message('Room code', name: 'ciCodeTitleQr', desc: '', args: []);
  }

  /// `Video call`
  String get lxVideo {
    return Intl.message('Video call', name: 'lxVideo', desc: '', args: []);
  }

  /// `Chair controls`
  String get lxControls {
    return Intl.message(
      'Chair controls',
      name: 'lxControls',
      desc: '',
      args: [],
    );
  }

  /// `Agenda`
  String get lxAgenda {
    return Intl.message('Agenda', name: 'lxAgenda', desc: '', args: []);
  }

  /// `This meeting is in the room only`
  String get lxRoomOnly {
    return Intl.message(
      'This meeting is in the room only',
      name: 'lxRoomOnly',
      desc: '',
      args: [],
    );
  }

  /// `{present} of {total} present`
  String lxPresent(Object present, Object total) {
    return Intl.message(
      '$present of $total present',
      name: 'lxPresent',
      desc: '',
      args: [present, total],
    );
  }

  /// `Live updates stopped`
  String get lxOffline {
    return Intl.message(
      'Live updates stopped',
      name: 'lxOffline',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get lxRetry {
    return Intl.message('Retry', name: 'lxRetry', desc: '', args: []);
  }

  /// `A vote just opened: {topic}`
  String lxVoteOpened(Object topic) {
    return Intl.message(
      'A vote just opened: $topic',
      name: 'lxVoteOpened',
      desc: '',
      args: [topic],
    );
  }

  /// `Vote now`
  String get lxVoteNow {
    return Intl.message('Vote now', name: 'lxVoteNow', desc: '', args: []);
  }

  /// `Vote open`
  String get lxVoteOpen {
    return Intl.message('Vote open', name: 'lxVoteOpen', desc: '', args: []);
  }

  /// `Show the hall QR so members can check in`
  String get lxHallQr {
    return Intl.message(
      'Show the hall QR so members can check in',
      name: 'lxHallQr',
      desc: '',
      args: [],
    );
  }

  /// `You haven’t checked in to the hall`
  String get lxCheckIn {
    return Intl.message(
      'You haven’t checked in to the hall',
      name: 'lxCheckIn',
      desc: '',
      args: [],
    );
  }

  /// `Waiting to speak · {count}`
  String lxQueue(Object count) {
    return Intl.message(
      'Waiting to speak · $count',
      name: 'lxQueue',
      desc: '',
      args: [count],
    );
  }

  /// `Next`
  String get lxNext {
    return Intl.message('Next', name: 'lxNext', desc: '', args: []);
  }

  /// `Pause`
  String get lxPause {
    return Intl.message('Pause', name: 'lxPause', desc: '', args: []);
  }

  /// `Resume`
  String get lxResume {
    return Intl.message('Resume', name: 'lxResume', desc: '', args: []);
  }

  /// `Next item`
  String get lxNextItem {
    return Intl.message('Next item', name: 'lxNextItem', desc: '', args: []);
  }

  /// `You have the floor`
  String get lxYourTurn {
    return Intl.message(
      'You have the floor',
      name: 'lxYourTurn',
      desc: '',
      args: [],
    );
  }

  /// `Time left for you`
  String get lxYourTurnSub {
    return Intl.message(
      'Time left for you',
      name: 'lxYourTurnSub',
      desc: '',
      args: [],
    );
  }

  /// `The chair will end your turn`
  String get lxYourTurnNoLimit {
    return Intl.message(
      'The chair will end your turn',
      name: 'lxYourTurnNoLimit',
      desc: '',
      args: [],
    );
  }

  /// `{place, plural, =1{You’re next} =2{You’re 2nd in line} other{You’re number {place} in line}}`
  String lxPlace(num place) {
    return Intl.plural(
      place,
      one: 'You’re next',
      two: 'You’re 2nd in line',
      other: 'You’re number $place in line',
      name: 'lxPlace',
      desc: '',
      args: [place],
    );
  }

  /// `Your request was sent`
  String get lxRequestSent {
    return Intl.message(
      'Your request was sent',
      name: 'lxRequestSent',
      desc: '',
      args: [],
    );
  }

  /// `We’ll let you know when it’s your turn`
  String get lxPlaceSub {
    return Intl.message(
      'We’ll let you know when it’s your turn',
      name: 'lxPlaceSub',
      desc: '',
      args: [],
    );
  }

  /// `Point of order`
  String get lxPointOfOrder {
    return Intl.message(
      'Point of order',
      name: 'lxPointOfOrder',
      desc: '',
      args: [],
    );
  }

  /// `Ask to speak`
  String get lxAsk {
    return Intl.message('Ask to speak', name: 'lxAsk', desc: '', args: []);
  }

  /// `Choose the item on screen`
  String get lxPickItem {
    return Intl.message(
      'Choose the item on screen',
      name: 'lxPickItem',
      desc: '',
      args: [],
    );
  }

  /// `Add 1 minute`
  String get lxAddMinute {
    return Intl.message(
      'Add 1 minute',
      name: 'lxAddMinute',
      desc: '',
      args: [],
    );
  }

  /// `Take off 1 minute`
  String get lxTakeMinute {
    return Intl.message(
      'Take off 1 minute',
      name: 'lxTakeMinute',
      desc: '',
      args: [],
    );
  }

  /// `Reset the item's time`
  String get lxResetTimer {
    return Intl.message(
      'Reset the item\'s time',
      name: 'lxResetTimer',
      desc: '',
      args: [],
    );
  }

  /// `Take the item off screen`
  String get lxClearItem {
    return Intl.message(
      'Take the item off screen',
      name: 'lxClearItem',
      desc: '',
      args: [],
    );
  }

  /// `Next speaker`
  String get lxNextSpeaker {
    return Intl.message(
      'Next speaker',
      name: 'lxNextSpeaker',
      desc: '',
      args: [],
    );
  }

  /// `End this speaker's turn`
  String get lxEndSpeaker {
    return Intl.message(
      'End this speaker\'s turn',
      name: 'lxEndSpeaker',
      desc: '',
      args: [],
    );
  }

  /// `Time for each speaker`
  String get lxSpeakerLimit {
    return Intl.message(
      'Time for each speaker',
      name: 'lxSpeakerLimit',
      desc: '',
      args: [],
    );
  }

  /// `No limit`
  String get lxNoLimit {
    return Intl.message('No limit', name: 'lxNoLimit', desc: '', args: []);
  }

  /// `Live · {duration}`
  String lxLiveFor(Object duration) {
    return Intl.message(
      'Live · $duration',
      name: 'lxLiveFor',
      desc: '',
      args: [duration],
    );
  }

  /// `Item {index} of {total}`
  String lxItemOf(Object index, Object total) {
    return Intl.message(
      'Item $index of $total',
      name: 'lxItemOf',
      desc: '',
      args: [index, total],
    );
  }

  /// `On screen`
  String get lxOnScreen {
    return Intl.message('On screen', name: 'lxOnScreen', desc: '', args: []);
  }

  /// `You`
  String get lxYou {
    return Intl.message('You', name: 'lxYou', desc: '', args: []);
  }

  /// `Speaking now`
  String get lxSpeakingNow {
    return Intl.message(
      'Speaking now',
      name: 'lxSpeakingNow',
      desc: '',
      args: [],
    );
  }

  /// `Waiting to speak`
  String get lxWaiting {
    return Intl.message(
      'Waiting to speak',
      name: 'lxWaiting',
      desc: '',
      args: [],
    );
  }

  /// `Give floor`
  String get lxGiveFloor {
    return Intl.message('Give floor', name: 'lxGiveFloor', desc: '', args: []);
  }

  /// `Skip for now`
  String get lxSkip {
    return Intl.message('Skip for now', name: 'lxSkip', desc: '', args: []);
  }

  /// `Remove from the line`
  String get lxRemove {
    return Intl.message(
      'Remove from the line',
      name: 'lxRemove',
      desc: '',
      args: [],
    );
  }

  /// `Back to meeting`
  String get lxBackToMeeting {
    return Intl.message(
      'Back to meeting',
      name: 'lxBackToMeeting',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{Only you in the call} other{{count} in the call}}`
  String lxInCall(num count) {
    return Intl.plural(
      count,
      one: 'Only you in the call',
      other: '$count in the call',
      name: 'lxInCall',
      desc: '',
      args: [count],
    );
  }

  /// `Not joined yet`
  String get lxNotJoined {
    return Intl.message(
      'Not joined yet',
      name: 'lxNotJoined',
      desc: '',
      args: [],
    );
  }

  /// `Microphone`
  String get lxMic {
    return Intl.message('Microphone', name: 'lxMic', desc: '', args: []);
  }

  /// `Camera`
  String get lxCamera {
    return Intl.message('Camera', name: 'lxCamera', desc: '', args: []);
  }

  /// `Share screen`
  String get lxShare {
    return Intl.message('Share screen', name: 'lxShare', desc: '', args: []);
  }

  /// `Ask to speak`
  String get lxHand {
    return Intl.message('Ask to speak', name: 'lxHand', desc: '', args: []);
  }

  /// `More`
  String get lxMore {
    return Intl.message('More', name: 'lxMore', desc: '', args: []);
  }

  /// `Leave call`
  String get lxLeave {
    return Intl.message('Leave call', name: 'lxLeave', desc: '', args: []);
  }

  /// `The meeting is live`
  String get lxBackToLive {
    return Intl.message(
      'The meeting is live',
      name: 'lxBackToLive',
      desc: '',
      args: [],
    );
  }

  /// `Back to the live view`
  String get lxBackToLiveSub {
    return Intl.message(
      'Back to the live view',
      name: 'lxBackToLiveSub',
      desc: '',
      args: [],
    );
  }

  /// `Open now`
  String get voOpenNow {
    return Intl.message('Open now', name: 'voOpenNow', desc: '', args: []);
  }

  /// `Closed`
  String get voClosed {
    return Intl.message('Closed', name: 'voClosed', desc: '', args: []);
  }

  /// `Drafts`
  String get voDrafts {
    return Intl.message('Drafts', name: 'voDrafts', desc: '', args: []);
  }

  /// `Vote`
  String get voVote {
    return Intl.message('Vote', name: 'voVote', desc: '', args: []);
  }

  /// `Voted`
  String get voVoted {
    return Intl.message('Voted', name: 'voVoted', desc: '', args: []);
  }

  /// `No votes yet`
  String get voEmptyT {
    return Intl.message('No votes yet', name: 'voEmptyT', desc: '', args: []);
  }

  /// `When a vote opens in this meeting, it shows up here.`
  String get voEmptyS {
    return Intl.message(
      'When a vote opens in this meeting, it shows up here.',
      name: 'voEmptyS',
      desc: '',
      args: [],
    );
  }

  /// `Vote`
  String get voHead {
    return Intl.message('Vote', name: 'voHead', desc: '', args: []);
  }

  /// `Submit vote`
  String get voSubmit {
    return Intl.message('Submit vote', name: 'voSubmit', desc: '', args: []);
  }

  /// `Change vote`
  String get voChange {
    return Intl.message('Change vote', name: 'voChange', desc: '', args: []);
  }

  /// `Done`
  String get voDone {
    return Intl.message('Done', name: 'voDone', desc: '', args: []);
  }

  /// `Passed`
  String get voPassed {
    return Intl.message('Passed', name: 'voPassed', desc: '', args: []);
  }

  /// `Not passed`
  String get voRejected {
    return Intl.message('Not passed', name: 'voRejected', desc: '', args: []);
  }

  /// `Tied`
  String get voTied {
    return Intl.message('Tied', name: 'voTied', desc: '', args: []);
  }

  /// `Result`
  String get voResult {
    return Intl.message('Result', name: 'voResult', desc: '', args: []);
  }

  /// `You voted {option}`
  String voYouVoted(Object option) {
    return Intl.message(
      'You voted $option',
      name: 'voYouVoted',
      desc: '',
      args: [option],
    );
  }

  /// `Result not published yet`
  String get voNotPublished {
    return Intl.message(
      'Result not published yet',
      name: 'voNotPublished',
      desc: '',
      args: [],
    );
  }

  /// `Voting has ended. The result shows here once it is published.`
  String get voNotPublishedSub {
    return Intl.message(
      'Voting has ended. The result shows here once it is published.',
      name: 'voNotPublishedSub',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0{No one has voted yet} =1{1 person voted} other{{count} people voted}}`
  String voVotedN(num count) {
    return Intl.plural(
      count,
      zero: 'No one has voted yet',
      one: '1 person voted',
      other: '$count people voted',
      name: 'voVotedN',
      desc: '',
      args: [count],
    );
  }

  /// `Members can see how you voted once the result is published`
  String get voVisible {
    return Intl.message(
      'Members can see how you voted once the result is published',
      name: 'voVisible',
      desc: '',
      args: [],
    );
  }

  /// `Who voted`
  String get voWho {
    return Intl.message('Who voted', name: 'voWho', desc: '', args: []);
  }

  /// `The result is published · members can see this`
  String get voWhoAll {
    return Intl.message(
      'The result is published · members can see this',
      name: 'voWhoAll',
      desc: '',
      args: [],
    );
  }

  /// `Only the chair and the secretary can see this for now`
  String get voWhoLead {
    return Intl.message(
      'Only the chair and the secretary can see this for now',
      name: 'voWhoLead',
      desc: '',
      args: [],
    );
  }

  /// `No one voted`
  String get voWhoNone {
    return Intl.message('No one voted', name: 'voWhoNone', desc: '', args: []);
  }

  /// `Back to result`
  String get voBackResult {
    return Intl.message(
      'Back to result',
      name: 'voBackResult',
      desc: '',
      args: [],
    );
  }

  /// `{name} (you)`
  String voNameYou(Object name) {
    return Intl.message(
      '$name (you)',
      name: 'voNameYou',
      desc: '',
      args: [name],
    );
  }

  /// `held {date}`
  String rcHeld(Object date) {
    return Intl.message('held $date', name: 'rcHeld', desc: '', args: [date]);
  }

  /// `{type} · tap to read`
  String rcTapToRead(Object type) {
    return Intl.message(
      '$type · tap to read',
      name: 'rcTapToRead',
      desc: '',
      args: [type],
    );
  }

  /// `The file isn’t ready yet`
  String get rcNoFile {
    return Intl.message(
      'The file isn’t ready yet',
      name: 'rcNoFile',
      desc: '',
      args: [],
    );
  }

  /// `Decisions`
  String get rcDecisions {
    return Intl.message('Decisions', name: 'rcDecisions', desc: '', args: []);
  }

  /// `{a} of {n} approved`
  String rcApprovedOf(Object a, Object n) {
    return Intl.message(
      '$a of $n approved',
      name: 'rcApprovedOf',
      desc: '',
      args: [a, n],
    );
  }

  /// `{a} of {n}`
  String rcOfN(Object a, Object n) {
    return Intl.message('$a of $n', name: 'rcOfN', desc: '', args: [a, n]);
  }

  /// `Approvals`
  String get rcApprovals {
    return Intl.message('Approvals', name: 'rcApprovals', desc: '', args: []);
  }

  /// `You approved the minutes`
  String get rcYouApproved {
    return Intl.message(
      'You approved the minutes',
      name: 'rcYouApproved',
      desc: '',
      args: [],
    );
  }

  /// `You rejected the minutes`
  String get rcYouRejected {
    return Intl.message(
      'You rejected the minutes',
      name: 'rcYouRejected',
      desc: '',
      args: [],
    );
  }

  /// `Minutes confirmed`
  String get rcConfirmed {
    return Intl.message(
      'Minutes confirmed',
      name: 'rcConfirmed',
      desc: '',
      args: [],
    );
  }

  /// `Approve`
  String get rcApprove {
    return Intl.message('Approve', name: 'rcApprove', desc: '', args: []);
  }

  /// `Change my answer`
  String get rcChange {
    return Intl.message(
      'Change my answer',
      name: 'rcChange',
      desc: '',
      args: [],
    );
  }

  /// `Reject the minutes`
  String get rcRejectT {
    return Intl.message(
      'Reject the minutes',
      name: 'rcRejectT',
      desc: '',
      args: [],
    );
  }

  /// `The chair and the secretary will see your comment.`
  String get rcRejectS {
    return Intl.message(
      'The chair and the secretary will see your comment.',
      name: 'rcRejectS',
      desc: '',
      args: [],
    );
  }

  /// `What should change?`
  String get rcRejectL {
    return Intl.message(
      'What should change?',
      name: 'rcRejectL',
      desc: '',
      args: [],
    );
  }

  /// `For example: item 3 is missing the fee`
  String get rcRejectH {
    return Intl.message(
      'For example: item 3 is missing the fee',
      name: 'rcRejectH',
      desc: '',
      args: [],
    );
  }

  /// `Send rejection`
  String get rcRejectGo {
    return Intl.message(
      'Send rejection',
      name: 'rcRejectGo',
      desc: '',
      args: [],
    );
  }

  /// `Approved`
  String get rcTagApproved {
    return Intl.message('Approved', name: 'rcTagApproved', desc: '', args: []);
  }

  /// `Rejected`
  String get rcTagRejected {
    return Intl.message('Rejected', name: 'rcTagRejected', desc: '', args: []);
  }

  /// `Waiting`
  String get rcTagWaiting {
    return Intl.message('Waiting', name: 'rcTagWaiting', desc: '', args: []);
  }

  /// `Couldn’t load the approvals`
  String get rcLoadFail {
    return Intl.message(
      'Couldn’t load the approvals',
      name: 'rcLoadFail',
      desc: '',
      args: [],
    );
  }

  /// `No minutes yet`
  String get rcNoMinutes {
    return Intl.message(
      'No minutes yet',
      name: 'rcNoMinutes',
      desc: '',
      args: [],
    );
  }

  /// `The minutes show here once the secretary shares them.`
  String get rcNoMinutesSub {
    return Intl.message(
      'The minutes show here once the secretary shares them.',
      name: 'rcNoMinutesSub',
      desc: '',
      args: [],
    );
  }

  /// `{n, plural, =1{1 reservation} other{{n} reservations}}`
  String rcResN(num n) {
    return Intl.plural(
      n,
      one: '1 reservation',
      other: '$n reservations',
      name: 'rcResN',
      desc: '',
      args: [n],
    );
  }

  /// `Reserve on this decision`
  String get rcReserve {
    return Intl.message(
      'Reserve on this decision',
      name: 'rcReserve',
      desc: '',
      args: [],
    );
  }

  /// `Send reservation`
  String get rcReserveGo {
    return Intl.message(
      'Send reservation',
      name: 'rcReserveGo',
      desc: '',
      args: [],
    );
  }

  /// `Write your reservation`
  String get rcReserveH {
    return Intl.message(
      'Write your reservation',
      name: 'rcReserveH',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw reservation`
  String get rcWithdraw {
    return Intl.message(
      'Withdraw reservation',
      name: 'rcWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `Raise a recommendation`
  String get rrRaise {
    return Intl.message(
      'Raise a recommendation',
      name: 'rrRaise',
      desc: '',
      args: [],
    );
  }

  /// `Received`
  String get rrReceived {
    return Intl.message('Received', name: 'rrReceived', desc: '', args: []);
  }

  /// `Raised`
  String get rrRaised {
    return Intl.message('Raised', name: 'rrRaised', desc: '', args: []);
  }

  /// `Waiting for answer`
  String get rrWaiting {
    return Intl.message(
      'Waiting for answer',
      name: 'rrWaiting',
      desc: '',
      args: [],
    );
  }

  /// `Accepted`
  String get rrAccepted {
    return Intl.message('Accepted', name: 'rrAccepted', desc: '', args: []);
  }

  /// `Declined`
  String get rrDeclined {
    return Intl.message('Declined', name: 'rrDeclined', desc: '', args: []);
  }

  /// `Nothing here yet`
  String get rrEmptyT {
    return Intl.message(
      'Nothing here yet',
      name: 'rrEmptyT',
      desc: '',
      args: [],
    );
  }

  /// `Recommendations sent to this committee, or raised by it, will show here.`
  String get rrEmptyS {
    return Intl.message(
      'Recommendations sent to this committee, or raised by it, will show here.',
      name: 'rrEmptyS',
      desc: '',
      args: [],
    );
  }

  /// `Couldn’t load the recommendations`
  String get rrLoadFail {
    return Intl.message(
      'Couldn’t load the recommendations',
      name: 'rrLoadFail',
      desc: '',
      args: [],
    );
  }

  /// `Recommendation`
  String get rrOne {
    return Intl.message('Recommendation', name: 'rrOne', desc: '', args: []);
  }

  /// `Answer recommendation`
  String get rrAnswerHead {
    return Intl.message(
      'Answer recommendation',
      name: 'rrAnswerHead',
      desc: '',
      args: [],
    );
  }

  /// `Committee answer`
  String get rrAnswer {
    return Intl.message(
      'Committee answer',
      name: 'rrAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Accept`
  String get rrAccept {
    return Intl.message('Accept', name: 'rrAccept', desc: '', args: []);
  }

  /// `Decline`
  String get rrDecline {
    return Intl.message('Decline', name: 'rrDecline', desc: '', args: []);
  }

  /// `Note to {name} (optional)`
  String rrNote(Object name) {
    return Intl.message(
      'Note to $name (optional)',
      name: 'rrNote',
      desc: '',
      args: [name],
    );
  }

  /// `Add a short note`
  String get rrNoteHint {
    return Intl.message(
      'Add a short note',
      name: 'rrNoteHint',
      desc: '',
      args: [],
    );
  }

  /// `Send answer`
  String get rrSendAnswer {
    return Intl.message(
      'Send answer',
      name: 'rrSendAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Send to`
  String get rrTo {
    return Intl.message('Send to', name: 'rrTo', desc: '', args: []);
  }

  /// `Recommendation text (optional)`
  String get rrText {
    return Intl.message(
      'Recommendation text (optional)',
      name: 'rrText',
      desc: '',
      args: [],
    );
  }

  /// `Send recommendation`
  String get rrSend {
    return Intl.message(
      'Send recommendation',
      name: 'rrSend',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw recommendation`
  String get rrWithdraw {
    return Intl.message(
      'Withdraw recommendation',
      name: 'rrWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `Related committees`
  String get rrRelated {
    return Intl.message(
      'Related committees',
      name: 'rrRelated',
      desc: '',
      args: [],
    );
  }

  /// `Sub-committee`
  String get rrSub {
    return Intl.message('Sub-committee', name: 'rrSub', desc: '', args: []);
  }

  /// `voted outside meetings`
  String get cnOutside {
    return Intl.message(
      'voted outside meetings',
      name: 'cnOutside',
      desc: '',
      args: [],
    );
  }

  /// `Open`
  String get cnOpen {
    return Intl.message('Open', name: 'cnOpen', desc: '', args: []);
  }

  /// `Your vote is needed`
  String get cnNeeds {
    return Intl.message(
      'Your vote is needed',
      name: 'cnNeeds',
      desc: '',
      args: [],
    );
  }

  /// `Closes {date}`
  String cnCloses(Object date) {
    return Intl.message(
      'Closes $date',
      name: 'cnCloses',
      desc: '',
      args: [date],
    );
  }

  /// `Closes in {left}`
  String cnClosesIn(Object left) {
    return Intl.message(
      'Closes in $left',
      name: 'cnClosesIn',
      desc: '',
      args: [left],
    );
  }

  /// `Closed {date}`
  String cnClosed(Object date) {
    return Intl.message(
      'Closed $date',
      name: 'cnClosed',
      desc: '',
      args: [date],
    );
  }

  /// `Deadline passed {date}`
  String cnPassedOn(Object date) {
    return Intl.message(
      'Deadline passed $date',
      name: 'cnPassedOn',
      desc: '',
      args: [date],
    );
  }

  /// `{date}, {time}`
  String cnDateTime(Object date, Object time) {
    return Intl.message(
      '$date, $time',
      name: 'cnDateTime',
      desc: '',
      args: [date, time],
    );
  }

  /// `{left} left`
  String cnLeft(Object left) {
    return Intl.message('$left left', name: 'cnLeft', desc: '', args: [left]);
  }

  /// `{d}d {h}h`
  String cnDH(Object d, Object h) {
    return Intl.message('${d}d ${h}h', name: 'cnDH', desc: '', args: [d, h]);
  }

  /// `{h}h {m}m`
  String cnHM(Object h, Object m) {
    return Intl.message('${h}h ${m}m', name: 'cnHM', desc: '', args: [h, m]);
  }

  /// `{m}m`
  String cnM(Object m) {
    return Intl.message('${m}m', name: 'cnM', desc: '', args: [m]);
  }

  /// `When the secretary sends a decision for a vote outside a meeting, it shows here.`
  String get cnEmptyS {
    return Intl.message(
      'When the secretary sends a decision for a vote outside a meeting, it shows here.',
      name: 'cnEmptyS',
      desc: '',
      args: [],
    );
  }

  /// `Couldn’t load decisions`
  String get cnErrT {
    return Intl.message(
      'Couldn’t load decisions',
      name: 'cnErrT',
      desc: '',
      args: [],
    );
  }

  /// `Your vote was saved`
  String get cnSaved {
    return Intl.message(
      'Your vote was saved',
      name: 'cnSaved',
      desc: '',
      args: [],
    );
  }

  /// `You voted {choice}. You can change it until it closes.`
  String cnYouVoted(Object choice) {
    return Intl.message(
      'You voted $choice. You can change it until it closes.',
      name: 'cnYouVoted',
      desc: '',
      args: [choice],
    );
  }

  /// `Back to home`
  String get cnHome {
    return Intl.message('Back to home', name: 'cnHome', desc: '', args: []);
  }

  /// `Change my vote`
  String get cnChange {
    return Intl.message('Change my vote', name: 'cnChange', desc: '', args: []);
  }

  /// `All decisions`
  String get cnAll {
    return Intl.message('All decisions', name: 'cnAll', desc: '', args: []);
  }

  /// `You can follow this decision, but only voting members can vote on it.`
  String get cnNoVoter {
    return Intl.message(
      'You can follow this decision, but only voting members can vote on it.',
      name: 'cnNoVoter',
      desc: '',
      args: [],
    );
  }

  /// `Comment (optional)`
  String get cnComment {
    return Intl.message(
      'Comment (optional)',
      name: 'cnComment',
      desc: '',
      args: [],
    );
  }

  /// `Voting hasn’t opened yet.`
  String get cnDraft {
    return Intl.message(
      'Voting hasn’t opened yet.',
      name: 'cnDraft',
      desc: '',
      args: [],
    );
  }

  /// `This decision was withdrawn. It can’t be voted on.`
  String get cnWithdrawn {
    return Intl.message(
      'This decision was withdrawn. It can’t be voted on.',
      name: 'cnWithdrawn',
      desc: '',
      args: [],
    );
  }

  /// `Approvals hold {pct} of the voting weight`
  String cnWeight(Object pct) {
    return Intl.message(
      'Approvals hold $pct of the voting weight',
      name: 'cnWeight',
      desc: '',
      args: [pct],
    );
  }

  /// `Committee reports`
  String get rtTitle {
    return Intl.message(
      'Committee reports',
      name: 'rtTitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose the year`
  String get rtPickYear {
    return Intl.message(
      'Choose the year',
      name: 'rtPickYear',
      desc: '',
      args: [],
    );
  }

  /// `Attendance`
  String get rtAttendance {
    return Intl.message('Attendance', name: 'rtAttendance', desc: '', args: []);
  }

  /// `Annual`
  String get rtAnnual {
    return Intl.message('Annual', name: 'rtAnnual', desc: '', args: []);
  }

  /// `meetings attended in {year}`
  String rtAttended(Object year) {
    return Intl.message(
      'meetings attended in $year',
      name: 'rtAttended',
      desc: '',
      args: [year],
    );
  }

  /// `within the absence limit`
  String get rtWithin {
    return Intl.message(
      'within the absence limit',
      name: 'rtWithin',
      desc: '',
      args: [],
    );
  }

  /// `near the absence limit`
  String get rtNear {
    return Intl.message(
      'near the absence limit',
      name: 'rtNear',
      desc: '',
      args: [],
    );
  }

  /// `over the absence limit`
  String get rtOver {
    return Intl.message(
      'over the absence limit',
      name: 'rtOver',
      desc: '',
      args: [],
    );
  }

  /// `Absent`
  String get rtMissed {
    return Intl.message('Absent', name: 'rtMissed', desc: '', args: []);
  }

  /// `No meetings yet`
  String get rtNoMeetingsT {
    return Intl.message(
      'No meetings yet',
      name: 'rtNoMeetingsT',
      desc: '',
      args: [],
    );
  }

  /// `Your attendance shows here after the first meeting of the year.`
  String get rtNoMeetingsS {
    return Intl.message(
      'Your attendance shows here after the first meeting of the year.',
      name: 'rtNoMeetingsS',
      desc: '',
      args: [],
    );
  }

  /// `average attendance`
  String get rtAvg {
    return Intl.message(
      'average attendance',
      name: 'rtAvg',
      desc: '',
      args: [],
    );
  }

  /// `at or near the absence limit`
  String get rtRisk {
    return Intl.message(
      'at or near the absence limit',
      name: 'rtRisk',
      desc: '',
      args: [],
    );
  }

  /// `meetings held`
  String get rtHeld {
    return Intl.message('meetings held', name: 'rtHeld', desc: '', args: []);
  }

  /// `scheduled`
  String get rtScheduled {
    return Intl.message('scheduled', name: 'rtScheduled', desc: '', args: []);
  }

  /// `Absence limit: {limit}`
  String rtLimitIs(Object limit) {
    return Intl.message(
      'Absence limit: $limit',
      name: 'rtLimitIs',
      desc: '',
      args: [limit],
    );
  }

  /// `{n} a year`
  String rtPerYear(Object n) {
    return Intl.message('$n a year', name: 'rtPerYear', desc: '', args: [n]);
  }

  /// `{n} in a row`
  String rtInRow(Object n) {
    return Intl.message('$n in a row', name: 'rtInRow', desc: '', args: [n]);
  }

  /// `{name} missed {a} of {n} meetings.`
  String rtRiskOne(Object name, Object a, Object n) {
    return Intl.message(
      '$name missed $a of $n meetings.',
      name: 'rtRiskOne',
      desc: '',
      args: [name, a, n],
    );
  }

  /// `{n, plural, =1{1 member is at or near the absence limit.} other{{n} members are at or near the absence limit.}}`
  String rtRiskMany(num n) {
    return Intl.plural(
      n,
      one: '1 member is at or near the absence limit.',
      other: '$n members are at or near the absence limit.',
      name: 'rtRiskMany',
      desc: '',
      args: [n],
    );
  }

  /// `Meetings in {year}`
  String rtMeetingsIn(Object year) {
    return Intl.message(
      'Meetings in $year',
      name: 'rtMeetingsIn',
      desc: '',
      args: [year],
    );
  }

  /// `{n} held`
  String rtHeldN(Object n) {
    return Intl.message('$n held', name: 'rtHeldN', desc: '', args: [n]);
  }

  /// `{n} scheduled`
  String rtScheduledN(Object n) {
    return Intl.message(
      '$n scheduled',
      name: 'rtScheduledN',
      desc: '',
      args: [n],
    );
  }

  /// `minimum {n}`
  String rtMinN(Object n) {
    return Intl.message('minimum $n', name: 'rtMinN', desc: '', args: [n]);
  }

  /// `{n} more needed`
  String rtMissingN(Object n) {
    return Intl.message(
      '$n more needed',
      name: 'rtMissingN',
      desc: '',
      args: [n],
    );
  }

  /// `Attendance by member`
  String get rtByMember {
    return Intl.message(
      'Attendance by member',
      name: 'rtByMember',
      desc: '',
      args: [],
    );
  }

  /// `Attendance by meeting`
  String get rtByMeeting {
    return Intl.message(
      'Attendance by meeting',
      name: 'rtByMeeting',
      desc: '',
      args: [],
    );
  }

  /// `open tasks`
  String get rtOpen {
    return Intl.message('open tasks', name: 'rtOpen', desc: '', args: []);
  }

  /// `overdue`
  String get rtOverdue {
    return Intl.message('overdue', name: 'rtOverdue', desc: '', args: []);
  }

  /// `done this year`
  String get rtDone {
    return Intl.message('done this year', name: 'rtDone', desc: '', args: []);
  }

  /// `with no owner`
  String get rtNoOwner {
    return Intl.message('with no owner', name: 'rtNoOwner', desc: '', args: []);
  }

  /// `Open tasks with no owner: {n}`
  String rtNoOwnerN(Object n) {
    return Intl.message(
      'Open tasks with no owner: $n',
      name: 'rtNoOwnerN',
      desc: '',
      args: [n],
    );
  }

  /// `{n} overdue`
  String rtOverdueN(Object n) {
    return Intl.message('$n overdue', name: 'rtOverdueN', desc: '', args: [n]);
  }

  /// `{n} due this week`
  String rtSoonN(Object n) {
    return Intl.message(
      '$n due this week',
      name: 'rtSoonN',
      desc: '',
      args: [n],
    );
  }

  /// `Done this year: {n}`
  String rtDoneN(Object n) {
    return Intl.message(
      'Done this year: $n',
      name: 'rtDoneN',
      desc: '',
      args: [n],
    );
  }

  /// `Was due {date}`
  String rtWasDue(Object date) {
    return Intl.message(
      'Was due $date',
      name: 'rtWasDue',
      desc: '',
      args: [date],
    );
  }

  /// `Due {date}`
  String rtDue(Object date) {
    return Intl.message('Due $date', name: 'rtDue', desc: '', args: [date]);
  }

  /// `Overdue`
  String get rtLate {
    return Intl.message('Overdue', name: 'rtLate', desc: '', args: []);
  }

  /// `No tasks for you`
  String get rtNoTasksT {
    return Intl.message(
      'No tasks for you',
      name: 'rtNoTasksT',
      desc: '',
      args: [],
    );
  }

  /// `Tasks given to you in meetings show here with their due dates.`
  String get rtNoTasksS {
    return Intl.message(
      'Tasks given to you in meetings show here with their due dates.',
      name: 'rtNoTasksS',
      desc: '',
      args: [],
    );
  }

  /// `Couldn’t load the tasks`
  String get rtTasksFail {
    return Intl.message(
      'Couldn’t load the tasks',
      name: 'rtTasksFail',
      desc: '',
      args: [],
    );
  }

  /// `decisions made`
  String get rtDecisions {
    return Intl.message(
      'decisions made',
      name: 'rtDecisions',
      desc: '',
      args: [],
    );
  }

  /// `approved by circulation`
  String get rtCircs {
    return Intl.message(
      'approved by circulation',
      name: 'rtCircs',
      desc: '',
      args: [],
    );
  }

  /// `of decisions carried out`
  String get rtCarried {
    return Intl.message(
      'of decisions carried out',
      name: 'rtCarried',
      desc: '',
      args: [],
    );
  }

  /// `{n} carried out`
  String rtCarriedN(Object n) {
    return Intl.message(
      '$n carried out',
      name: 'rtCarriedN',
      desc: '',
      args: [n],
    );
  }

  /// `{n} approved`
  String rtHeldApproved(Object n) {
    return Intl.message(
      '$n approved',
      name: 'rtHeldApproved',
      desc: '',
      args: [n],
    );
  }

  /// `Workload`
  String get rtWorkload {
    return Intl.message('Workload', name: 'rtWorkload', desc: '', args: []);
  }

  /// `{n, plural, =1{1 absence} other{{n} absences}}`
  String rtAbsences(num n) {
    return Intl.plural(
      n,
      one: '1 absence',
      other: '$n absences',
      name: 'rtAbsences',
      desc: '',
      args: [n],
    );
  }

  /// `Mark all as seen`
  String get nfMarkAll {
    return Intl.message(
      'Mark all as seen',
      name: 'nfMarkAll',
      desc: '',
      args: [],
    );
  }

  /// `Unread`
  String get nfUnread {
    return Intl.message('Unread', name: 'nfUnread', desc: '', args: []);
  }

  /// `You’re all caught up`
  String get nfEmptyT {
    return Intl.message(
      'You’re all caught up',
      name: 'nfEmptyT',
      desc: '',
      args: [],
    );
  }

  /// `Votes, mentions, minutes and new tasks will show up here.`
  String get nfEmptyS {
    return Intl.message(
      'Votes, mentions, minutes and new tasks will show up here.',
      name: 'nfEmptyS',
      desc: '',
      args: [],
    );
  }

  /// `Loading the notifications`
  String get nfLoading {
    return Intl.message(
      'Loading the notifications',
      name: 'nfLoading',
      desc: '',
      args: [],
    );
  }

  /// `Couldn’t load the notifications`
  String get nfErrT {
    return Intl.message(
      'Couldn’t load the notifications',
      name: 'nfErrT',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get nfAll {
    return Intl.message('All', name: 'nfAll', desc: '', args: []);
  }

  /// `Votes`
  String get nfVotes {
    return Intl.message('Votes', name: 'nfVotes', desc: '', args: []);
  }

  /// `Minutes`
  String get nfMinutes {
    return Intl.message('Minutes', name: 'nfMinutes', desc: '', args: []);
  }

  /// `Tasks`
  String get nfTasks {
    return Intl.message('Tasks', name: 'nfTasks', desc: '', args: []);
  }

  /// `Earlier`
  String get nfOlder {
    return Intl.message('Earlier', name: 'nfOlder', desc: '', args: []);
  }

  /// `Open`
  String get nfOpen {
    return Intl.message('Open', name: 'nfOpen', desc: '', args: []);
  }

  /// `Open the meeting`
  String get nfOpenMeeting {
    return Intl.message(
      'Open the meeting',
      name: 'nfOpenMeeting',
      desc: '',
      args: [],
    );
  }

  /// `Open the decision`
  String get nfOpenDecision {
    return Intl.message(
      'Open the decision',
      name: 'nfOpenDecision',
      desc: '',
      args: [],
    );
  }

  /// `Open the committee`
  String get nfOpenCommittee {
    return Intl.message(
      'Open the committee',
      name: 'nfOpenCommittee',
      desc: '',
      args: [],
    );
  }

  /// `Open the recommendations`
  String get nfOpenRecs {
    return Intl.message(
      'Open the recommendations',
      name: 'nfOpenRecs',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get nfTitle {
    return Intl.message('Notifications', name: 'nfTitle', desc: '', args: []);
  }

  /// `Push notifications`
  String get pfPush {
    return Intl.message(
      'Push notifications',
      name: 'pfPush',
      desc: '',
      args: [],
    );
  }

  /// `Votes, mentions and reminders`
  String get pfPushS {
    return Intl.message(
      'Votes, mentions and reminders',
      name: 'pfPushS',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get pfNotif {
    return Intl.message('Notifications', name: 'pfNotif', desc: '', args: []);
  }

  /// `Terms of use and privacy`
  String get pfTerms {
    return Intl.message(
      'Terms of use and privacy',
      name: 'pfTerms',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get pfLogout {
    return Intl.message('Log out', name: 'pfLogout', desc: '', args: []);
  }

  /// `Log out of MeetCore?`
  String get pfOutT {
    return Intl.message(
      'Log out of MeetCore?',
      name: 'pfOutT',
      desc: '',
      args: [],
    );
  }

  /// `Automatic`
  String get pfAuto {
    return Intl.message('Automatic', name: 'pfAuto', desc: '', args: []);
  }

  /// `Full name`
  String get pfName {
    return Intl.message('Full name', name: 'pfName', desc: '', args: []);
  }

  /// `Mobile`
  String get pfMobile {
    return Intl.message('Mobile', name: 'pfMobile', desc: '', args: []);
  }

  /// `Work email`
  String get pfEmail {
    return Intl.message('Work email', name: 'pfEmail', desc: '', args: []);
  }

  /// `Date of birth`
  String get pfBirthday {
    return Intl.message(
      'Date of birth',
      name: 'pfBirthday',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get pfAddress {
    return Intl.message('Address', name: 'pfAddress', desc: '', args: []);
  }

  /// `Your organisation manages these details.`
  String get pfLocked {
    return Intl.message(
      'Your organisation manages these details.',
      name: 'pfLocked',
      desc: '',
      args: [],
    );
  }

  /// `Change photo`
  String get pfPhoto {
    return Intl.message('Change photo', name: 'pfPhoto', desc: '', args: []);
  }

  /// `Save changes`
  String get pfSave {
    return Intl.message('Save changes', name: 'pfSave', desc: '', args: []);
  }

  /// `Profile saved`
  String get pfSaved {
    return Intl.message('Profile saved', name: 'pfSaved', desc: '', args: []);
  }

  /// `MeetCore · Version {v}`
  String pfVersion(Object v) {
    return Intl.message(
      'MeetCore · Version $v',
      name: 'pfVersion',
      desc: '',
      args: [v],
    );
  }

  /// `Male`
  String get pfMale {
    return Intl.message('Male', name: 'pfMale', desc: '', args: []);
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
