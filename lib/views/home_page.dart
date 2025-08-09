import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_middleware_demo/controllers/auth_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authC = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text(
                  authC.isLoggedIn.value
                      ? "Status: Logged In"
                      : "Status: Logged Out",
                  style: const TextStyle(fontSize: 20),
                )),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed('/secret'),
              child: const Text('Go to Secret Page'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => authC.login(),
              child: const Text('Login'),
            ),
            ElevatedButton(
              onPressed: () => authC.logout(),
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
