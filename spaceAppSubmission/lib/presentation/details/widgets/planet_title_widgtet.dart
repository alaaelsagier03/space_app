import 'package:flutter/material.dart';

import '../../../core/app_assets.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_styles.dart';
class PlanetTitleWidgtet extends StatelessWidget implements PreferredSizeWidget{
   PlanetTitleWidgtet({super.key, required this.name, required this.title});

  String name;
  String title;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(AppAssets().earthTopCorner , width: double.infinity, fit: BoxFit.cover,),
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
                  Stack(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(name,
                            style: AppStyles().Bold24white,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                      Positioned(child:  ElevatedButton(onPressed: (){
                        Navigator.pop(context);},

                        child:Icon(Icons.arrow_back),
                        style: ElevatedButton.styleFrom(
                          shape: CircleBorder(),
                        ),
                      ),)

                    ],
                  )

                  ,Align(
                    alignment: Alignment.centerLeft,
                    child: Text(title,
                      style: AppStyles().Bold24white,

                    ),
                  )
                ],
              ),
            ),
          ),
        )
      ],

    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 144);
}
