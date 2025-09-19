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

  /// `News App`
  String get appTitle {
    return Intl.message('News App', name: 'appTitle', desc: '', args: []);
  }

  /// `ُEverything is new`
  String get subTitle {
    return Intl.message(
      'ُEverything is new',
      name: 'subTitle',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to News-App`
  String get welcomeMessage {
    return Intl.message(
      'Welcome to News-App',
      name: 'welcomeMessage',
      desc: '',
      args: [],
    );
  }

  /// `LOGIN`
  String get loginButton {
    return Intl.message('LOGIN', name: 'loginButton', desc: '', args: []);
  }

  /// `SIGNUP`
  String get signupButton {
    return Intl.message('SIGNUP', name: 'signupButton', desc: '', args: []);
  }

  /// `LOGOUT`
  String get logoutButton {
    return Intl.message('LOGOUT', name: 'logoutButton', desc: '', args: []);
  }

  /// `Email`
  String get emailHint {
    return Intl.message('Email', name: 'emailHint', desc: '', args: []);
  }

  /// `Password`
  String get passwordHint {
    return Intl.message('Password', name: 'passwordHint', desc: '', args: []);
  }

  /// `Don't have an Account ? `
  String get dontHaveAccountMessage {
    return Intl.message(
      'Don\'t have an Account ? ',
      name: 'dontHaveAccountMessage',
      desc: '',
      args: [],
    );
  }

  /// `Already have an Account ? `
  String get alreadyHaveAccountMessage {
    return Intl.message(
      'Already have an Account ? ',
      name: 'alreadyHaveAccountMessage',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get signinNavigator {
    return Intl.message('Sign In', name: 'signinNavigator', desc: '', args: []);
  }

  /// `Sign Up`
  String get signUpNavigator {
    return Intl.message('Sign Up', name: 'signUpNavigator', desc: '', args: []);
  }

  /// `weak password`
  String get weakPassword {
    return Intl.message(
      'weak password',
      name: 'weakPassword',
      desc: '',
      args: [],
    );
  }

  /// `This account already exist`
  String get emailExist {
    return Intl.message(
      'This account already exist',
      name: 'emailExist',
      desc: '',
      args: [],
    );
  }

  /// `Sign up Successfully`
  String get signUpSuccess {
    return Intl.message(
      'Sign up Successfully',
      name: 'signUpSuccess',
      desc: '',
      args: [],
    );
  }

  /// `This Field is required`
  String get inputRequiredValidator {
    return Intl.message(
      'This Field is required',
      name: 'inputRequiredValidator',
      desc: '',
      args: [],
    );
  }

  /// `Must be 8 letters at lest`
  String get passwordLength {
    return Intl.message(
      'Must be 8 letters at lest',
      name: 'passwordLength',
      desc: '',
      args: [],
    );
  }

  /// `Must be an email`
  String get chekIsEmail {
    return Intl.message(
      'Must be an email',
      name: 'chekIsEmail',
      desc: '',
      args: [],
    );
  }

  /// `Sign in Successfully`
  String get signInSuccess {
    return Intl.message(
      'Sign in Successfully',
      name: 'signInSuccess',
      desc: '',
      args: [],
    );
  }

  /// `User not found`
  String get userNotFound {
    return Intl.message(
      'User not found',
      name: 'userNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Wrong Password`
  String get wrongPassword {
    return Intl.message(
      'Wrong Password',
      name: 'wrongPassword',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get Language {
    return Intl.message('Language', name: 'Language', desc: '', args: []);
  }

  /// `English`
  String get en {
    return Intl.message('English', name: 'en', desc: '', args: []);
  }

  /// `العربية`
  String get ar {
    return Intl.message('العربية', name: 'ar', desc: '', args: []);
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `Home`
  String get HomeTitle {
    return Intl.message('Home', name: 'HomeTitle', desc: '', args: []);
  }

  /// `Settings`
  String get settingsTitle {
    return Intl.message('Settings', name: 'settingsTitle', desc: '', args: []);
  }

  /// `Profile`
  String get profileTitle {
    return Intl.message('Profile', name: 'profileTitle', desc: '', args: []);
  }

  /// `Exit`
  String get exitTitle {
    return Intl.message('Exit', name: 'exitTitle', desc: '', args: []);
  }

  /// `Logout`
  String get logoutTitle {
    return Intl.message('Logout', name: 'logoutTitle', desc: '', args: []);
  }

  /// `Logout Confirm`
  String get dialogTitle {
    return Intl.message(
      'Logout Confirm',
      name: 'dialogTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to logout ?`
  String get dialogText {
    return Intl.message(
      'Are you sure you want to logout ?',
      name: 'dialogText',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get dialogYes {
    return Intl.message('Yes', name: 'dialogYes', desc: '', args: []);
  }

  /// `No`
  String get dialogNo {
    return Intl.message('No', name: 'dialogNo', desc: '', args: []);
  }

  /// `Technology`
  String get technologyCategory {
    return Intl.message(
      'Technology',
      name: 'technologyCategory',
      desc: '',
      args: [],
    );
  }

  /// `Busniess`
  String get busniessCategory {
    return Intl.message(
      'Busniess',
      name: 'busniessCategory',
      desc: '',
      args: [],
    );
  }

  /// `Helth`
  String get helthCategory {
    return Intl.message('Helth', name: 'helthCategory', desc: '', args: []);
  }

  /// `Sports`
  String get sportsCategory {
    return Intl.message('Sports', name: 'sportsCategory', desc: '', args: []);
  }

  /// `Entertaiment`
  String get entertaimentCategory {
    return Intl.message(
      'Entertaiment',
      name: 'entertaimentCategory',
      desc: '',
      args: [],
    );
  }

  /// `Science`
  String get scienceCategory {
    return Intl.message('Science', name: 'scienceCategory', desc: '', args: []);
  }

  /// `General`
  String get generalCategory {
    return Intl.message('General', name: 'generalCategory', desc: '', args: []);
  }

  /// `Article Details`
  String get articleDetails {
    return Intl.message(
      'Article Details',
      name: 'articleDetails',
      desc: '',
      args: [],
    );
  }

  /// `Vistit Official Website`
  String get source {
    return Intl.message(
      'Vistit Official Website',
      name: 'source',
      desc: '',
      args: [],
    );
  }

  /// `Article Source`
  String get sourceTitle {
    return Intl.message(
      'Article Source',
      name: 'sourceTitle',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get descriptionTitle {
    return Intl.message(
      'Description',
      name: 'descriptionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Content`
  String get contentTitle {
    return Intl.message('Content', name: 'contentTitle', desc: '', args: []);
  }

  /// `Published At`
  String get publishedAtTitle {
    return Intl.message(
      'Published At',
      name: 'publishedAtTitle',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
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
