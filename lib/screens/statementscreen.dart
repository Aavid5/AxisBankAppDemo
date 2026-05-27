import 'package:axis_bank/localdatabase/TransactionModel.dart';
import 'package:axis_bank/localdatabase/dbhelper.dart';
import 'package:axis_bank/responsive/appdimension.dart';
import 'package:axis_bank/screens/requeststatement.dart';
import 'package:axis_bank/screens/viewtransition.dart';
import 'package:axis_bank/theme/apptheme.dart';
import 'package:flutter/material.dart';

class StatementScreen extends StatefulWidget {
  const StatementScreen({super.key});

  @override
  State<StatementScreen> createState() => _StatementScreenState();
}

class _StatementScreenState extends State<StatementScreen> {
  // 0=Details, 1=Statement, 2=Services
  int _selectedFilter = 0; // 0=Transactions, 1=Charges

  List<TransactionModel> _transactions = [];
  final TextEditingController descController = TextEditingController();

  final TextEditingController amountController = TextEditingController();

  bool isCredit = false;

  Future<void> loadTransactions() async {
    final data = await DBHelper.getTransactions();

    setState(() {
      _transactions = data;
    });
  }

  @override
  void initState() {
    super.initState();

    loadTransactions();
  }

  @override
  Widget build(BuildContext context) {
    AppDimensions.init(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // _buildAppBar(context),
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: AppDimensions.paddingXL * 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildMyMoneyBanner(),
                      SizedBox(height: AppDimensions.paddingSM),

                      Container(
                        height: 40,
                        color: const Color.fromARGB(255, 250, 249, 249),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingMD,
                            //vertical: AppDimensions.paddingMD,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'LAST 10 TRANSACTIONS & CHARGES',
                                style: TextStyle(
                                  fontSize: AppDimensions.fontSM * 1.1,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black54,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const Viewtransition(),
                                    ),
                                  );
                                },
                                child: Row(
                                  children: [
                                    Text(
                                      'VIEW ALL',
                                      style: TextStyle(
                                        fontSize: AppDimensions.fontSM * 1.1,
                                        color: AppColors.axisRed,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Icon(
                                      Icons.chevron_right,
                                      color: AppColors.axisRed,
                                      size: AppDimensions.iconSM,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: AppDimensions.paddingMD),
                      _buildTransactionSection(),
                    ],
                  ),
                ),
                // Floating Request Statement button
                Positioned(
                  bottom: AppDimensions.paddingMD,
                  right: AppDimensions.paddingMD,
                  child: _buildRequestStatementBtn(),
                ),
              ],
            ),
          ),
          // _buildBottomNav(),
        ],
      ),
    );
  }

  // ── App Bar ─────────────────────────────────────────────────────────────────

  // ── My Money Banner ─────────────────────────────────────────────────────────
  Widget _buildMyMoneyBanner() {
    return Container(
      margin: EdgeInsets.all(AppDimensions.paddingMD),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLG),

        child: Image.asset(
          'assets/images/statement.png',

          // height: AppDimensions.screenHeight * 0.20,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // ── Transaction Section ─────────────────────────────────────────────────────
  Widget _buildTransactionSection() {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Filter tabs
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMD),
            child: Row(
              children: [
                _buildFilterChip('Transactions', 0),
                SizedBox(width: AppDimensions.paddingSM),
                _buildFilterChip('Charges', 1),
              ],
            ),
          ),

          SizedBox(height: AppDimensions.paddingMD),

          // Month header
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingMD,
              vertical: AppDimensions.paddingXS,
            ),
            child: Text(
              'May 2026',
              style: TextStyle(
                fontSize: AppDimensions.fontMD,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // Transaction list
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _transactions.length,
            separatorBuilder: (_, _) => Container(
              // height: 1,
              color: const Color(0xFFF5F5F5),
              margin: EdgeInsets.only(left: AppDimensions.paddingMD * 3.5),
            ),
            itemBuilder: (context, index) {
              return _buildTxRow(_transactions[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, int index) {
    final bool selected = _selectedFilter == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = index),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMD,
          vertical: AppDimensions.paddingXS / 1.2,
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.axisRed : Colors.transparent,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
          border: Border.all(
            color: selected ? AppColors.axisRed : Colors.black26,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black54,
            fontWeight: FontWeight.w600,
            fontSize: AppDimensions.fontMD,
          ),
        ),
      ),
    );
  }

  Widget _buildTxRow(TransactionModel tx) {
    final bool isCredit = tx.credit;
    return InkWell(
      onLongPress: () async {
        await DBHelper.deleteTransaction(tx.id!);

        loadTransactions();

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("${tx.desc} deleted")));
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMD,
          vertical: AppDimensions.paddingSM,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date column
            Container(
              width: AppDimensions.screenWidth * 0.12,

              //padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingXS),
              decoration: BoxDecoration(
                color: AppColors.white,

                borderRadius: BorderRadius.circular(AppDimensions.radiusSM),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),

                    blurRadius: 6,

                    offset: const Offset(0, 2),
                  ),
                ],
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Text(
                    tx.date,

                    style: TextStyle(
                      fontSize: AppDimensions.fontLG,

                      fontWeight: FontWeight.bold,

                      color: Colors.black87,
                    ),
                  ),

                  Text(
                    tx.month,

                    style: TextStyle(
                      fontSize: AppDimensions.fontXS,

                      color: Colors.black45,

                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: AppDimensions.paddingSM),
            // Description
            Expanded(
              child: Text(
                tx.desc,
                style: TextStyle(
                  fontSize: AppDimensions.fontXS * 1.1,
                  color: Colors.black87,
                  height: 1.4,
                ),
              ),
            ),
            SizedBox(width: AppDimensions.paddingXS),
            // Amount with arrow icon
            Row(
              children: [
                Icon(
                  isCredit ? Icons.south_west : Icons.north_east,
                  color: isCredit ? const Color(0xFF43A047) : AppColors.axisRed,
                  size: AppDimensions.iconSM * 0.85,
                ),
                SizedBox(width: 2),
                Text(
                  tx.amount,
                  style: TextStyle(
                    fontSize: AppDimensions.fontMD,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── Request Statement floating button ───────────────────────────────────────
  Widget _buildRequestStatementBtn() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const RequestStatementScreen()),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingXL,
          vertical: AppDimensions.paddingSM,
        ),
        decoration: BoxDecoration(
          color: AppColors.axisRed,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
          boxShadow: [
            BoxShadow(
              color: AppColors.axisRed.withValues(alpha: 0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          'Request Statement',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: AppDimensions.fontMD,
          ),
        ),
      ),
    );
  }
}
