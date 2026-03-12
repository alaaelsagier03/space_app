import 'package:flutter/material.dart';
import 'package:space_app/core/app_styles.dart';
import 'package:space_app/model/Planet.dart';
import 'package:space_app/presentation/details/widgets/planet_title_widgtet.dart';
class PlanetDetails extends StatelessWidget {
  Planet? planet;
  PlanetDetails({super.key});

  @override
  Widget build(BuildContext context) {
    planet = ModalRoute.of(context)!.settings.arguments as Planet;
    return Scaffold(
      appBar: PlanetTitleWidgtet(name: planet!.name, title: planet!.title,),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Image.asset(planet!.image),
            Text("About", style: AppStyles().Bold24white,),
            SizedBox(height: 8,),
            Text(planet!.about, style: AppStyles().light24white,),
            Text("Distance of sun(km) :${planet!.distanceFromSun }", style: AppStyles().Bold16white,),
            Text("Length of Day (hours): ${planet!.lengthOfDay }", style: AppStyles().Bold16white),
            Text("Orbital Period (Earth years):  ${planet!.orbitalPeriod }", style: AppStyles().Bold16white),
            Text("Radius (km): ${planet!.radius }", style: AppStyles().Bold16white),
            Text("Mass (kg): ${planet!.mass }", style: AppStyles().Bold16white),
            Text("Gravity:  ${planet!.gravity }", style: AppStyles().Bold16white),
            Text("SurfaceArea(km) ${planet!.surfaceArea }", style: AppStyles().Bold16white),

          ],
        ),
      ),
    );
  }
}
