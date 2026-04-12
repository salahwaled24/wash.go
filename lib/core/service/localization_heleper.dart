import 'package:flutter/widgets.dart';
import '../../l10n/app_localizations.dart';

extension LocalizationHelper on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  String appTr(String key) {
    final localizations = AppLocalizations.of(this)!;

    switch (key) {
      case 'error_unexpected':
        return localizations.error_unexpected;
      case 'error_invalid_password':
        return localizations.error_invalid_password;

      case 'error_invalid_credentials':
        return localizations.error_invalid_credentials;

      case 'error_user_not_found':
        return localizations.error_user_not_found;

      case 'error_unauthorized':
        return localizations.error_unauthorized;

      case 'error_connection_timeout':
        return localizations.error_connection_timeout;

      case 'error_no_internet':
        return localizations.error_no_internet;
      case 'error_invalid_otp':
        return localizations.error_invalid_otp;

      default:
        return localizations.error_unexpected;
    }
  }
}
