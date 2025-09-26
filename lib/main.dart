import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todofirst/get_init.dart';
import 'package:todofirst/src/core/const/size_config.dart';
import 'package:todofirst/src/core/routing/app_router.dart';
import 'package:todofirst/src/core/routing/routes.dart';

void main() async{
  await initMain();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return GetMaterialApp(
      getPages: AppRouter.getPages,
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.homeRoute,
    );
  }
}
