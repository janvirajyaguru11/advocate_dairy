import 'package:advocate_dairy/src/view/splash/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:sizer/sizer.dart';

import 'src/routes/app_pages.dart';
import 'global/constants/resource/resources.dart';

class AppModule extends StatelessWidget {
  const AppModule({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (buildContext, orientation, screenType) {
      return GetMaterialApp(
          title: R.strings.appName,
          debugShowCheckedModeBanner: false,
          initialRoute: Routes.splashView,
          home: Scaffold(body: SplashView()),
          theme: ThemeData(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              useMaterial3: false),
          getPages: AppPages.routes);
    });
  }
}

/*
class AppModule extends StatelessWidget {
  const AppModule({super.key,required this.initialRoute});
  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (BuildContext, Orientation, ScreenType) {
      return GetMaterialApp(
          title: R.strings.appName,
          debugShowCheckedModeBanner: false,
          initialRoute: initialRoute,
          // initialRoute: Routes.splashView,
          home: Scaffold(body: SplashView()),
          theme: ThemeData(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              useMaterial3: false),
          getPages: AppPages.routes);
    });
  }
}
*/
