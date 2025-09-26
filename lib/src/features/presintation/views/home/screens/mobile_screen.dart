// part of '../home_layout.dart';

import 'package:flutter/material.dart';
import 'package:todofirst/src/features/presintation/views/home/components/body.dart';
// import 'package:todofirst/src/features/presintation/views/home/components/footer.dart';
import 'package:todofirst/src/features/presintation/views/home/components/header.dart';

class MopileScreen extends StatelessWidget {
  const MopileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children: [
          Header(), Body(),
          //  Footer()
        ],
      ),
    );
  }
}
