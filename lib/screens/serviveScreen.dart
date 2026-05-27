import 'package:axis_bank/responsive/appdimension.dart';
import 'package:axis_bank/theme/apptheme.dart';
import 'package:flutter/material.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppDimensions.init(context);

    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                'assets/images/sevicepage.png',

                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
