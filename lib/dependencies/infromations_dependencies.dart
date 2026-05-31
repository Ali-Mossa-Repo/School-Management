import 'package:get/get.dart';
import 'package:new_team_project/informations/infromations_controller.dart';

class InformationsDependencies implements Bindings {
  @override
  void dependencies() {
    Get.put<InformationsController>(InformationsController());
  }
}
