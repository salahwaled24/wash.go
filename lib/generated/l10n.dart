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

  /// `Hello`
  String get hello {
    return Intl.message('Hello', name: 'hello', desc: '', args: []);
  }

  /// `Something went wrong`
  String get error_unexpected {
    return Intl.message(
      'Something went wrong',
      name: 'error_unexpected',
      desc: '',
      args: [],
    );
  }

  /// `Invalid password`
  String get error_invalid_password {
    return Intl.message(
      'Invalid password',
      name: 'error_invalid_password',
      desc: '',
      args: [],
    );
  }

  /// `Invalid login credentials`
  String get error_invalid_credentials {
    return Intl.message(
      'Invalid login credentials',
      name: 'error_invalid_credentials',
      desc: '',
      args: [],
    );
  }

  /// `User not found`
  String get error_user_not_found {
    return Intl.message(
      'User not found',
      name: 'error_user_not_found',
      desc: '',
      args: [],
    );
  }

  /// `You are not authorized`
  String get error_unauthorized {
    return Intl.message(
      'You are not authorized',
      name: 'error_unauthorized',
      desc: '',
      args: [],
    );
  }

  /// `Your account has been suspended`
  String get error_account_suspended {
    return Intl.message(
      'Your account has been suspended',
      name: 'error_account_suspended',
      desc: '',
      args: [],
    );
  }

  /// `Connection timeout. Please try again.`
  String get error_connection_timeout {
    return Intl.message(
      'Connection timeout. Please try again.',
      name: 'error_connection_timeout',
      desc: '',
      args: [],
    );
  }

  /// `Request took too long to send`
  String get error_send_timeout {
    return Intl.message(
      'Request took too long to send',
      name: 'error_send_timeout',
      desc: '',
      args: [],
    );
  }

  /// `Server is taking too long to respond`
  String get error_receive_timeout {
    return Intl.message(
      'Server is taking too long to respond',
      name: 'error_receive_timeout',
      desc: '',
      args: [],
    );
  }

  /// `Secure connection failed`
  String get error_bad_certificate {
    return Intl.message(
      'Secure connection failed',
      name: 'error_bad_certificate',
      desc: '',
      args: [],
    );
  }

  /// `No internet connection`
  String get error_no_internet {
    return Intl.message(
      'No internet connection',
      name: 'error_no_internet',
      desc: '',
      args: [],
    );
  }

  /// `Unable to reach server`
  String get error_connection_error {
    return Intl.message(
      'Unable to reach server',
      name: 'error_connection_error',
      desc: '',
      args: [],
    );
  }

  /// `Secure connection failed (SSL)`
  String get error_ssl_failed {
    return Intl.message(
      'Secure connection failed (SSL)',
      name: 'error_ssl_failed',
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
