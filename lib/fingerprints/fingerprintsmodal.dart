import 'package:axis_bank/responsive/appdimension.dart';
import 'package:axis_bank/theme/apptheme.dart';
import 'package:axis_bank/theme/textStyle.dart';
import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class FingerprintModal extends StatelessWidget {
  final LocalAuthentication localAuth;
  final VoidCallback onClose;
  final VoidCallback onSuccess;

  const FingerprintModal({
    super.key,
    required this.localAuth,
    required this.onClose,
    required this.onSuccess,
  });

  Future<void> _authenticate(BuildContext context) async {
    try {
      final bool authenticated = await localAuth.authenticate(
        localizedReason: 'Touch fingerprint to login',
      );
      if (authenticated) {
        onSuccess();
      }
    } catch (_) {
      onClose();
    }
  }

  @override
  Widget build(BuildContext context) {
    AppDimensions.init(context);

    return Stack(
      children: [
        // Dim overlay
        GestureDetector(
          onTap: onClose,
          child: Container(color: Colors.black.withValues(alpha: 0.4)),
        ),

        // Bottom sheet modal
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              AppDimensions.paddingXL,
              AppDimensions.paddingXL,
              AppDimensions.paddingXL,
              AppDimensions.paddingXL * 1.5,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppDimensions.radiusXL),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // App Icon
                Container(
                  width: AppDimensions.appIconSize,
                  height: AppDimensions.appIconSize,
                  decoration: BoxDecoration(
                    color: AppColors.axisRed,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(AppDimensions.radiusLG),
                      right: Radius.circular(AppDimensions.radiusLG),
                    ),

                    child: Image.asset(
                      'assets/images/mlogo.webp',

                      height: AppDimensions.iconLG,
                      width: AppDimensions.iconLG,

                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: AppDimensions.paddingXS),

                Text('Axis Mobile', style: AppTextStyles.modalAppName),

                SizedBox(height: AppDimensions.paddingMD),

                Text(
                  'Fingerprint Authentication',
                  style: AppTextStyles.modalTitle,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: AppDimensions.paddingSM),

                Text(
                  'Touch on the fingerprint sensor to continue.',
                  style: AppTextStyles.modalSubtitle,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: AppDimensions.paddingXS),

                Text(
                  'Touch the fingerprint sensor',
                  style: AppTextStyles.modalHint,
                ),

                SizedBox(height: AppDimensions.paddingLG),

                // Fingerprint Button
                GestureDetector(
                  onTap: () => _authenticate(context),
                  child: Container(
                    width: AppDimensions.fingerprintBtnSize,
                    height: AppDimensions.fingerprintBtnSize,
                    decoration: BoxDecoration(
                      color: AppColors.darkGrey,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.fingerprint,
                      color: AppColors.white,
                      size: AppDimensions.iconXL,
                    ),
                  ),
                ),

                SizedBox(height: AppDimensions.paddingXL),

                // Cancel
                GestureDetector(
                  onTap: onClose,
                  child: Text('Cancel', style: AppTextStyles.cancelBtn),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
