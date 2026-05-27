import 'dart:io';

import 'package:axis_bank/localdatabase/TransactionModel.dart';
import 'package:axis_bank/localdatabase/dbhelper.dart';
import 'package:axis_bank/responsive/appdimension.dart';
import 'package:axis_bank/theme/apptheme.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class RequestStatementScreen extends StatefulWidget {
  const RequestStatementScreen({super.key});

  @override
  State<RequestStatementScreen> createState() => _RequestStatementScreenState();
}

class _RequestStatementScreenState extends State<RequestStatementScreen> {
  String selectedMethod = '';
  String? selectedDuration;
  List<TransactionModel> transactions = [];

  final List<String> durations = [
    'Last 7 Days',
    'Last 15 Days',
    'Last 30 Days',
    'Last 90 Days',
    'Custom Range',
  ];

  Future<void> loadTransactions() async {
    final data = await DBHelper.getTransactions();

    transactions = data;
  }

  Future<void> generatePdf() async {
    await loadTransactions();

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,

            children: [
              pw.Text(
                "Transaction Statement",

                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 20),

              ...transactions.map(
                (tx) => pw.Container(
                  margin: const pw.EdgeInsets.only(bottom: 10),

                  padding: const pw.EdgeInsets.all(10),

                  decoration: pw.BoxDecoration(border: pw.Border.all()),

                  child: pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,

                    children: [
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Text("${tx.date} ${tx.month}"),

                          pw.Text(tx.desc),
                        ],
                      ),

                      pw.Text(tx.amount.replaceAll('₹', 'Rs.')),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    final dir = await getApplicationDocumentsDirectory();

    final file = File("${dir.path}/statement.pdf");

    await file.writeAsBytes(await pdf.save());

    await Printing.sharePdf(
      bytes: await file.readAsBytes(),

      filename: 'statement.pdf',
    );
  }

  @override
  Widget build(BuildContext context) {
    AppDimensions.init(context);

    final bool isButtonEnabled =
        selectedMethod.isNotEmpty && selectedDuration != null;

    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.paddingMD),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // TOP BAR
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    icon: Icon(
                      Icons.arrow_back,

                      color: Colors.black87,

                      size: AppDimensions.iconMD,
                    ),
                  ),

                  SizedBox(width: AppDimensions.paddingSM),

                  Text(
                    'Request Statement',

                    style: TextStyle(
                      fontSize: AppDimensions.fontXL,

                      fontWeight: FontWeight.bold,

                      color: Colors.black87,
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppDimensions.paddingXL),

              // METHOD TITLE
              Text(
                'Select your preferred method',

                style: TextStyle(
                  fontSize: AppDimensions.fontMD,

                  fontWeight: FontWeight.w600,

                  color: Colors.black87,
                ),
              ),

              SizedBox(height: AppDimensions.paddingMD),

              // RADIO BUTTONS
              Row(
                children: [
                  _buildRadioOption(title: 'Email', value: 'Email'),

                  SizedBox(width: AppDimensions.paddingXL),

                  _buildRadioOption(title: 'Download', value: 'Download'),
                ],
              ),

              SizedBox(height: AppDimensions.paddingXL),

              // DURATION TITLE
              Text(
                'Select duration',

                style: TextStyle(
                  fontSize: AppDimensions.fontSM,

                  fontWeight: FontWeight.w600,

                  color: Colors.black87,
                ),
              ),

              SizedBox(height: AppDimensions.paddingSM),

              // DROPDOWN
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMD,
                ),

                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: Colors.grey.shade300),

                  borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
                ),

                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedDuration,

                    hint: Text(
                      'Select duration',

                      style: TextStyle(color: Colors.black45),
                    ),

                    isExpanded: true,

                    icon: const Icon(Icons.keyboard_arrow_down),

                    items: durations.map((item) {
                      return DropdownMenuItem<String>(
                        value: item,

                        child: Text(item),
                      );
                    }).toList(),

                    onChanged: (value) {
                      setState(() {
                        selectedDuration = value;
                      });
                    },
                  ),
                ),
              ),

              const Spacer(),

              // BUTTON
              SizedBox(
                width: double.infinity,

                height: 52,

                child: ElevatedButton(
                  onPressed: isButtonEnabled
                      ? () async {
                          if (selectedMethod == 'Download') {
                            await generatePdf();
                          }
                        }
                      : null,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.axisRed,

                    disabledBackgroundColor: Colors.grey,

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusSM,
                      ),
                    ),
                  ),

                  child: Text(
                    'Get Statement',

                    style: TextStyle(
                      color: AppColors.white,

                      fontSize: AppDimensions.fontMD,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRadioOption({required String title, required String value}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMethod = value;
        });
      },

      child: Row(
        children: [
          Container(
            height: 20,
            width: 20,

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              border: Border.all(
                color: selectedMethod == value
                    ? AppColors.axisRed
                    : Colors.black54,

                width: 1.8,
              ),
            ),

            child: selectedMethod == value
                ? Center(
                    child: Container(
                      height: 10,
                      width: 10,

                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,

                        color: AppColors.axisRed,
                      ),
                    ),
                  )
                : null,
          ),

          SizedBox(width: AppDimensions.paddingSM),

          Text(
            title,

            style: TextStyle(
              fontSize: AppDimensions.fontMD,

              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
