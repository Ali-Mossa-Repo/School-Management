import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../library/widgets_library.dart';

import 'package:new_team_project/lessons/lessons_controller.dart';

class AddLessons extends StatelessWidget {
  LessonsController _controller = Get.find();
  var list = Get.arguments;

  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        flexibleSpace: AppBarWidget(),
        toolbarHeight: moreInfo.height * .15,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30)),
        ),
        leading: const SizedBox(),
        centerTitle: true,
        title: Text('Add lessons'.tr),
        //ImageWidget(),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: SafeArea(
        child: SizedBox(
          width: moreInfo.width,
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: SizedBox(
              height: moreInfo.height * .8,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: moreInfo.width * .8,
                    // margin: EdgeInsets.all(10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    // width: moreInfo.width * .8,
                    child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty || value.length < 8) {
                          return 'Short title'.tr;
                        } else {
                          return null;
                        }
                      },
                      keyboardType: TextInputType.name,
                      onChanged: (value) {
                        _controller.lessons_des = value;
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Title'.tr,
                      ),
                    ),
                  ),
                  Container(
                    width: moreInfo.width * .8,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    // width: moreInfo.width * .8,
                    child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty || value.length < 8) {
                          return 'Short description'.tr;
                        } else {
                          return null;
                        }
                      },
                      keyboardType: TextInputType.name,
                      onChanged: (value) {
                        _controller.lessons_title = value;
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Description'.tr,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: moreInfo.width * .9,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GetBuilder<LessonsController>(
                          builder: (c) => Container(
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 20),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            width: moreInfo.width * .4,
                            child: Text(
                              c.name_file_path,
                              overflow: TextOverflow.fade,
                              style: TextStyle(
                                color: Colors.black,
                                inherit: false,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        SizedBox(
                          width: moreInfo.width * .3,
                          height: moreInfo.height * .1,
                          child: ElevatedButton(
                            style: ButtonStyle(
                              elevation: MaterialStateProperty.all(10),
                              shape: MaterialStateProperty.all(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(40),
                                ),
                              ),
                              backgroundColor: MaterialStateProperty.all(
                                  const Color.fromRGBO(243, 97, 58, 1)),
                            ),
                            onPressed: () async {
                              _controller.get_file();
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.upload_file_rounded),
                                Text(
                                  'Add file'.tr,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: moreInfo.width * .9,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          width: moreInfo.width * .4,
                          height: moreInfo.height * .1,
                          child: ElevatedButton(
                              style: ButtonStyle(
                                elevation: MaterialStateProperty.all(10),
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                ),
                                backgroundColor: MaterialStateProperty.all(
                                    const Color.fromRGBO(243, 97, 58, 1)),
                              ),
                              onPressed: () {
                                Get.toNamed('/add_quize_page');
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(CupertinoIcons.rectangle_paperclip),
                                  Text('add quize'.tr,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: 'new_project_font',
                                      ))
                                ],
                              )),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: moreInfo.height * .2,
                  ),
                  SizedBox(
                    width: moreInfo.width * .6,
                    height: moreInfo.height * .1,
                    child: ElevatedButton(
                        style: ButtonStyle(
                          elevation: MaterialStateProperty.all(10),
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          backgroundColor: MaterialStateProperty.all(
                              const Color.fromRGBO(243, 97, 58, 1)),
                        ),
                        onPressed: () {
                          _controller.createLesson(list[0], list[1]);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              CupertinoIcons.cloud_upload,
                              size: 30,
                            ),
                            Text(
                              'Upload'.tr,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'new_project_font'),
                            )
                          ],
                        )),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
