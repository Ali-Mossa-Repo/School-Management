import 'package:get/get.dart';
import 'package:new_team_project/subjects/subjects_controller.dart';

class SubjectsDependencies implements Bindings {
  @override
  void dependencies() {
    Get.put<SubjectsController>(SubjectsController());
  }
}
