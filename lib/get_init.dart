import 'package:flutter/material.dart';
import 'package:todofirst/src/core/locator/locator.dart';
import 'package:todofirst/src/features/data/data_source/localdb/tasks_local_db.dart';

Future<void> initMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setUp();

  await locator<CachLocalDb>().init();
}
