import 'package:flutter/material.dart';
import 'package:space_app/core/app_routes.dart';
import 'package:space_app/core/app_strings.dart';
import 'package:space_app/core/app_styles.dart';
import '../../core/app_assets.dart';
import '../../core/app_colors.dart';

class loginScreen extends StatelessWidget {
  const loginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child:
          Image.asset(
              AppAssets().main,
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppStrings.explore,
                style: AppStyles().bold48white,
              ),
            ),
          ),

          /// Bottom Button
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, AppRoutes.homeRoute);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.red,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 20,
                ),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              child: Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Explore", style: AppStyles().semiBold20white,
                  ),
                  Icon(
                    Icons.arrow_forward,
                    size: 22,
                    color: AppColors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
