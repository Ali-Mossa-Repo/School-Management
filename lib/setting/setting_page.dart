import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './setting_controller.dart';
import '../widget/appbar.dart';

class SettingPage extends StatelessWidget {
  SettingController _controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        leading: SizedBox(),
        flexibleSpace: AppBarWidget(),
        title: FittedBox(
          child: Text(
            'Settings'.tr,
            style: TextStyle(fontFamily: 'new_project_font'),
          ),
        ),
        centerTitle: true,
        toolbarHeight: moreInfo.height * .15,
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: moreInfo.height * .04,
          ),
          GestureDetector(
            onTap: () {
              Get.toNamed(
                '/change_language',
              );
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.deepOrange.withAlpha(20),
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                title: Text(
                  'Change the language'.tr,
                  style: TextStyle(
                    fontFamily: 'new_project_font',
                  ),
                ),
                trailing: Icon(
                  Icons.language_rounded,
                  color: Colors.blue.withOpacity(.8),
                ),
              ),
            ),
          ),
          SizedBox(
            height: moreInfo.height * .04,
          ),
          GestureDetector(
            onTap: () {
              Get.dialog(
                AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  content: Text('Are you sure ?'.tr),
                  actions: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Get.close(1);
                            _controller.logout().then(
                              (value) {
                                if (value) Get.offAllNamed('/');
                              },
                            ).catchError(
                              (onError) {
                                Get.dialog(
                                  AlertDialog(
                                    title: Text('Error'.tr),
                                    content: Text(
                                      onError.toString(),
                                    ),
                                    contentTextStyle: TextStyle(
                                      color: Colors.red.withOpacity(.8),
                                      fontFamily: 'new_project_font',
                                    ),
                                    titleTextStyle: const TextStyle(
                                      color: Colors.red,
                                      fontFamily: 'new_project_font',
                                    ),
                                    actions: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          ElevatedButton(
                                            onPressed: () {
                                              Get.close(1);
                                            },
                                            child: Text(
                                              'OK'.tr,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Text(
                            'Yes'.tr,
                          ),
                          style: ButtonStyle(
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        ),
                        ElevatedButton(
                          style: ButtonStyle(
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                          onPressed: () {
                            Get.close(1);
                          },
                          child: Text(
                            'No'.tr,
                          ),
                        ),
                      ],
                    ),
                  ],
                  title: Text(
                    'Confirme'.tr,
                  ),
                  contentTextStyle: TextStyle(
                    color: Colors.red.withOpacity(.8),
                    fontFamily: 'new_project_font',
                  ),
                  titleTextStyle: const TextStyle(
                    color: Colors.red,
                    fontFamily: 'new_project_font',
                  ),
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.deepOrange.withAlpha(20),
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                title: Text(
                  'Logout'.tr,
                  style: TextStyle(fontFamily: 'new_project_font'),
                ),
                trailing: Icon(
                  Icons.logout_rounded,
                  color: Colors.red.withOpacity(.8),
                ),
              ),
            ),
          ),
          SizedBox(
            height: moreInfo.height * .05,
          ),
          Obx(
            () => _controller.isLogout.value
                ? Center(
                    child: const CircularProgressIndicator(
                        color: Colors.deepOrange),
                  )
                : SizedBox(),
          ),
        ],
      ),
    );
  }
}
