import 'package:axis_bank/responsive/appdimension.dart';
import 'package:axis_bank/theme/apptheme.dart';
import 'package:flutter/material.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle get greeting => TextStyle(
    fontSize: AppDimensions.fontXXL,
    fontWeight: FontWeight.bold,
    color: AppColors.black87,
  );

  static TextStyle get sectionTitle => TextStyle(
    fontSize: AppDimensions.fontMD,
    fontWeight: FontWeight.bold,
    color: AppColors.black87,
  );

  static TextStyle get appVersion =>
      TextStyle(fontSize: AppDimensions.fontSM, color: const Color(0xFF757575));

  static TextStyle get englishLabel =>
      TextStyle(fontSize: AppDimensions.fontSM, color: AppColors.black);

  static TextStyle get forgotPin => TextStyle(
    fontSize: AppDimensions.fontMD,
    fontWeight: FontWeight.w500,
    color: AppColors.axisRed,
  );

  static TextStyle get fingerprintLabel => TextStyle(
    fontSize: AppDimensions.fontMD,
    fontWeight: FontWeight.bold,
    color: AppColors.axisRed,
    //letterSpacing: 1,
  );

  static TextStyle get quickActionLabel => TextStyle(
    fontSize: AppDimensions.fontSM * 1.2,
    color: AppColors.black,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get footerLink => TextStyle(
    fontSize: AppDimensions.fontSM,
    fontWeight: FontWeight.w500,
    color: AppColors.axisRed,
  );

  static TextStyle get footerDivider =>
      TextStyle(color: const Color(0xFFBDBDBD), fontSize: AppDimensions.fontSM);

  static TextStyle get navLabel =>
      TextStyle(fontSize: AppDimensions.fontXS, color: AppColors.black54);

  static TextStyle get numpadKey => TextStyle(
    fontSize: AppDimensions.fontXXL,
    fontWeight: FontWeight.w500,
    color: AppColors.black87,
  );

  static TextStyle get mobileAppCodeBtn => TextStyle(
    color: AppColors.black54,
    fontSize: AppDimensions.fontSM,
    fontWeight: FontWeight.bold,
  );

  // Modal styles
  static TextStyle get modalTitle => TextStyle(
    fontSize: AppDimensions.fontXXL,
    fontWeight: FontWeight.bold,
    color: AppColors.black87,
  );

  static TextStyle get modalSubtitle =>
      TextStyle(fontSize: AppDimensions.fontMD, color: AppColors.black54);

  static TextStyle get modalHint =>
      TextStyle(fontSize: AppDimensions.fontSM, color: AppColors.black45);

  static TextStyle get modalAppName => TextStyle(
    fontSize: AppDimensions.fontMD,
    color: AppColors.black54,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get cancelBtn => TextStyle(
    color: AppColors.axisBlue,
    fontSize: AppDimensions.fontLG,
    fontWeight: FontWeight.w500,
  );
}
