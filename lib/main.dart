import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_middleware_demo/controllers/auth_controller.dart';
import 'package:getx_middleware_demo/routes.dart';

void main() {
  // inject AuthController
  Get.put(AuthController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GetX Middleware Demo',
      initialRoute: '/',
      getPages: appRoutes,
    );
  }

}
