import 'package:axis_bank/localdatabase/TransactionModel.dart';
import 'package:axis_bank/localdatabase/dbhelper.dart';
import 'package:axis_bank/responsive/appdimension.dart';
import 'package:axis_bank/screens/accountdetailScreen.dart';
import 'package:axis_bank/screens/drawerscreen.dart';
import 'package:axis_bank/theme/apptheme.dart';
import 'package:axis_bank/theme/textStyle.dart';
import 'package:axis_bank/utill/customIcon.dart';
import 'package:axis_bank/utill/tagicons.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _balanceVisible = true;
  int _selectedTab = 0; // 0=Accounts, 1=Credit Cards, 2=Upcoming
  final PageController _bannerController = PageController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentBanner = 1;
  List<TransactionModel> transactions = [];

  Future<void> loadTransactions() async {
    final data = await DBHelper.getTransactions();

    setState(() {
      transactions = data;
    });
  }

  // @override
  // void initState() {
  //   super.initState();

  //   loadTransactions();
  // }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    loadTransactions();
    AppDimensions.init(context);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 247, 247),
      key: _scaffoldKey, // ← yeh add karo

      drawer: const AppDrawer(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      floatingActionButton: Container(
        height: 68,
        width: 68,

        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 5),
        ),

        child: FloatingActionButton(
          onPressed: () {},

          elevation: 2,
          backgroundColor: Color(0xFFE91E8C),

          shape: const CircleBorder(),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon(Icons.send, color: Colors.white, size: AppDimensions.iconSM),
              SizedBox(height: 2),

              Text(
                'Pay',
                style: AppTextStyles.navLabel.copyWith(
                  color: AppColors.white,
                  fontSize: AppDimensions.fontMD,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _buildBottomNav(),

      body: SafeArea(
        child: Column(
          children: [
            _buildTopBanner(),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildAppBar(),

                    _buildGreeting(),

                    SizedBox(height: AppDimensions.paddingMD),

                    _buildAccountsRow(),

                    SizedBox(height: AppDimensions.paddingMD * 2),

                    _buildJustForYou(),

                    SizedBox(height: AppDimensions.paddingLG * 2),

                    _buildTransactions(),

                    SizedBox(height: AppDimensions.paddingXL * 3),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Top Banner ──────────────────────────────────────────────────────────────
  Widget _buildTopBanner() {
    return SizedBox(
      height: AppDimensions.screenHeight * 0.055,

      // margin: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMD),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radiusSM),

        child: Image.asset(
          'assets/images/checknow.png',

          width: double.infinity,

          fit: BoxFit.contain,
        ),
      ),
    );
  }

  // ── App Bar ─────────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return Container(
      color: AppColors.white,

      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMD,
        vertical: AppDimensions.paddingSM,
      ),
      child: Row(
        children: [
          // Avatar
          GestureDetector(
            onTap: () => _scaffoldKey.currentState?.openDrawer(),

            child: CircleAvatar(
              radius: AppDimensions.iconMD,
              backgroundColor: const Color.fromARGB(255, 229, 244, 247),
              child: Text(
                'AK',
                style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: AppDimensions.fontMD,
                ),
              ),
            ),
          ),
          const Spacer(),
          CustomPaint(
            painter: BellIconPainter(color: AppColors.black87),
            size: Size(AppDimensions.iconMD, AppDimensions.iconMD),
          ),
          SizedBox(width: AppDimensions.paddingSM),
          _buildIconBtn(Icons.search),

          // SizedBox(width: AppDimensions.paddingSM),
          Image.asset(
            'assets/images/chats.png',
            width: AppDimensions.iconLG * 2,
            height: AppDimensions.iconLG * 2,
            fit: BoxFit.contain,
          ),
          // Axis logo icon
          // Container(
          //   padding: EdgeInsets.all(AppDimensions.paddingXS * 0.6),
          //   decoration: BoxDecoration(
          //     border: Border.all(color: AppColors.greyBorder),
          //     borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
          //   ),
          //   child: Text(
          //     'Axis',
          //     style: TextStyle(
          //       color: AppColors.axisRed,
          //       fontSize: AppDimensions.fontXS,
          //       fontWeight: FontWeight.bold,
          //     ),
          //   ),
          // ),
          // SizedBox(width: AppDimensions.paddingSM),
          _buildIconBtn(Icons.power_settings_new),
        ],
      ),
    );
  }

  Widget _buildIconBtn(IconData icon) {
    return GestureDetector(
      onTap: () {},
      child: Icon(icon, color: AppColors.black87, size: AppDimensions.iconMD),
    );
  }

  // ── Greeting ────────────────────────────────────────────────────────────────
  Widget _buildGreeting() {
    return Padding(
      padding: EdgeInsets.only(
        left: AppDimensions.paddingMD,
        top: AppDimensions.paddingMD,
        bottom: AppDimensions.paddingXS,
      ),
      child: Text(
        'Hi, akshay',
        style: AppTextStyles.greeting.copyWith(
          color: AppColors.axisLightRed,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ── Accounts + Deposits Row ─────────────────────────────────────────────────
  Widget _buildAccountsRow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMD),

      child: SizedBox(
        height: AppDimensions.screenHeight * 0.19,

        child: Row(
          children: [
            // ── Accounts Card ───────────────────────────────
            Expanded(
              flex: 55,

              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AccountDetailScreen(),
                    ),
                  );
                },

                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMD),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 6,
                      ),
                    ],
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMD),

                    child: Column(
                      children: [
                        // TOP
                        Expanded(
                          child: Container(
                            width: double.infinity,

                            padding: EdgeInsets.all(AppDimensions.paddingMD),

                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 243, 240, 242),

                              border: Border(
                                left: BorderSide(
                                  color: AppColors.greyBorder,
                                  width: 0.5,
                                ),

                                right: BorderSide(
                                  color: AppColors.greyBorder,
                                  width: 0.5,
                                ),

                                top: BorderSide(
                                  color: AppColors.greyBorder,
                                  width: 0.5,
                                ),
                              ),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.account_balance_outlined,
                                      color: AppColors.black87,
                                      size: AppDimensions.iconSM,
                                    ),

                                    SizedBox(width: AppDimensions.paddingXS),

                                    Text(
                                      'ACCOUNTS',

                                      style: AppTextStyles.sectionTitle
                                          .copyWith(
                                            color: AppColors.axisRed,
                                            fontSize:
                                                AppDimensions.fontSM * 1.2,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: AppDimensions.paddingMD),

                                Row(
                                  children: [
                                    Text(
                                      'Axis Account Balance',

                                      style: TextStyle(
                                        fontSize: AppDimensions.fontSM * 1.2,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),

                                    SizedBox(width: AppDimensions.paddingSM),

                                    GestureDetector(
                                      onTap: () => setState(
                                        () =>
                                            _balanceVisible = !_balanceVisible,
                                      ),

                                      child: Icon(
                                        _balanceVisible
                                            ? Icons.remove_red_eye
                                            : Icons.visibility_off,

                                        color: AppColors.axisRed,

                                        size: AppDimensions.iconSM * 1.2,
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: AppDimensions.paddingXS / 2),

                                Text(
                                  _balanceVisible ? '₹ 63,753.72' : '₹ ••••••',

                                  style: AppTextStyles.greeting.copyWith(
                                    fontSize: AppDimensions.fontSM * 1.5,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // BOTTOM
                        Container(
                          width: double.infinity,

                          padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingMD,
                            vertical: AppDimensions.paddingSM,
                          ),

                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 245, 245, 245),

                            border: Border(
                              left: BorderSide(
                                color: AppColors.greyBorder,
                                width: 0.5,
                              ),

                              right: BorderSide(
                                color: AppColors.greyBorder,
                                width: 0.5,
                              ),

                              bottom: BorderSide(
                                color: AppColors.greyBorder,
                                width: 0.5,
                              ),
                            ),
                          ),

                          child: Row(
                            children: [
                              CustomPaint(
                                painter: BagIconPainter(
                                  color: AppColors.axisRed,
                                ),

                                size: Size(
                                  AppDimensions.iconSM,
                                  AppDimensions.iconSM,
                                ),
                              ),

                              SizedBox(width: AppDimensions.paddingXS / 1.3),

                              Text(
                                'Add Money',

                                style: AppTextStyles.sectionTitle.copyWith(
                                  color: AppColors.axisRed,
                                  fontWeight: FontWeight.w600,
                                  fontSize: AppDimensions.fontSM * 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(width: AppDimensions.paddingSM),

            // ── Deposits Card ───────────────────────────────
            Expanded(
              flex: 45,

              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMD),

                  border: Border.all(color: AppColors.greyBorder, width: 0.5),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 6,
                    ),
                  ],
                ),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMD),

                  child: Column(
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,

                          color: const Color.fromARGB(255, 245, 245, 245),

                          padding: EdgeInsets.all(AppDimensions.paddingMD),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                children: [
                                  CustomPaint(
                                    painter: DepositIconPainter(
                                      color: AppColors.black87,
                                    ),

                                    size: Size(
                                      AppDimensions.iconSM,
                                      AppDimensions.iconSM,
                                    ),
                                  ),

                                  SizedBox(width: AppDimensions.paddingXS),

                                  Text(
                                    'DEPOSITS',

                                    style: TextStyle(
                                      color: AppColors.axisRed,
                                      fontSize: AppDimensions.fontSM * 1.2,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: AppDimensions.paddingLG),

                              Text(
                                'Grow your savings at attractive interest rates',

                                style: TextStyle(
                                  fontSize: AppDimensions.fontSM * 1.2,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Container(
                        width: double.infinity,

                        color: const Color.fromARGB(255, 245, 245, 245),

                        padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingMD,
                          vertical: AppDimensions.paddingSM,
                        ),

                        child: Text(
                          'BOOK FD',

                          style: TextStyle(
                            color: AppColors.axisRed,
                            fontWeight: FontWeight.w600,
                            fontSize: AppDimensions.fontSM * 1.3,
                          ),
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
    );
  }

  // ── Just For You ────────────────────────────────────────────────────────────
  Widget _buildJustForYou() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLG),
          child: Text(
            'JUST FOR YOU',
            style: TextStyle(
              fontSize: AppDimensions.fontMD,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              letterSpacing: 0.5,
            ),
          ),
        ),
        SizedBox(height: AppDimensions.paddingSM),
        SizedBox(
          height: AppDimensions.screenHeight * 0.22,
          child: PageView(
            controller: _bannerController,
            onPageChanged: (i) => setState(() => _currentBanner = i),
            children: [
              _buildBannerCard(image: 'assets/images/hbg.png'),

              _buildBannerCard(image: 'assets/images/hbg.png'),

              _buildBannerCard(image: 'assets/images/hbg.png'),
            ],
          ),
        ),
        SizedBox(height: AppDimensions.paddingXS),
        // Page indicator dots
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (i) {
            return Container(
              margin: EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingXS / 2,
              ),
              width: _currentBanner == i ? 16 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _currentBanner == i
                    ? AppColors.axisRed
                    : Colors.grey[300],
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildBannerCard({required String image}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMD),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMD),

        child: Image.asset(
          image,
          width: double.infinity,
          height: AppDimensions.screenHeight * 0.22,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // ── Transactions ────────────────────────────────────────────────────────────
  Widget _buildTransactions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingLG * 2,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TRANSACTIONS',
                style: TextStyle(
                  fontSize: AppDimensions.fontSM * 1.2,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  letterSpacing: 0.5,
                ),
              ),
              Row(
                children: [
                  Icon(
                    Icons.visibility_off_outlined,
                    color: AppColors.axisLightRed,
                    size: AppDimensions.iconSM,
                  ),
                  SizedBox(width: AppDimensions.paddingXS / 2),
                  Text(
                    'HIDE',
                    style: TextStyle(
                      color: AppColors.axisLightRed,
                      fontSize: AppDimensions.fontSM,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: AppDimensions.paddingXS * 1.5),
        // Tabs
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingLG * 1.5,
          ),
          child: Row(
            children: [
              _buildTxTab('ACCOUNTS', 0),
              SizedBox(width: AppDimensions.paddingSM),
              _buildTxTab('CREDIT CARDS', 1),
              SizedBox(width: AppDimensions.paddingSM),
              _buildTxTab('UPCOMING', 2),
            ],
          ),
        ),
        SizedBox(height: AppDimensions.paddingMD),
        // Transaction list
        _buildTxList(),
      ],
    );
  }

  Widget _buildTxTab(String label, int index) {
    final bool selected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingLG * 1,
          vertical: AppDimensions.paddingSM,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color.fromARGB(255, 229, 244, 247)
              : Colors.white,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
          // border: Border.all(
          //   color: selected ? const Color(0xFF00BCD4) : Colors.white,
          // ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? const Color(0xFF5C8484) : Colors.black,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            fontSize: AppDimensions.fontXS,
          ),
        ),
      ),
    );
  }

  Widget _buildTxList() {
    return Column(
      children: transactions.map((tx) {
        final bool isCredit = tx.credit;
        return Container(
          margin: EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMD,
            vertical: AppDimensions.paddingXS / 2,
          ),
          padding: EdgeInsets.all(AppDimensions.paddingMD),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: AppDimensions.iconMD,
                backgroundColor: isCredit
                    ? const Color(0xFFE8F5E9)
                    : const Color(0xFFFFEBEE),
                child: Icon(
                  isCredit ? Icons.arrow_downward : Icons.arrow_upward,
                  color: isCredit ? Colors.green : AppColors.axisRed,
                  size: AppDimensions.iconSM,
                ),
              ),
              SizedBox(width: AppDimensions.paddingMD),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tx.desc,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: AppDimensions.fontMD,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: AppDimensions.paddingXS / 2),
                    Text(
                      "${tx.date} ${tx.month}",
                      style: TextStyle(
                        fontSize: AppDimensions.fontXS,
                        color: Colors.black45,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                tx.amount,

                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: AppDimensions.fontMD,
                  color: isCredit ? Colors.green : Colors.black87,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ── Bottom Nav ──────────────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),

      notchMargin: 8,

      elevation: 20,

      color: Colors.white,

      child: SizedBox(
        height: 72,

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,

          children: [
            _buildBottomItem(
              icon: Icons.account_balance_outlined,
              label: 'Accounts',
              // index: 0,
            ),

            _buildBottomItem(
              icon: Icons.touch_app_outlined,
              label: 'Apply now',
              // index: 1,
            ),

            const SizedBox(width: 45),

            _buildBottomItem(
              customIcon: CustomPaint(
                painter: TagIconPainter(color: AppColors.black54),
                size: Size(AppDimensions.iconMD, AppDimensions.iconMD),
              ),
              label: 'Grab deals',
              // index: 3,
            ),

            _buildBottomItem(
              icon: Icons.more_horiz,
              label: 'More',
              // index: 4
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomItem({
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
