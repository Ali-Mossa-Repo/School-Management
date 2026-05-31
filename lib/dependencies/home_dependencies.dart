import 'package:get/get.dart';
import 'package:new_team_project/home/home_controller.dart';

class HomeDependencies implements Bindings {
  @override
  void dependencies() {
    Get.put<HomeController>(HomeController());
  }
}
