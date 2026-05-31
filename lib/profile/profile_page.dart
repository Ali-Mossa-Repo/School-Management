import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/main.dart';
import 'package:path/path.dart';

import '../home/home_controller.dart';
import '../profile/profile_appbar.dart';
import '../widget/colors.dart';

class ProfilePage extends StatelessWidget {
  HomeController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final morinfo = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Profile'.tr,
          style: TextStyle(
            fontFamily: 'new_project_font',
          ),
        ),
        flexibleSpace: ProfileAppBarWidget(),
        toolbarHeight: morinfo.height * .12,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30)),
        ),
        primary: true,
        leading: const SizedBox(),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 20,
            ),
            ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
            //__________________________________the image side______________________________________________________________
            ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
            FittedBox(
              child: Column(
                children: [
                  Container(
                    height: morinfo.height * .25,
                    child: SizedBox(
                      width: morinfo.width * .42,
                      height: morinfo.height * .42,
                      child: CircleAvatar(
                        backgroundColor: ColorsInfo.mainColor,
                        child: SizedBox(
                          width: morinfo.width * .4,
                          height: morinfo.height * .4,
                          child: _controller.type == 'student'
                              ? CircleAvatar(
                                  backgroundColor: Colors.white,
                                  backgroundImage: AssetImage(
                                    'assets/images/Processing-pana.png',
                                  ),
                                )
                              : _controller.type == 'teacher'
                                  ? CircleAvatar(
                                      backgroundColor: Colors.white,
                                      backgroundImage: AssetImage(
                                        'assets/images/kanban method-rafiki.png',
                                      ),
                                    )
                                  : CircleAvatar(
                                      backgroundColor: Colors.white,
                                      backgroundImage: AssetImage(
                                        'assets/images/Child adoption-pana.png',
                                      ),
                                    ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      _controller.name.value,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
            //__________________________________the person information side______________________________________________________________
            ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
            Padding(
              padding: const EdgeInsets.all(13),
              child: Divider(),
            ),
            if (mainShared!.getString('type') == 'student')
              Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FittedBox(
                      child: Container(
                        width: morinfo.width * .8,
                        child: Row(
                          children: [
                            Text(
                              'The personal detials'.tr,
                              style: TextStyle(
                                fontFamily: 'new_project_font',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    FittedBox(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        width: morinfo.width * .8,
                        height: morinfo.height * .08,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: ColorsInfo.mainColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Icon(
                                Icons.date_range_rounded,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Birthday'.tr,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                                Text(
                                  '${_controller.age}',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    FittedBox(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        width: morinfo.width * .8,
                        height: morinfo.height * .08,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: ColorsInfo.mainColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Icon(
                                Icons.supervisor_account_rounded,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Class'.tr,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                                Text(
                                  ' ${_controller.studentClass}',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    FittedBox(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        width: morinfo.width * .8,
                        height: morinfo.height * .08,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: ColorsInfo.mainColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Icon(
                                Icons.supervisor_account_rounded,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Section'.tr,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                                Text(
                                  ' ${_controller.section}',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    FittedBox(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        width: morinfo.width * .8,
                        height: morinfo.height * .08,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: ColorsInfo.mainColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Icon(
                                Icons.school_rounded,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Current rate'.tr,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                                Text(
                                  '${_controller.currentDegreesRate}%',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    FittedBox(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        width: morinfo.width * .8,
                        height: morinfo.height * .08,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: ColorsInfo.mainColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Icon(
                                Icons.input_rounded,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Academic year'.tr,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                                Text(
                                  '${_controller.academic_year}',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            if (mainShared!.getString('type') == 'teacher')
              Container(
                // height: morinfo.height * .4,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FittedBox(
                      child: Container(
                        width: morinfo.width * .8,
                        child: Row(
                          children: [
                            Text(
                              'The personal detials'.tr,
                              style: TextStyle(
                                fontFamily: 'new_project_font',
                                //fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    FittedBox(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        width: morinfo.width * .8,
                        height: morinfo.height * .08,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: ColorsInfo.mainColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Icon(
                                Icons.grade,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Specialization'.tr,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                                Text(
                                  ' ${_controller.specialization}',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      width: morinfo.width * .8,
                      height: morinfo.height * .08,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: ColorsInfo.mainColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Icon(
                              Icons.business,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Address'.tr,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontFamily: 'new_project_font',
                                ),
                              ),
                              Container(
                                width: morinfo.width * .5,
                                child: FittedBox(
                                  child: Text(
                                    'Damascus city ,${_controller.address}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'new_project_font',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    FittedBox(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        width: morinfo.width * .8,
                        height: morinfo.height * .08,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: ColorsInfo.mainColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Icon(
                                Icons.phone_android_rounded,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Phone'.tr,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                                Text(
                                  _controller.phone,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      width: morinfo.width * .8,
                      height: morinfo.height * .08,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: ColorsInfo.mainColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Icon(
                              Icons.email_rounded,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Email'.tr,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontFamily: 'new_project_font',
                                ),
                              ),
                              Container(
                                width: morinfo.width * .5,
                                child: FittedBox(
                                  child: Text(
                                    '${_controller.email}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'new_project_font',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            if (_controller.type == 'parent')
              Expanded(
                child: Container(
                  height: morinfo.height * .4,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        FittedBox(
                          child: Container(
                            width: morinfo.width * .8,
                            child: Row(
                              children: [
                                Text(
                                  'The personal detials'.tr,
                                  style: TextStyle(
                                    fontFamily: 'new_project_font',
                                    fontSize: 12,
                                    //fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          width: morinfo.width * .8,
                          height: morinfo.height * .08,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: ColorsInfo.mainColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Icon(
                                  Icons.business,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Email'.tr,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontFamily: 'new_project_font',
                                    ),
                                  ),
                                  Container(
                                    width: morinfo.width * .5,
                                    child: FittedBox(
                                      child: Text(
                                        '${_controller.email}',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: 'new_project_font',
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          width: morinfo.width * .8,
                          height: morinfo.height * .08,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: ColorsInfo.mainColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Icon(
                                  Icons.phone,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Phone'.tr,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'new_project_font',
                                    ),
                                  ),
                                  Text(
                                    _controller.phone,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'new_project_font',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          width: morinfo.width * .8,
                          height: morinfo.height * .08,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: ColorsInfo.mainColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Icon(
                                  Icons.business,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Job'.tr,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontFamily: 'new_project_font',
                                    ),
                                  ),
                                  Container(
                                    width: morinfo.width * .5,
                                    child: FittedBox(
                                      child: Text(
                                        '${_controller.job}',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: 'new_project_font',
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          width: morinfo.width * .8,
                          height: morinfo.height * .08,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: ColorsInfo.mainColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Icon(
                                  Icons.business,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              FittedBox(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Address'.tr,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                        fontFamily: 'new_project_font',
                                      ),
                                    ),
                                    Container(
                                      width: morinfo.width * .5,
                                      child: FittedBox(
                                        child: Text(
                                          '${_controller.address}',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontFamily: 'new_project_font',
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          width: morinfo.width * .8,
                          height: morinfo.height * .08,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: ColorsInfo.mainColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Icon(
                                  Icons.info_outline_rounded,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Mother name'.tr,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontFamily: 'new_project_font',
                                    ),
                                  ),
                                  Text(
                                    '${_controller.mother_name}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'new_project_font',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          width: morinfo.width * .8,
                          height: morinfo.height * .08,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: ColorsInfo.mainColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Icon(
                                  Icons.phone,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Mother phone'.tr,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontFamily: 'new_project_font',
                                    ),
                                  ),
                                  Text(
                                    '${_controller.mother_phone}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'new_project_font',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
