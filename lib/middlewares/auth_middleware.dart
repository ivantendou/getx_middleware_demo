import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_middleware_demo/controllers/auth_controller.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final authC = Get.find<AuthController>();

    if (!authC.isLoggedIn.value) {
      return const RouteSettings(name: '/login');
    }
    return null;
  }
}