import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/main.dart';
import '../library/widgets_library.dart';
import '../drawer/drawer.dart';
import '../home/home_controller.dart';

class TeacherHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    HomeController _controller = Get.find();

    final morinfo = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        flexibleSpace: AppBarWidget(),
        toolbarHeight: morinfo.height * .2,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30)),
        ),
        leading: const SizedBox(),
        centerTitle: true,
        title: ImageWidget(),
      ),

      endDrawer: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: const SideDrawer(),
      ),
      // endDrawerEnableOpenDragGesture: false,
      drawerScrimColor: Colors.white.withOpacity(.1),

      body: FutureBuilder(
        future: _controller.getInfo(),
        builder: (context, snapshot) => SizedBox(
          height: morinfo.height * .8,
          width: morinfo.width,
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(
                decelerationRate: ScrollDecelerationRate.normal),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: morinfo.height * .02,
                ),
                InkWell(
                  onTap: () {
                    Get.toNamed('/news_page');
                  },
                  child: SizedBox(
                    width: morinfo.width * .9,
                    height: morinfo.height * .3,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      color: const Color.fromRGBO(188, 230, 255, .8),
                      elevation: 7,
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: morinfo.width * .4,
                              height: morinfo.height * .4,
                              child: Image.asset(
                                  'assets/images/Taking notes-rafiki.png'),
                            ),
                            Obx(
                              () => Container(
                                width: morinfo.width * .4,
                                constraints: BoxConstraints(
                                    maxWidth: morinfo.width * .8),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _controller.temp.value
                                        ? Row(
                                            children: [
                                              const CircularProgressIndicator(
                                                color: Colors.white,
                                              ),
                                            ],
                                          )
                                        : !_controller.news.isEmpty
                                            ? Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Container(
                                                    constraints: BoxConstraints(
                                                        maxWidth:
                                                            morinfo.width * .8),
                                                    child: Text(
                                                      '${_controller.news[0]['title']}',
                                                      softWrap: true,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      maxLines: 8,
                                                      style: TextStyle(
                                                        inherit: false,
                                                        fontFamily:
                                                            'new_project_font',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        //fontSize: 12,
                                                        color: _controller
                                                                .temp.value
                                                            ? Colors.black54
                                                            : Colors.deepOrange
                                                                .withOpacity(
                                                                    0.9),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    constraints: BoxConstraints(
                                                        maxWidth:
                                                            morinfo.width * .4),
                                                    child: Text(
                                                      '${_controller.news[0]['description']}...',
                                                      softWrap: true,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      maxLines: 8,
                                                      style: TextStyle(
                                                        inherit: false,
                                                        fontFamily:
                                                            'new_project_font',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: _controller
                                                                .temp.value
                                                            ? Colors.black54
                                                            : Colors.black
                                                                .withOpacity(
                                                                    0.8),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            : Text(_controller.response),
                                  ],
                                ),
                              ),
                            ),
                          ]),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                SizedBox(
                  width: morinfo.width * .85,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Informations'.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'new_project_font',
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/teacher_schedule_page');
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: SizedBox(
                      width: morinfo.width * .9,
                      child: ListTile(
                        title: Text(
                          'Schedule'.tr,
                          style: TextStyle(
                            fontFamily: 'new_project_font',
                          ),
                        ),
                        trailing: Icon(
                          CupertinoIcons.textformat_alt,
                          color: Colors.blueAccent.withOpacity(.8),
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/students_page');
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: SizedBox(
                      width: morinfo.width * .9,
                      child: ListTile(
                        title: Text(
                          'Students'.tr,
                          style: TextStyle(
                            fontFamily: 'new_project_font',
                          ),
                        ),
                        trailing: Icon(
                          Icons.people_rounded,
                          color: Colors.green.withOpacity(.8),
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/show_classes');
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: SizedBox(
                      width: morinfo.width * .9,
                      child: ListTile(
                        title: Text(
                          'Classes'.tr,
                          style: TextStyle(
                            fontFamily: 'new_project_font',
                          ),
                        ),
                        trailing: Icon(
                          CupertinoIcons.building_2_fill,
                          color: Colors.red.withOpacity(.8),
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/teacher_account_page');
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: SizedBox(
                      width: morinfo.width * .9,
                      child: ListTile(
                        title: Text(
                          'Accounts'.tr,
                          style: TextStyle(
                            fontFamily: 'new_project_font',
                          ),
                        ),
                        trailing: Icon(
                          CupertinoIcons.money_dollar,
                          color: Colors.purple.withOpacity(.8),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
