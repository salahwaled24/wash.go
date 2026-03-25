import 'package:flutter/cupertino.dart';

import '../../l10n/app_localizations.dart';

class PhoneUtils {

  static String formatPhoneForDisplay(String? phone) {
    if (phone == null || phone.isEmpty) return "";

    if (phone.startsWith("968")) {
      return phone.substring(3);
    }

    return phone;
  }

  static String formatPhoneForRequest(String phone) {
    phone = phone.trim();

    phone = phone.replaceFirst(RegExp(r'^0+'), '');

    return "968$phone";
  }
  static String? validatePhone(String? value, BuildContext context) {
    var tr=AppLocalizations.of(context)!;
    if (value == null || value.isEmpty) {
      return tr.pleaseEnterYourPhoneNumber;
    }

    value = value.trim();
    if (value.startsWith('0')) {
      final regex = RegExp(r'^0[0-9]{9}$');
      if (!regex.hasMatch(value)) {
        return tr.thePhoneNumberMustBe10DigitsLong;
      }
    }
    else{
      final regex = RegExp(r'^[0-9]{9}$');
      if (!regex.hasMatch(value)) {
        return tr.thePhoneNumberMustBe9Digits;
      }
    }

    return null;
  }
}