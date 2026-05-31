import 'dart:ffi';
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../library/widgets_library.dart';
import '../drawer/drawer.dart';
import '../home/home_controller.dart';

class StudentHomePage extends StatelessWidget {
  HomeController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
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
                                                        // fontSize:
                                                        //     _controller
                                                        //             .temp
                                                        //             .value
                                                        //         ? 15
                                                        //         : 10,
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
                        'My Subject'.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'new_project_font',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: morinfo.height * .3,
                  width: morinfo.width * .8,
                  child: GridView(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 3 / 3,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 20,
                      mainAxisExtent: 80,
                    ),
                    children: [
                      GestureDetector(
                        onTap: () => Get.toNamed('/courses_page'),
                        child: Hero(
                          tag: 'courses',
                          child: Container(
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.purple.withOpacity(.5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: GridTile(
                              footer: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 3),
                                decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(20),
                                    ),
                                    color: Colors.white38),
                                child: Text(
                                  'Courses'.tr,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      inherit: false,
                                      fontFamily: 'new_project_font',
                                      color: Colors.black),
                                ),
                              ),
                              child: const Icon(Icons.content_paste_search),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.toNamed('/scientific_page'),
                        child: Hero(
                          tag: 'scientific_page',
                          child: Container(
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(.5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: GridTile(
                              footer: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 3),
                                decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(20),
                                    ),
                                    color: Colors.white38),
                                child: Text(
                                  'Scientific'.tr,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      inherit: false,
                                      fontFamily: 'new_project_font',
                                      color: Colors.black),
                                ),
                              ),
                              child: const Icon(Icons.science_rounded),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.toNamed('/literature_page'),
                        child: Hero(
                          tag: 'literature_page',
                          child: Container(
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(.5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: GridTile(
                              footer: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 3),
                                decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(20),
                                    ),
                                    color: Colors.white38),
                                child: Text(
                                  'Literature'.tr,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    inherit: false,
                                    fontFamily: 'new_project_font',
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              child: const Icon(Icons.menu_book),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.toNamed('/math_page'),
                        child: Hero(
                          tag: 'math_page',
                          child: Container(
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(.5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: GridTile(
                              footer: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 3),
                                decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(20),
                                    ),
                                    color: Colors.white38),
                                child: Text(
                                  'Math'.tr,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      inherit: false,
                                      fontFamily: 'new_project_font',
                                      color: Colors.black),
                                ),
                              ),
                              child: const Icon(Icons.calculate_rounded),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.toNamed('/language_page'),
                        child: Hero(
                          tag: 'language_page',
                          child: Container(
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.deepOrangeAccent.withOpacity(.5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: GridTile(
                              footer: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 3),
                                decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(20),
                                    ),
                                    color: Colors.white38),
                                child: Text(
                                  'Language'.tr,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    inherit: false,
                                    fontFamily: 'new_project_font',
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              child: const Icon(CupertinoIcons.textformat_alt),
                            ),
                          ),
                          // child: Container(
                          //   height: 70,
                          //   decoration: BoxDecoration(
                          //     color: Colors.deepOrangeAccent.withOpacity(.5),
                          //     borderRadius: BorderRadius.circular(20),
                          //   ),
                          //   child: GridTile(
                          //     footer: Container(
                          //       width: MediaQuery.of(context).size.width * .05,
                          //       padding: const EdgeInsets.symmetric(
                          //           horizontal: 4, vertical: 3),
                          //       decoration: const BoxDecoration(
                          //           borderRadius: BorderRadius.vertical(
                          //             bottom: Radius.circular(20),
                          //           ),
                          //           color: Colors.white38),
                          //       child: Padding(
                          //         padding: const EdgeInsets.symmetric(
                          //             horizontal: 3.0),
                          //         child: Text(
                          //           'Languages'.tr,
                          //           textAlign: TextAlign.center,
                          //           style: TextStyle(
                          //               fontSize: 10,
                          //               inherit: false,
                          //               fontFamily: 'new_project_font',
                          //               color: Colors.black),
                          //         ),
                          //       ),
                          //     ),
                          //     child: const Icon(CupertinoIcons.textformat_alt),
                          //   ),
                          // ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.toNamed('/art_page'),
                        child: Hero(
                          tag: 'art_page',
                          child: Container(
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.indigo.withOpacity(.5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: GridTile(
                              footer: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 3),
                                decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(20),
                                    ),
                                    color: Colors.white38),
                                child: Text(
                                  'Art'.tr,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      inherit: false,
                                      fontFamily: 'new_project_font',
                                      color: Colors.black),
                                ),
                              ),
                              child: const Icon(Icons.brush_rounded),
                            ),
                          ),
                        ),
                      ),
                    ],
                    primary: false,
                  ),
                ),
                SizedBox(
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
                    Get.toNamed('/schedule_page');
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
                    Get.toNamed('/results_page');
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
                          'Results'.tr,
                          style: TextStyle(
                            fontFamily: 'new_project_font',
                          ),
                        ),
                        trailing: Icon(
                          Icons.fact_check_rounded,
                          color: Colors.green.withOpacity(.8),
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/library_page');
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
                          'Library'.tr,
                          style: TextStyle(
                            fontFamily: 'new_project_font',
                          ),
                        ),
                        trailing: Icon(
                          CupertinoIcons.book_solid,
                          color: Colors.purple.withOpacity(.8),
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/teachers_page');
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
                          'Teachers'.tr,
                          style: TextStyle(
                            fontFamily: 'new_project_font',
                          ),
                        ),
                        trailing: Icon(
                          Icons.groups_2_rounded,
                          color: Colors.orange.withOpacity(.8),
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/absences_page');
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
                          'Absences'.tr,
                          style: TextStyle(
                            fontFamily: 'new_project_font',
                          ),
                        ),
                        trailing: Icon(
                          Icons.do_not_disturb_on_rounded,
                          color: Colors.red.withOpacity(.8),
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    _controller.student_color = Colors.orange.withOpacity(.8);
                    Duration(milliseconds: 200).delay().then((value) {
                      Get.toNamed('/show_student_notes_page');
                      _controller.student_color = Colors.black;
                    });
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
                          'Notes'.tr,
                          style: TextStyle(
                            fontFamily: 'new_project_font',
                          ),
                        ),
                        trailing: Icon(
                          Icons.not_listed_location_rounded,
                          color: Colors.orange.withOpacity(.8),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: morinfo.height * .02,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
