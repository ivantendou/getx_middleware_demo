import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_middleware_demo/controllers/auth_controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authC = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            authC.login();
            Get.offAllNamed('/');
          },
          child: const Text('Login Now'),
        ),
      ),
    );
  }
}
