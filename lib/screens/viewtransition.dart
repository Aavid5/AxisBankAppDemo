import 'package:axis_bank/localdatabase/TransactionModel.dart';
import 'package:axis_bank/localdatabase/dbhelper.dart';
import 'package:axis_bank/responsive/appdimension.dart';
import 'package:axis_bank/screens/requeststatement.dart';
import 'package:axis_bank/theme/apptheme.dart';
import 'package:flutter/material.dart';

class Viewtransition extends StatefulWidget {
  const Viewtransition({super.key});

  @override
  State<Viewtransition> createState() => _ViewtransitionState();
}

class _ViewtransitionState extends State<Viewtransition> {
  int selectedTopTab = 0;
  final TextEditingController searchController = TextEditingController();
  List<TransactionModel> transactions = [];

  String searchQuery = '';

  Future<void> loadTransactions() async {
    final data = await DBHelper.getTransactions();

    setState(() {
      transactions = data;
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

    final allTransactions = transactions;

    final filteredTransactions = allTransactions.where((tx) {
      final title = tx.desc;

      return title.contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.white,

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.axisRed,

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RequestStatementScreen()),
          );
        },

        label: Text(
          'Request Statement',

          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.paddingMD),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // APPBAR
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    icon: Icon(
                      Icons.arrow_back,

                      size: AppDimensions.iconMD,

                      color: Colors.black87,
                    ),
                  ),

                  SizedBox(width: AppDimensions.paddingMD),

                  Text(
                    'All Transactions',

                    style: TextStyle(
                      fontSize: AppDimensions.fontXL,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Spacer(),

                  Icon(Icons.more_vert),
                ],
              ),

              SizedBox(height: AppDimensions.paddingLG),

              // TABS
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTopTab = 0;
                      });
                    },

                    child: _buildTopTab('Transactions', selectedTopTab == 0),
                  ),

                  SizedBox(width: 12),

                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTopTab = 1;
                      });
                    },

                    child: _buildTopTab('Charges', selectedTopTab == 1),
                  ),

                  Spacer(),

                  CircleAvatar(
                    radius: 18,

                    backgroundColor: Colors.grey.shade100,

                    child: Icon(Icons.tune, color: Colors.black54),
                  ),
                ],
              ),

              SizedBox(height: AppDimensions.paddingLG),

              // SEARCH
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMD,
                ),

                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),

                  borderRadius: BorderRadius.circular(30),
                ),

                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.black45),

                    SizedBox(width: 10),

                    Expanded(
                      child: TextField(
                        controller: searchController,

                        onChanged: (value) {
                          setState(() {
                            searchQuery = value;
                          });
                        },

                        decoration: InputDecoration(
                          border: InputBorder.none,

                          hintText: 'Search here',

                          hintStyle: TextStyle(color: Colors.black45),
                        ),
                      ),
                    ),

                    Icon(Icons.mic_none),
                  ],
                ),
              ),

              SizedBox(height: AppDimensions.paddingLG),

              Container(
                height: 40,
                width: double.infinity,

                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMD,
                ),

                alignment: Alignment.centerLeft,

                color: const Color.fromARGB(255, 250, 249, 249),

                child: Text(
                  'Showing transactions for last 90 days',

                  style: TextStyle(
                    color: Colors.black54,

                    fontSize: AppDimensions.fontSM,
                  ),
                ),
              ),

              SizedBox(height: 20),

              Text(
                transactions.isNotEmpty
                    ? "${transactions.first.month} 2026"
                    : "No Transactions",

                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: AppDimensions.fontMD,
                ),
              ),

              SizedBox(height: 20),

              // LIST
              Expanded(
                child: ListView.builder(
                  itemCount: filteredTransactions.length,

                  itemBuilder: (context, index) {
                    final tx = filteredTransactions[index];

                    return Padding(
                      padding: EdgeInsets.only(bottom: AppDimensions.paddingLG),

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          // DATE BOX
                          Container(
                            width: AppDimensions.screenWidth * 0.12,

                            padding: EdgeInsets.symmetric(
                              vertical: AppDimensions.paddingXS,
                            ),

                            decoration: BoxDecoration(
                              color: AppColors.white,

                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusSM,
                              ),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05),

                                  blurRadius: 6,
                                ),
                              ],
                            ),

                            child: Column(
                              children: [
                                Text(
                                  tx.date,

                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),

                                Text(
                                  tx.month,

                                  style: TextStyle(
                                    fontSize: AppDimensions.fontXS,

                                    color: Colors.black45,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(width: 14),

                          // TITLE
                          Expanded(
                            child: Text(tx.desc, style: TextStyle(height: 1.4)),
                          ),

                          SizedBox(width: 10),

                          // AMOUNT
                          Row(
                            children: [
                              Icon(
                                (tx.credit)
                                    ? Icons.arrow_upward
                                    : Icons.arrow_downward,

                                color: (tx.credit) ? Colors.red : Colors.green,

                                size: 16,
                              ),

                              Text(
                                tx.amount,

                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopTab(String text, bool active) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMD,
        vertical: AppDimensions.paddingXS / 1.2,
      ),

      decoration: BoxDecoration(
        color: active ? AppColors.axisRed : Colors.white,

        borderRadius: BorderRadius.circular(30),

        border: Border.all(
          color: active ? AppColors.axisRed : Colors.grey.shade300,
        ),
      ),

      child: Text(
        text,

        style: TextStyle(
          color: active ? Colors.white : Colors.black54,

          fontWeight: FontWeight.w600,
          fontSize: AppDimensions.fontMD,
        ),
      ),
    );
  }
}
