import 'package:get/get.dart';
import '../setting/setting_controller.dart';

class SettingDependencies extends Bindings {
  @override
  void dependencies() {
    Get.put<SettingController>(SettingController());
  }
}
