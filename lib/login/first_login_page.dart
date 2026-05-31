import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widget/colors.dart';
import 'package:new_team_project/login/login_controller.dart';

class FirstLoginPage extends StatelessWidget {
  final LoginController _controller = Get.find();

  FirstLoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    final morInfo = MediaQuery.of(context).size;
    return Stack(
      children: [
        Container(
          color: Colors.white,
        ),
        Container(
          height: morInfo.height * 0.5,
          width: morInfo.width,
          decoration: const BoxDecoration(
            color: Colors.white,
          ),
          child: Image.asset(
            'assets/images/Thesis-pana.png',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: morInfo.height * 0.5),
          height: morInfo.height * 0.7,
          width: morInfo.width,
          decoration: BoxDecoration(
            color: ColorsInfo.mainColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(35),
              topRight: Radius.circular(35),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Center(
                child: Text(
                  'School'.tr,
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    inherit: false,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: FittedBox(
                  child: Text(
                    'all what you need to know in your phone'.tr,
                    style: TextStyle(
                      //fontSize: 20,
                      color: Colors.white,
                      inherit: false,
                    ),
                    textWidthBasis: TextWidthBasis.parent,
                  ),
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * .8,
                height: MediaQuery.of(context).size.height * .1,
                child: ElevatedButton(
                  onPressed: () {
                    _controller.isStudent = true;
                    _controller.isTeacher = false;
                    _controller.isParent = false;
                    _controller.type = 'student';
                    Get.toNamed('/second_login_page');
                  },
                  style: ButtonStyle(
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    backgroundColor: MaterialStateProperty.all(Colors.white),
                  ),
                  child: Text(
                    'Login as Student'.tr,
                    style: TextStyle(color: ColorsInfo.mainColor, fontSize: 20),
                  ),
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * .8,
                height: MediaQuery.of(context).size.height * .1,
                child: ElevatedButton(
                  onPressed: () {
                    _controller.isTeacher = true;
                    _controller.isParent = false;
                    _controller.isStudent = false;
                    _controller.type = 'teacher';

                    Get.toNamed('/second_login_page');
                  },
                  style: ButtonStyle(
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    side: MaterialStateProperty.all(
                        const BorderSide(color: Colors.white)),
                    backgroundColor:
                        MaterialStateProperty.all(ColorsInfo.mainColor),
                  ),
                  child: Text(
                    'Login as Teacher'.tr,
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * .8,
                height: MediaQuery.of(context).size.height * .1,
                child: ElevatedButton(
                  onPressed: () {
                    _controller.isParent = true;
                    _controller.isTeacher = false;
                    _controller.isStudent = false;
                    _controller.type = 'parent';

                    Get.toNamed('/second_login_page');
                  },
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(Colors.white),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  child: Text(
                    'Login as Parent'.tr,
                    style: TextStyle(color: ColorsInfo.mainColor, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
