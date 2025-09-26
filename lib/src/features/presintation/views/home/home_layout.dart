import 'package:flutter/material.dart';
import 'package:todofirst/src/core/adabtive/layout_builder.dart';
import 'package:todofirst/src/features/presintation/views/home/screens/mobile_screen.dart';

class HomeLayout extends StatelessWidget {
  const HomeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      body: AdaptivLayoutWidget(
          mobileScreem: MopileScreen(),
          tabletScreen: MopileScreen(),
          desktopScreen: MopileScreen()),
    ));
  }
}
