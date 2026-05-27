import 'package:axis_bank/responsive/appdimension.dart';
import 'package:axis_bank/screens/serviveScreen.dart';
import 'package:axis_bank/screens/statementscreen.dart';
import 'package:axis_bank/theme/apptheme.dart';
import 'package:axis_bank/utill/add_transaction_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AccountDetailScreen extends StatefulWidget {
  const AccountDetailScreen({super.key});

  @override
  State<AccountDetailScreen> createState() => _AccountDetailScreenState();
}

class _AccountDetailScreenState extends State<AccountDetailScreen> {
  int _selectedTab = 0; // 0=Details, 1=Statement, 2=Services

  @override
  Widget build(BuildContext context) {
    AppDimensions.init(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF0EEF8), // light purple-grey bg
      body: Column(
        children: [
          _buildAppBar(context),
          Expanded(
            child: _selectedTab == 0
                ? SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildAmbBanner(),

                        _buildBalanceCard(),

                        SizedBox(height: AppDimensions.paddingMD),

                        _buildAccountDetailsCard(),

                        SizedBox(height: AppDimensions.paddingMD),

                        _buildSafeSecureBanner(),

                        SizedBox(height: AppDimensions.paddingXL * 2),
                      ],
                    ),
                  )
                : _selectedTab == 1
                ? const StatementScreen()
                // Services Tab
                : ServicesScreen(),
          ),
          _buildBottomNav(),
        ],
      ),
    );
  }

  // ── App Bar ─────────────────────────────────────────────────────────────────
  Widget _buildAppBar(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMD,
            vertical: AppDimensions.paddingSM,
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.arrow_back,
                  color: Colors.black87,
                  size: AppDimensions.iconMD,
                ),
              ),
              SizedBox(width: AppDimensions.paddingMD),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Savings A/c',
                    style: TextStyle(
                      fontSize: AppDimensions.fontMD * 1.2,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    '9210 1004 8980 279',
                    style: TextStyle(
                      fontSize: AppDimensions.fontSM,
                      color: Colors.black45,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Icon(
                Icons.more_vert,
                color: Colors.black54,
                size: AppDimensions.iconMD,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── AMB Banner ──────────────────────────────────────────────────────────────
  Widget _buildAmbBanner() {
    return Container(
      //color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingSM,
        //vertical: AppDimensions.paddingSM,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMD,
          vertical: AppDimensions.paddingSM,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF1FBF3),
          borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
          border: Border.all(color: const Color(0xFFB2DFDB), width: 0.3),
        ),
        child: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 20),
            SizedBox(width: AppDimensions.paddingXS),
            Expanded(
              child: Text(
                'Average monthly balance is maintained',
                style: TextStyle(
                  fontSize: AppDimensions.fontSM,
                  color: Colors.black87,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.black45, size: 20),
          ],
        ),
      ),
    );
  }

  // ── Balance Card ─────────────────────────────────────────────────────────────
  Widget _buildBalanceCard() {
    return Container(
      margin: EdgeInsets.all(AppDimensions.paddingMD),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F0FB),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Balance section — light purple background
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: AppDimensions.paddingXL,
              horizontal: AppDimensions.paddingMD,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppDimensions.radiusLG),
                topRight: Radius.circular(AppDimensions.radiusLG),
              ),
            ),
            child: Column(
              children: [
                Text(
                  'A/C BALANCE',
                  style: TextStyle(
                    fontSize: AppDimensions.fontSM,
                    color: Colors.black,
                    letterSpacing: 1,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: AppDimensions.paddingXS),
                Text(
                  '₹ 63,753.72',
                  style: TextStyle(
                    fontSize: AppDimensions.fontXXL,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: AppDimensions.paddingSM),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    'BALANCE DETAILS',
                    style: TextStyle(
                      fontSize: AppDimensions.fontSM,
                      color: AppColors.axisRed,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Divider
          Container(height: 1, color: const Color(0xFFEEEEEE)),

          // Add Money | Send Money
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,

                        builder: (_) => AddTransactionDialog(
                          onTransactionAdded: () {
                            setState(() {});
                          },
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: AppDimensions.paddingMD,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add,
                            color: AppColors.axisRed,
                            size: AppDimensions.iconSM,
                          ),

                          SizedBox(width: AppDimensions.paddingXS / 2),

                          Text(
                            'Add Money',
                            style: TextStyle(
                              color: AppColors.axisRed,
                              fontWeight: FontWeight.w600,
                              fontSize: AppDimensions.fontSM * 1.3,
                            ),
                          ),

                          SizedBox(width: AppDimensions.paddingLG * 3),

                          Container(
                            height: 18,
                            width: 1.2,
                            color: AppColors.black87.withValues(alpha: 0.2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Vertical divider
                Container(width: 1, color: const Color(0xFFEEEEEE)),
                Expanded(
                  child: GestureDetector(
                    onTap: () {},
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: AppDimensions.paddingMD,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.swap_horiz,
                            color: AppColors.axisRed,
                            size: AppDimensions.iconSM,
                          ),
                          SizedBox(width: AppDimensions.paddingXS / 2),
                          Text(
                            'Send Money',
                            style: TextStyle(
                              color: AppColors.axisRed,
                              fontWeight: FontWeight.w600,
                              fontSize: AppDimensions.fontSM * 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Account Details Card ─────────────────────────────────────────────────────
  Widget _buildAccountDetailsCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMD),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header row
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingMD,
              vertical: AppDimensions.paddingMD,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Account Details',
                  style: TextStyle(
                    fontSize: AppDimensions.fontLG,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    color: Colors.black,
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: Colors.black45,
                  size: 22,
                ),
              ],
            ),
          ),

          Container(height: 1, color: const Color(0xFFF5F5F5)),

          // Details rows
          _buildDetailRow(
            'PRIMARY HOLDER',
            'Akshay Kumar Bairwa',
            showCopy: false,
          ),
          _buildDetailRow('ACCOUNT NO.', '9210 1004 8980 279', showCopy: false),
          _buildDetailRow('UPI ID', 'aks8073@axisbank', showCopy: true),

          Container(height: 1, color: const Color(0xFFF5F5F5)),
          SizedBox(height: AppDimensions.paddingXS),
          // Share Info button
          GestureDetector(
            onTap: () {},
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingMD),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'SHARE INFO',
                    style: TextStyle(
                      color: AppColors.axisRed,
                      fontWeight: FontWeight.bold,
                      fontSize: AppDimensions.fontSM * 1.2,
                      letterSpacing: 0.8,
                    ),
                  ),
                  SizedBox(width: AppDimensions.paddingXS),
                  Icon(
                    Icons.share_outlined,
                    color: AppColors.axisRed,
                    size: AppDimensions.iconSM,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {required bool showCopy}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMD,
        vertical: AppDimensions.paddingSM,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: AppDimensions.fontSM,
              color: Colors.black45,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
          ),
          Row(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: AppDimensions.fontSM * 1.3,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (showCopy) ...[
                SizedBox(width: AppDimensions.paddingXS),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: value));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('UPI ID copied!'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: Icon(
                    Icons.copy_outlined,
                    color: Colors.black45,
                    size: AppDimensions.iconSM,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  // ── Safe & Secure Banner ────────────────────────────────────────────────────
  Widget _buildSafeSecureBanner() {
    return Container(
      height: AppDimensions.screenHeight * 0.23,

      decoration: BoxDecoration(
        color: const Color(0xFFF3F0FB),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
      ),

      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingXL),

        child: Row(
          children: [
            // Left Text
            Expanded(
              child: Opacity(
                opacity: 0.22,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text(
                      'Safe',
                      style: TextStyle(
                        fontSize: AppDimensions.fontXXL * 1.3,
                        fontWeight: FontWeight.bold,
                        color: Colors.black45,
                        letterSpacing: 1.6,
                      ),
                    ),

                    Text(
                      '& secure',
                      style: TextStyle(
                        fontSize: AppDimensions.fontXXL * 1.3,
                        fontWeight: FontWeight.bold,
                        color: Colors.black45,
                        letterSpacing: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Right Image
            Transform.translate(
              offset: const Offset(70, 0),

              child: Opacity(
                opacity: 0.50,

                child: Image.asset(
                  'assets/images/secure.png',

                  width: AppDimensions.screenWidth * 0.42,
                  height: AppDimensions.screenWidth * 0.82,

                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Bottom Nav ──────────────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    final tabs = [
      {'icon': Icons.account_balance_outlined, 'label': 'Details'},
      {'icon': Icons.description_outlined, 'label': 'Statement'},
      {'icon': Icons.layers_outlined, 'label': 'Services'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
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
          padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingSM),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(tabs.length, (i) {
              final bool selected = _selectedTab == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedTab = i),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      tabs[i]['icon'] as IconData,
                      size: AppDimensions.iconMD,
                      color: selected ? AppColors.axisRed : Colors.black45,
                    ),
                    SizedBox(height: AppDimensions.paddingXS / 2),
                    Text(
                      tabs[i]['label'] as String,
                      style: TextStyle(
                        fontSize: AppDimensions.fontSM,
                        color: selected ? AppColors.axisRed : Colors.black45,
                        fontWeight: selected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    // SizedBox(height: AppDimensions.paddingXS / 2),
                    // Active indicator underline
                    // Container(
                    //   height: 2,
                    //   width: 40,
                    //   decoration: BoxDecoration(
                    //     color: selected
                    //         ? AppColors.axisRed
                    //         : Colors.transparent,
                    //     borderRadius: BorderRadius.circular(1),
                    //   ),
                    // ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
