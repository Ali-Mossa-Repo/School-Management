import 'package:get/get.dart';
import '../login/login_controller.dart';

class LoginDependencies implements Bindings {
  @override
  void dependencies() {
    Get.put<LoginController>(LoginController());
  }
}
