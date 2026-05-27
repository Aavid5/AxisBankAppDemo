import 'package:axis_bank/fingerprints/fingerprintsmodal.dart';
import 'package:axis_bank/responsive/appdimension.dart';
import 'package:axis_bank/screens/homescreen.dart';
import 'package:axis_bank/theme/apptheme.dart';
import 'package:axis_bank/theme/textStyle.dart';
import 'package:axis_bank/utill/LogoPainter.dart';
import 'package:axis_bank/utill/lockicon.dart';
import 'package:axis_bank/utill/opentext.dart';
import 'package:axis_bank/utill/paytocontactsIcon.dart';
import 'package:axis_bank/utill/tagicons.dart';
import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:carousel_slider/carousel_slider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final List<String> _pin = [];
  final int _pinLength = 6;
  bool _showFingerprintModal = false;
  int currentIndex = 0;
  final LocalAuthentication _localAuth = LocalAuthentication();

  Future<void> _onFingerprintTap() async {
    setState(() => _showFingerprintModal = true);

    try {
      final bool canAuthenticate =
          await _localAuth.canCheckBiometrics ||
          await _localAuth.isDeviceSupported();

      if (!canAuthenticate) {
        setState(() => _showFingerprintModal = false);
      }
    } catch (e) {
      setState(() => _showFingerprintModal = false);
    }
  }

  void _onFingerprintSuccess() {
    setState(() => _showFingerprintModal = false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    AppDimensions.init(context); // Initialize responsive dimensions

    return Scaffold(
      backgroundColor: AppColors.greyBg,
      body: Stack(
        children: [
          Column(
            children: [
              _buildHeader(),
              Container(height: 1, color: AppColors.greyBorder),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildGreetingRow(),
                      SizedBox(height: AppDimensions.paddingMD),
                      _buildLoginCard(),
                      //  _buildNumpad(),
                      SizedBox(height: AppDimensions.paddingMD),
                      _buildQuickActions(),
                      SizedBox(height: AppDimensions.paddingMD),
                      _buildBanner(),
                      SizedBox(height: AppDimensions.paddingLG),
                      _buildFooterLinks(),
                      SizedBox(height: AppDimensions.paddingXL * 2),
                    ],
                  ),
                ),
              ),
              _buildBottomNav(),
            ],
          ),

          // Fingerprint Modal overlay
          if (_showFingerprintModal)
            FingerprintModal(
              localAuth: _localAuth,
              onClose: () => setState(() => _showFingerprintModal = false),
              onSuccess: _onFingerprintSuccess,
            ),
        ],
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      color: AppColors.white,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.only(
            // horizontal: AppDimensions.paddingSM,
            // top: AppDimensions.paddingSM,
            // bottom: AppDimensions.paddingSM,
            right: AppDimensions.paddingMD,

            // vertical: AppDimensions.paddingSM,
          ),
          child: Row(
            children: [
              _buildLogo(),
              const Spacer(),
              Text('App Version 11.30', style: AppTextStyles.appVersion),
              SizedBox(width: AppDimensions.paddingSM),
              _buildLanguageSelector(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ── Red box with diagonal cut ──────────────────────
        SizedBox(
          width: 80,
          height: 48,
          child: CustomPaint(
            painter: LogoPainter(),
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Image.asset(
                  'assets/images/logo.webp',
                  height: 22,
                  width: 22,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),

        // ── "open" text — OpenTextBanner se ───────────────
        OpenTextBanner(width: 100, height: 120),
      ],
    );
  }

  Widget _buildLanguageSelector() {
    return Row(
      children: [
        Icon(
          Icons.language,
          color: AppColors.black,
          size: AppDimensions.iconSM,
        ),
        SizedBox(width: AppDimensions.paddingXS / 2),
        Text('English', style: AppTextStyles.englishLabel),
        Icon(
          Icons.keyboard_arrow_down,
          color: AppColors.black54,
          size: AppDimensions.iconSM,
        ),
      ],
    );
  }

  // ── Login Card ──────────────────────────────────────────────────────────────
  Widget _buildLoginCard() {
    return Container(
      margin: EdgeInsets.all(AppDimensions.paddingMD),
      padding: EdgeInsets.all(AppDimensions.paddingLG),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppDimensions.paddingLG),
          Text('Login with mPIN', style: AppTextStyles.sectionTitle),
          SizedBox(height: AppDimensions.paddingMD),
          _buildPinBoxes(),
          SizedBox(height: AppDimensions.paddingLG),
          Text('Forgot mPIN', style: AppTextStyles.forgotPin),
          SizedBox(height: AppDimensions.paddingLG),

          Divider(color: AppColors.greyBorder),
          SizedBox(height: AppDimensions.paddingLG),
          _buildFingerprintButton(),
          SizedBox(height: AppDimensions.paddingLG),
        ],
      ),
    );
  }

  Widget _buildGreetingRow() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMD,
        vertical: AppDimensions.paddingSM,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              'Hi, akshay',
              style: AppTextStyles.greeting,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          SizedBox(width: AppDimensions.paddingSM),

          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
                onTap: () {},
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingMD,
                    vertical: AppDimensions.paddingSM,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Mobile App Code',
                        style: AppTextStyles.mobileAppCodeBtn,
                      ),

                      SizedBox(width: AppDimensions.paddingXS),

                      Icon(
                        Icons.stay_current_portrait_outlined,
                        size: AppDimensions.iconSM,
                        color: AppColors.axisRed,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPinBoxes() {
    return Row(
      children: List.generate(_pinLength, (index) {
        final bool filled = index < _pin.length;
        return Container(
          width: AppDimensions.pinBoxWidth,
          height: AppDimensions.pinBoxHeight,
          margin: EdgeInsets.only(right: AppDimensions.paddingXS),
          decoration: BoxDecoration(
            border: Border.all(
              color: filled ? AppColors.axisRed : AppColors.greyBorder,
              width: filled ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
            color: filled ? AppColors.axisLightRed : const Color(0xFFFAFAFA),
          ),
          child: filled
              ? Center(
                  child: Icon(
                    Icons.circle,
                    size: AppDimensions.iconSM * 0.55,
                    color: AppColors.axisRed,
                  ),
                )
              : null,
        );
      }),
    );
  }

  Widget _buildFingerprintButton() {
    return Center(
      child: GestureDetector(
        onTap: _onFingerprintTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.fingerprint,
              color: AppColors.axisRed,
              size: AppDimensions.iconMD,
            ),
            SizedBox(width: AppDimensions.paddingXS),
            Text('USE FINGERPRINT', style: AppTextStyles.fingerprintLabel),
          ],
        ),
      ),
    );
  }

  // ── Quick Actions ───────────────────────────────────────────────────────────
  Widget _buildQuickActions() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMD),
      child: Row(
        children: [
          Expanded(
            child: _buildQuickActionTile(
              customIcon: CustomPaint(
                painter: ContactIconPainter(color: (AppColors.axisRed)),
                size: Size(
                  AppDimensions.iconMD * 1.1,
                  AppDimensions.iconMD * 1,
                ),
              ),
              label: 'Pay to contacts',
            ),
          ),
          SizedBox(width: AppDimensions.paddingSM),
          Expanded(
            child: _buildQuickActionTile(
              icon: Icons.dashboard_outlined,
              label: 'Scan & Pay',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionTile({
    IconData? icon,
    Widget? customIcon,
    required String label,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingSM),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Custom icon ya normal icon
          if (customIcon != null)
            customIcon
          else
            Icon(
              icon,
              color: AppColors.axisRed,
              size: AppDimensions.iconSM * 1.3,
            ),
          SizedBox(width: AppDimensions.paddingXS),
          Text(label, style: AppTextStyles.quickActionLabel),
        ],
      ),
    );
  }

  // ── Banner ──────────────────────────────────────────────────────────────────
  final List<String> bannerImages = [
    'assets/images/banner.jpg',
    'assets/images/banner.jpg',
    'assets/images/banner.jpg',
  ];
  Widget _buildBanner() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMD),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
            child: CarouselSlider(
              options: CarouselOptions(
                height: AppDimensions.screenHeight * 0.18,
                autoPlay: false,
                viewportFraction: 1,
                enlargeCenterPage: false,
                autoPlayInterval: const Duration(seconds: 3),

                onPageChanged: (index, reason) {
                  setState(() {
                    currentIndex = index;
                  });
                },
              ),

              items: bannerImages.map((image) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
                  child: Image.asset(
                    image,
                    width: double.infinity,
                    height:
                        AppDimensions.screenHeight * 0.18, // ← height yahan do
                    fit: BoxFit.contain,
                    // loadingBuilder: (context, child, loadingProgress) {
                    //   if (loadingProgress == null) return child;
                    //   return Container(
                    //     // height yahan nahi chahiye — upar se milegi
                    //     color: Colors.grey.shade100,
                    //     child: const Center(
                    //       child: CircularProgressIndicator(
                    //         color: AppColors.axisRed,
                    //         strokeWidth: 2,
                    //       ),
                    //     ),
                    //   );
                    // },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade100,
                        child: const Center(
                          child: Icon(
                            Icons.broken_image_outlined,
                            color: Colors.grey,
                            size: 32,
                          ),
                        ),
                      );
                    },
                  ),
                );
              }).toList(),
            ),
          ),
        ),

        SizedBox(height: AppDimensions.paddingSM),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: bannerImages.asMap().entries.map((entry) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: currentIndex == entry.key ? 18 : 8,
              height: 8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: currentIndex == entry.key
                    ? AppColors.axisRed
                    : Colors.grey.shade400,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ── Footer Links ────────────────────────────────────────────────────────────
  Widget _buildFooterLinks() {
    final links = ['Security Tips', 'Privacy Policy', 'Not You?'];

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMD,
        vertical: AppDimensions.paddingSM,
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppDimensions.paddingSM,
        children: List.generate(links.length, (index) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () {},
                child: Text(links[index], style: AppTextStyles.footerLink),
              ),

              if (index != links.length - 1)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingXS,
                  ),
                  child: Text('|', style: AppTextStyles.footerDivider),
                ),
            ],
          );
        }),
      ),
    );
  }

  // ── Bottom Navigation ───────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingXS),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(icon: Icons.touch_app_outlined, label: 'Apply now'),
              _buildNavItem(icon: Icons.headset_mic_outlined, label: 'Support'),
              // ── View Balance — custom lock icon ──────────
              _buildNavItem(
                label: 'View Balance',
                customIcon: CustomPaint(
                  painter: LockIconPainter(color: AppColors.black54),
                  size: Size(AppDimensions.iconMD, AppDimensions.iconMD),
                ),
              ),
              _buildNavItem(
                label: 'Grab deals',
                customIcon: CustomPaint(
                  painter: TagIconPainter(color: AppColors.black54),
                  size: Size(AppDimensions.iconMD, AppDimensions.iconMD),
                ),
              ),
              _buildNavItem(icon: Icons.more_horiz, label: 'More'),
            ],
          ),
        ),
      ),
    );
  }

  // ── Nav item helper ───────────────────────────────────────────────────────────
  Widget _buildNavItem({
    IconData? icon,
    Widget? customIcon,
    required String label,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (customIcon != null)
          customIcon
        else
          Icon(icon, size: AppDimensions.iconMD, color: AppColors.black54),
        SizedBox(height: AppDimensions.paddingXS / 2),
        Text(label, style: AppTextStyles.navLabel),
      ],
    );
  }
}
