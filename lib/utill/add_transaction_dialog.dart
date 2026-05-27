import 'package:flutter/material.dart';

import '../localdatabase/TransactionModel.dart';
import '../localdatabase/dbhelper.dart';
import '../responsive/appdimension.dart';
import '../theme/apptheme.dart';
import 'package:intl/intl.dart';

class AddTransactionDialog extends StatefulWidget {
  final VoidCallback onTransactionAdded;

  const AddTransactionDialog({super.key, required this.onTransactionAdded});

  @override
  State<AddTransactionDialog> createState() => _AddTransactionDialogState();
}

class _AddTransactionDialogState extends State<AddTransactionDialog> {
  final TextEditingController descController = TextEditingController();

  final TextEditingController amountController = TextEditingController();

  bool isCredit = false;
  DateTime selectedDate = DateTime.now();

  Future<void> pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,

      initialDate: selectedDate,

      firstDate: DateTime(2020),

      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    AppDimensions.init(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLG),

      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(AppDimensions.paddingLG),

          decoration: BoxDecoration(
            color: AppColors.white,

            borderRadius: BorderRadius.circular(AppDimensions.radiusLG),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              // ─── Top Icon ─────────────────────
              Container(
                height: 65,
                width: 65,

                decoration: BoxDecoration(
                  color: AppColors.axisRed.withValues(alpha: 0.08),

                  shape: BoxShape.circle,
                ),

                child: Icon(
                  Icons.account_balance_wallet_rounded,

                  color: AppColors.axisRed,
                  size: 32,
                ),
              ),

              SizedBox(height: AppDimensions.paddingMD),

              // ─── Title ───────────────────────
              Text(
                "Add Transaction",

                style: TextStyle(
                  fontSize: AppDimensions.fontXL,

                  fontWeight: FontWeight.bold,
                  color: AppColors.black87,
                ),
              ),

              SizedBox(height: AppDimensions.paddingXS),

              Text(
                "Add your income or expense",

                style: TextStyle(
                  fontSize: AppDimensions.fontSM * 1.1,

                  color: AppColors.black54,
                ),
              ),

              SizedBox(height: AppDimensions.paddingLG),

              // ─── Description Field ───────────
              TextField(
                controller: descController,

                decoration: InputDecoration(
                  hintText: "Transaction Description",

                  hintStyle: TextStyle(color: AppColors.black45),

                  prefixIcon: Icon(
                    Icons.description_outlined,
                    color: AppColors.axisRed,
                  ),

                  filled: true,
                  fillColor: const Color(0xFFF7F7F7),

                  contentPadding: EdgeInsets.symmetric(
                    vertical: AppDimensions.paddingMD,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMD),

                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              SizedBox(height: AppDimensions.paddingMD),

              // ─── Amount Field ─────────────────
              TextField(
                controller: amountController,

                keyboardType: TextInputType.number,

                decoration: InputDecoration(
                  hintText: "Enter Amount",

                  hintStyle: TextStyle(color: AppColors.black45),

                  prefixIcon: Icon(
                    Icons.currency_rupee,
                    color: AppColors.axisRed,
                  ),

                  filled: true,
                  fillColor: const Color(0xFFF7F7F7),

                  contentPadding: EdgeInsets.symmetric(
                    vertical: AppDimensions.paddingMD,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMD),

                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              SizedBox(height: AppDimensions.paddingMD),

              GestureDetector(
                onTap: pickDate,

                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingMD,
                    vertical: AppDimensions.paddingMD,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F7F7),

                    borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
                  ),

                  child: Row(
                    children: [
                      Icon(Icons.calendar_month, color: AppColors.axisRed),

                      SizedBox(width: AppDimensions.paddingSM),

                      Text(
                        DateFormat('dd MMM yyyy').format(selectedDate),

                        style: TextStyle(
                          fontSize: AppDimensions.fontMD,

                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: AppDimensions.paddingMD),

              // ─── Credit Switch ────────────────
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMD,
                  vertical: AppDimensions.paddingSM,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),

                  borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
                ),

                child: Row(
                  children: [
                    Icon(
                      isCredit
                          ? Icons.arrow_downward_rounded
                          : Icons.arrow_upward_rounded,

                      color: isCredit ? Colors.green : AppColors.axisRed,
                    ),

                    SizedBox(width: AppDimensions.paddingSM),

                    Expanded(
                      child: Text(
                        isCredit ? "Credit Transaction" : "Debit Transaction",

                        style: TextStyle(
                          fontSize: AppDimensions.fontMD,

                          fontWeight: FontWeight.w600,
                          color: AppColors.black87,
                        ),
                      ),
                    ),

                    Switch(
                      value: isCredit,

                      activeThumbColor: Colors.green,

                      onChanged: (value) {
                        setState(() {
                          isCredit = value;
                        });
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: AppDimensions.paddingLG),

              // ─── Buttons ─────────────────────
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: AppDimensions.paddingMD,
                        ),

                        side: BorderSide(color: AppColors.axisRed),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusMD,
                          ),
                        ),
                      ),

                      child: Text(
                        "Cancel",

                        style: TextStyle(
                          color: AppColors.axisRed,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: AppDimensions.paddingMD),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        if (descController.text.isEmpty ||
                            amountController.text.isEmpty) {
                          return;
                        }

                        await DBHelper.insertTransaction(
                          TransactionModel(
                            date: DateFormat('dd').format(selectedDate),

                            month: DateFormat(
                              'MMM',
                            ).format(selectedDate).toUpperCase(),

                            desc: descController.text,

                            amount: '₹${amountController.text}',

                            credit: isCredit,
                          ),
                        );

                        widget.onTransactionAdded();

                        Navigator.pop(context);
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.axisRed,

                        elevation: 0,

                        padding: EdgeInsets.symmetric(
                          vertical: AppDimensions.paddingMD,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusMD,
                          ),
                        ),
                      ),

                      child: Text(
                        "Save",

                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: AppDimensions.fontMD,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
