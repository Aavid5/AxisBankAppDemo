import 'package:flutter/material.dart';

class AppDimensions {
  AppDimensions._();

  static late double _width;
  static late double _height;

  /// Call this once in build() before using any dimension
  static void init(BuildContext context) {
    _width = MediaQuery.of(context).size.width;
    _height = MediaQuery.of(context).size.height;
  }

  // ── Screen ──────────────────────────────────────────────
  static double get screenWidth => _width;
  static double get screenHeight => _height;

  // ── Breakpoints ─────────────────────────────────────────
  static bool get isSmall => _width < 360;
  static bool get isMedium => _width >= 360 && _width < 420;
  static bool get isLarge => _width >= 420;

  // ── Padding / Margin ────────────────────────────────────
  static double get paddingXS => _width * 0.02; // ~8
  static double get paddingSM => _width * 0.03; // ~11
  static double get paddingMD => _width * 0.04; // ~15
  static double get paddingLG => _width * 0.05; // ~19
  static double get paddingXL => _width * 0.06; // ~23

  // ── Font Sizes ──────────────────────────────────────────
  static double get fontXS => _width * 0.028; // ~11
  static double get fontSM => _width * 0.025; // ~12
  static double get fontMD => _width * 0.036; // ~14
  static double get fontLG => _width * 0.042; // ~16
  static double get fontXL => _width * 0.050; // ~19
  static double get fontXXL => _width * 0.058; // ~22

  // ── Icon Sizes ──────────────────────────────────────────
  static double get iconSM => _width * 0.040; // ~17
  static double get iconMD => _width * 0.055; // ~21
  static double get iconLG => _width * 0.065; // ~25
  static double get iconXL => _width * 0.10; // ~38

  // ── PIN Box ─────────────────────────────────────────────
  static double get pinBoxWidth => _width * 0.105;
  static double get pinBoxHeight => _width * 0.115;

  // ── Numpad key ──────────────────────────────────────────
  static double get numpadKeyWidth => _width * 0.21;
  static double get numpadKeyHeight => _height * 0.072;

  // ── Border Radius ───────────────────────────────────────
  static double get radiusSM => 6.0;
  static double get radiusMD => 10.0;
  static double get radiusLG => 14.0;
  static double get radiusXL => 24.0;

  // ── App Icon (fingerprint modal) ────────────────────────
  static double get appIconSize => _width * 0.14;

  // ── Fingerprint Button ──────────────────────────────────
  static double get fingerprintBtnSize => _width * 0.18;
}
