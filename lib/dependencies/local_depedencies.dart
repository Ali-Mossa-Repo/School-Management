import 'package:get/get.dart';
import 'package:new_team_project/local/controller.dart';

class LocalDependencies implements Bindings {
  @override
  void dependencies() {
    Get.put<LocalController>(LocalController());
  }
}
