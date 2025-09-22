import 'package:get/get.dart';
import 'package:govtemplate/pages/landing/controller/landing_controller.dart';
import 'package:govtemplate/pages/landing/landing.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.handler,
      page: () => const LandingPage(),

      // page: () => const DirectorateMISPage(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LandingController())),
    ),
  ];
}
