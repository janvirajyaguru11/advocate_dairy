import 'package:advocate_dairy/app_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';

import 'global/networking/repository.dart';
import 'global/preference/user_preference.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark),
  );

  await GetStorage.init();
  AppSession.init();
  AppRepository.init();

  runApp(const AppModule());
}

/*
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark),
  );

  String initialRoute = AppSession.getLastRoutes();

  await GetStorage.init();
  AppSession.init();
  runApp(AppModule(initialRoute: initialRoute,));
}
*/

/*
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark),
  );

  // Initialize GetStorage first
  await GetStorage.init();
  AppSession.init();

  // Now get the initial route from storage
  String initialRoute = AppSession.getLastRoutes();

  runApp(AppModule(initialRoute: initialRoute));
}
*/
