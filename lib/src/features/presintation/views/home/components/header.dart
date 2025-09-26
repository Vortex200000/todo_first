import 'package:flutter/material.dart';
import 'package:todofirst/src/core/const/colors.dart';
import 'package:todofirst/src/core/const/size_config.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.start, children: [
      Text(
        'Your To Do',
        style: TextStyle(
            color: MyColors.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 32.rF),
      ),
    ]);
  }
}
