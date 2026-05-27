import 'package:axis_bank/responsive/appdimension.dart';
import 'package:axis_bank/theme/apptheme.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    AppDimensions.init(context);

    return SafeArea(
      child: Drawer(
        backgroundColor: Colors.white,
        width: AppDimensions.screenWidth * 0.82,
        child: Column(
          children: [
            // ── Header ─────────────────────────────────────
            _buildHeader(context),

            // ── Menu Items ─────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildMenuItemCustom(
                      customIcon: SvgPicture.asset(
                        "assets/icons/home.svg",
                        width: AppDimensions.iconMD,
                        height: AppDimensions.iconMD,
                      ),
                      label: 'Home',
                      onTap: () => Navigator.pop(context),
                    ),
                    _buildDivider(),

                    _buildMenuItemCustom(
                      customIcon: SvgPicture.asset(
                        "assets/icons/arrow.svg",
                        width: AppDimensions.iconMD,
                        height: AppDimensions.iconMD,
                      ),
                      label: 'Mobile App Code',
                      onTap: () {},
                    ),
                    _buildDivider(),

                    _buildMenuItemCustom(
                      customIcon: SvgPicture.asset(
                        "assets/icons/upi.svg",
                        width: AppDimensions.iconSM,
                        height: AppDimensions.iconSM / 1.5,
                      ),
                      label: 'UPI dashboard',
                      onTap: () {},
                    ),
                    _buildDivider(),

                    _buildMenuItemCustom(
                      customIcon: SvgPicture.asset(
                        "assets/icons/service.svg",
                        width: AppDimensions.iconMD,
                        height: AppDimensions.iconMD,
                      ),
                      label: 'Services & Support',
                      onTap: () {},
                      hasArrow: true,
                    ),
                    _buildDivider(),

                    _buildMenuItemCustom(
                      customIcon: Image.asset(
                        "assets/images/track.png",
                        width: AppDimensions.iconMD,
                        height: AppDimensions.iconMD,
                      ),
                      label: 'Track Request',
                      onTap: () {},
                    ),
                    _buildDivider(),

                    _buildMenuItemCustom(
                      customIcon: Image.asset(
                        "assets/images/whatsapp.png",
                        width: AppDimensions.iconMD,
                        height: AppDimensions.iconMD,
                      ),
                      label: 'WhatsApp Banking',
                      onTap: () {},
                    ),
                    _buildDivider(),

                    _buildMenuItemCustom(
                      customIcon: Image.asset(
                        "assets/images/chats.png",
                        width: AppDimensions.iconMD * 1.2,
                        height: AppDimensions.iconMD * 1.2,
                      ),
                      label: 'Chat with Axis Aha!',
                      onTap: () {},
                    ),
                    _buildDivider(),

                    _buildMenuItemCustom(
                      customIcon: SvgPicture.asset(
                        "assets/icons/arrow.svg",
                        width: AppDimensions.iconMD,
                        height: AppDimensions.iconMD,
                      ),
                      label: 'Apply now',
                      onTap: () {},
                    ),
                    _buildDivider(),

                    _buildMenuItemCustom(
                      customIcon: SvgPicture.asset(
                        "assets/icons/refer.svg",
                        width: AppDimensions.iconMD,
                        height: AppDimensions.iconMD,
                      ),
                      label: 'Refer a friend',
                      onTap: () {},
                    ),
                    _buildDivider(),

                    _buildMenuItem(
                      icon: Icons.favorite_border,
                      label: 'Beta',
                      onTap: () {},
                      hasArrow: true,
                    ),
                    _buildDivider(),

                    _buildMenuItem(
                      icon: Icons.star_border,
                      label: 'Reward points',
                      onTap: () {},
                    ),
                    _buildDivider(),

                    _buildMenuItem(
                      icon: Icons.settings_outlined,
                      label: 'Settings',
                      onTap: () {},
                    ),
                    _buildDivider(),

                    SizedBox(height: AppDimensions.paddingXL),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color.fromARGB(255, 91, 2, 20),

      padding: EdgeInsets.only(
        // top: MediaQuery.of(context).padding.top + 1,
        top: AppDimensions.paddingSM,
        left: AppDimensions.paddingSM,
        right: AppDimensions.paddingMD,
        bottom: AppDimensions.paddingLG,
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          // LEFT SIDE
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Avatar
              CircleAvatar(
                radius: AppDimensions.iconLG * 1.3,

                backgroundColor: Colors.white.withValues(alpha: 0.85),

                child: Icon(
                  Icons.person_2,
                  size: AppDimensions.iconXL,
                  color: Colors.grey[500],
                ),
              ),

              SizedBox(height: AppDimensions.paddingMD),

              // Name
              Text(
                'Hello akshay',

                style: TextStyle(
                  color: Colors.white,
                  fontSize: AppDimensions.fontXL,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: AppDimensions.paddingXS / 2),

              // Last Login
              Text(
                'Last Login',

                style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: AppDimensions.fontSM,
                ),
              ),

              Text(
                '09:11 PM, 17 May 26',

                style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: AppDimensions.fontSM,
                ),
              ),

              SizedBox(height: AppDimensions.paddingXS / 2),

              // App Version
              Text(
                'App Version 11.30',

                style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: AppDimensions.fontSM,
                ),
              ),
            ],
          ),

          // RIGHT SIDE BUTTON
          Padding(
            padding: EdgeInsets.only(bottom: AppDimensions.paddingXL / 12),

            child: OutlinedButton(
              onPressed: () {},

              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white, width: 1.5),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
                ),

                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingLG,

                  vertical: AppDimensions.paddingXS / 2,
                ),
              ),

              child: Text(
                'View Profile',

                style: TextStyle(
                  color: AppColors.axisLightRed,
                  fontSize: AppDimensions.fontMD,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Menu Item — default ─────────────────────────────────────────────────────
  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool hasArrow = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingLG,
          vertical: AppDimensions.paddingMD,
        ),
        child: Row(
          children: [
            Icon(icon, size: AppDimensions.iconMD, color: Colors.black54),
            SizedBox(width: AppDimensions.paddingMD),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: AppDimensions.fontMD,
                  color: Colors.black87,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            if (hasArrow)
              Icon(
                Icons.chevron_right,
                size: AppDimensions.iconSM,
                color: Colors.black38,
              ),
          ],
        ),
      ),
    );
  }

  // ── Menu Item — custom icon ─────────────────────────────────────────────────
  Widget _buildMenuItemCustom({
    required Widget customIcon,
    required String label,
    required VoidCallback onTap,
    bool hasArrow = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingLG,
          vertical: AppDimensions.paddingMD,
        ),
        child: Row(
          children: [
            customIcon,
            SizedBox(width: AppDimensions.paddingMD),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: AppDimensions.fontMD,
                  color: Colors.black87,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            if (hasArrow)
              Icon(
                Icons.chevron_right,
                size: AppDimensions.iconSM,
                color: AppColors.darkGrey,
              ),
          ],
        ),
      ),
    );
  }

  // Divider 
  Widget _buildDivider() {
    return Container(
      height: 0.5,
      color: Colors.grey[200],
      margin: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLG),
    );
  }


}
