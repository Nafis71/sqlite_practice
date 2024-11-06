import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:sqlite_practice/app/initial_binding.dart';
import 'package:sqlite_practice/features/home/views/home.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return  GetMaterialApp(
      initialBinding: InitialBinding(),
      home: const Home(),
    );
  }
}
