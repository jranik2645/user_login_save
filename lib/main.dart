import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import 'package:system/dashboard_page.dart';
import 'package:system/home_page.dart';
import 'package:system/login_screen.dart';
import 'package:system/storage_utils.dart';

void main() async {
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home:StorageUtils.isFirstTimeLogin()? LoginScreen() :HomePage(),
    );
  }
}
