import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todofirst/src/core/routing/routes.dart';
import 'package:todofirst/src/features/presintation/views/home/home_layout.dart';

class AppRouter {
  static List<GetPage<dynamic>>? getPages = [
    getPage(Routes.homeRoute, page: () => const HomeLayout()),

    // getPage(Routes.signUpRoute, page: () => const SignUpLayout()),
    // getPage(Routes.homeRoute, page: () {
    //   HomeLayout arg = Get.arguments;
    //   return HomeLayout(
    //     user: arg.user,
    //   );
    // }),
    // //CallScreenVideoLayout
    // getPage(Routes.callScrenn, page: () {
    //   CallScreenVideoLayout arg = Get.arguments;
    //   return CallScreenVideoLayout(
    //     args: arg.args,
    //   );
    // }),

    // getPage(Routes.forgotPassword, page: () => const ResetePasswordLayout()),
    // getPage(Routes.customLoadin, page: () => const CustomLoading()),
    // getPage(Routes.completeProfile, page: () {
    //   CompleteProfileLayout arg = Get.arguments;
    //   return CompleteProfileLayout(isLoading: arg.isLoading);
    // }),
    // getPage(Routes.account, page: () => const AccountLayout()),
    // getPage(Routes.notifications, page: () => const NotificationsLayout()),
    // getPage(
    //   Routes.settingsPage,
    //   page: () => const SettingsLayout(),
    // ),
    // getPage(
    //   Routes.splashScreen,
    //   page: () => const SplashScreen(),
    // )
  ];
}

GetPage<dynamic> getPage(
  String name, {
  required Widget Function() page,
  Transition transition = Transition.cupertino,
  Curve curve = Curves.easeInOut,
  double delayed = .5,
}) {
  return GetPage(
    name: name,
    page: page,
    curve: curve,
    transition: transition,
    participatesInRootNavigator: false,
    fullscreenDialog: true,
    transitionDuration: Duration(milliseconds: (delayed * 1000).toInt()),
  );
}

GetPage<dynamic> trantion(
  String name, {
  required Widget Function() page,
  Transition transition = Transition.circularReveal,
  Curve curve = Curves.slowMiddle,
  double delayed = .7,
}) {
  return GetPage(
    name: name,
    page: page,
    curve: curve,
    transition: transition,
    participatesInRootNavigator: false,
    fullscreenDialog: true,
    transitionDuration: Duration(milliseconds: (delayed * 1000).toInt()),
  );
}
