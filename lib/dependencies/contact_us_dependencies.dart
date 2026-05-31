import 'package:get/get.dart';

import '../contact_us/contact_us_controller.dart';

class ContactUsDependencies implements Bindings {
  @override
  void dependencies() {
    Get.put<ContactUsController>(ContactUsController());
  }
}
