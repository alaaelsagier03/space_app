import 'package:flutter/material.dart';

import '../../../core/app_assets.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_styles.dart';
class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(AppAssets().earthTopCorner , ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors:
                  [
                    AppColors.black,
                    Colors.transparent,
                    AppColors.black.withValues(alpha:0.6 ),
                  ]
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Explore",
                    style: AppStyles().Bold24white,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Which planet \n you want to explore?",
                      style: AppStyles().Bold24white,

                    ),
                  )
                ],
              ),
            ),
          ),
        )
      ],

    )
    ;
  }
}
