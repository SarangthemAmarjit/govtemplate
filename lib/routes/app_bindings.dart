import 'package:get/get.dart';
import 'package:govtemplate/pages/landing/controller/landing_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(LandingController());
  }
}
