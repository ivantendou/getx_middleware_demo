import 'package:get/get.dart';

import 'middlewares/auth_middleware.dart';
import 'views/home_page.dart';
import 'views/login_page.dart';
import 'views/secret_page.dart';

final appRoutes = [
  GetPage(name: '/', page: () => const HomePage()),
  GetPage(name: '/login', page: () => const LoginPage()),
  GetPage(
    name: '/secret',
    page: () => const SecretPage(),
    middlewares: [AuthMiddleware()],
  ),
];