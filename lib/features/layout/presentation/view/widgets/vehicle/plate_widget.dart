import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_radius.dart';
import '../../../../../../core/utils/app_spacing.dart';
import '../../../../../../core/utils/app_text_style.dart';
import '../../../../../../l10n/app_localizations.dart';

class PlateWidget extends StatefulWidget {
  final String carType;
  final TextEditingController firstController;
  final TextEditingController secondController;
  final bool isReadOnly;

  const PlateWidget({
    super.key,
    required this.carType,
    required this.firstController,
    required this.secondController,
    this.isReadOnly = false,
  });

  @override
  State<PlateWidget> createState() => _PlateWidgetState();
}

class _PlateWidgetState extends State<PlateWidget> {
  static const Map<String, String> _enToArabicMap = {
    'A': 'ا',
    'B': 'ب',
    'C': 'س',
    'D': 'د',
    'E': 'ع',
    'F': 'ف',
    'G': 'ج',
    'H': 'ح',
    'I': 'ي',
    'J': 'ج',
    'K': 'ك',
    'L': 'ل',
    'M': 'م',
    'N': 'ن',
    'O': 'و',
    'P': 'ب',
    'Q': 'ق',
    'R': 'ر',
    'S': 'س',
    'T': 'ط',
    'U': 'ي',
    'V': 'ف',
    'W': 'و',
    'X': 'س',
    'Y': 'ي',
    'Z': 'ز',
  };

  static const Map<String, String> _arToEnglishMap = {
    'ا': 'A',
    'أ': 'A',
    'إ': 'A',
    'آ': 'A',
    'ب': 'B',
    'ت': 'T',
    'ث': 'TH',
    'ج': 'J',
    'ح': 'H',
    'خ': 'KH',
    'د': 'D',
    'ذ': 'Z',
    'ر': 'R',
    'ز': 'Z',
    'س': 'S',
    'ش': 'SH',
    'ص': 'S',
    'ض': 'D',
    'ط': 'T',
    'ظ': 'Z',
    'ع': 'E',
    'غ': 'GH',
    'ف': 'F',
    'ق': 'K',
    'ك': 'K',
    'ل': 'L',
    'م': 'M',
    'ن': 'N',
    'ه': 'H',
    'و': 'W',
    'ي': 'Y',
    'ى': 'Y',
  };

  @override
  void initState() {
    super.initState();
    widget.firstController.addListener(_rebuild);
  }

  @override
  void dispose() {
    widget.firstController.removeListener(_rebuild);
    super.dispose();
  }

  void _rebuild() {
    setState(() {});
  }

  String _getEnglishMapping(String arabicText) {
    String englishText = '';
    for (int i = 0; i < arabicText.length; i++) {
      String char = arabicText[i].toUpperCase();
      if (char == ' ') {
        englishText += ' ';
      } else {
        englishText += _arToEnglishMap[char] ?? char;
      }
    }
    return englishText;
  }

  @override
  Widget build(BuildContext context) {
    final isPrivate =
        widget.carType == AppLocalizations.of(context)!.privateCar;
    final plateColor = isPrivate ? AppColors.orangeColor : AppColors.redColor;
    final textColor = isPrivate ? AppColors.blackColor : AppColors.whiteColor;
    final borderColor = isPrivate ? AppColors.blackColor : AppColors.whiteColor;

    return Container(
      decoration: BoxDecoration(
        color: plateColor,
        borderRadius: BorderRadius.circular(AppRadius.r8),
        border: Border.all(color: borderColor, width: 1),
      ),
      padding: const EdgeInsets.all(4), // Outer border padding
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.r8),
          border: Border.all(color: plateColor, width: 1),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.r8),
            border: Border.all(color: borderColor, width: 1),
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),

          child: IntrinsicHeight(
            child: Row(
              children: [
                Expanded(flex: 3, child: _buildNumbersField(textColor)),
                VerticalDivider(color: borderColor, thickness: 1.5, width: .9),
                Expanded(flex: 4, child: _buildLettersField(textColor)),
                VerticalDivider(color: borderColor, thickness: 1.5, width: .9),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context)!.oman,
                      style: AppTextStyles.inter400_14.copyWith(
                        color: textColor,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNumbersField(Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: TextFormField(
          controller: widget.secondController,
          readOnly: widget.isReadOnly,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          style: AppTextStyles.inter500_18.copyWith(
            color: textColor,
            letterSpacing: AppSpacing.s4,
          ),
          decoration: InputDecoration(
            isDense: true,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            hintText: "-",
            hintStyle: TextStyle(
              color: textColor.withOpacity(0.7),
              fontSize: 18,
            ),
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ),
    );
  }

  Widget _buildLettersField(Color textColor) {
    bool hasText = widget.firstController.text.isNotEmpty;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: hasText ? 24 : null,
            child: TextFormField(
              controller: widget.firstController,
              readOnly: widget.isReadOnly,
              textAlign: TextAlign.center,
              inputFormatters: [ArabicTransliteratorFormatter(_enToArabicMap)],
              style: AppTextStyles.inter500_18.copyWith(
                color: textColor,
                letterSpacing: AppSpacing.s4,
              ),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                hintText: "- -",
                hintStyle: TextStyle(
                  color: textColor.withOpacity(0.7),
                  fontSize: 18,
                ),
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (hasText)
            SizedBox(
              height: 24,
              child: Center(
                child: Text(
                  _getEnglishMapping(widget.firstController.text),
                  style: AppTextStyles.inter500_18.copyWith(
                    color: textColor,
                    letterSpacing: AppSpacing.s4,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ArabicTransliteratorFormatter extends TextInputFormatter {
  final Map<String, String> translationMap;

  ArabicTransliteratorFormatter(this.translationMap);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String newText = '';
    for (int i = 0; i < newValue.text.length; i++) {
      String char = newValue.text[i].toUpperCase();
      if (translationMap.containsKey(char)) {
        newText += translationMap[char]!;
      } else {
        newText += char;
      }
    }
    return TextEditingValue(text: newText, selection: newValue.selection);
  }
}
