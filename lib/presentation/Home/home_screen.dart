
import 'package:flutter/material.dart';
import 'package:space_app/core/app_assets.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_routes.dart';
import 'package:space_app/core/app_styles.dart';
import 'package:space_app/model/Planet.dart';
import 'package:space_app/presentation/Home/widgets/title_widget.dart';
class HomeScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {

  PageController pageController = PageController(initialPage: 0);
  int index = 0;

  @override
  void initState() {
    super.initState();
    pageController.addListener(_listenOnPageChange);
  }

void  _listenOnPageChange(){
    if(pageController.page! % 1 ==0){
      index = pageController.page!.toInt() %9;
      setState((){});

    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TitleWidget(),
          Expanded(
            child: PageView.builder(
              controller: pageController,
                itemBuilder: (context,index) =>
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Image.asset(PlanetData.planets[index%9].image),
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(onPressed: (){
                  if(pageController.page!.toInt() == 0){return;}
                  pageController.animateToPage(pageController.page!.toInt() - 1, duration: Duration(microseconds: 3000), curve: Curves.easeIn);
                },
                    child:Icon(Icons.arrow_back),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder()
                  ),

                ),
                Text(PlanetData.planets[index].name, style: AppStyles().Bold24white,),
                ElevatedButton(onPressed: (){
                  pageController.animateToPage(pageController.page!.toInt() + 1, duration: Duration(microseconds: 3000), curve: Curves.easeIn);
                },
                  child:Icon(Icons.arrow_forward),
                  style: ElevatedButton.styleFrom(
                      shape: CircleBorder()
                  ),

                ),
                

              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, AppRoutes.planetDetials, arguments: PlanetData.planets[index]);
            },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Explore ${PlanetData.planets[index].name}", style: AppStyles().Bold24white,),
                    Icon(Icons.arrow_forward)
                  ],
                )),
          )

        ],
      ),
    );
  }
}
