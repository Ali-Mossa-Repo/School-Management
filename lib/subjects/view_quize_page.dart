import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './subjects_controller.dart';
import '../widget/appbar.dart';

class ViewQuizePage extends StatelessWidget {
  SubjectsController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
    int list = Get.arguments;
    final moreInfo = MediaQuery.of(context).size;
    return Hero(
      tag: 'Quizes',
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          flexibleSpace: AppBarWidget(),
          toolbarHeight: moreInfo.height * .12,
          actions: [
            IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(CupertinoIcons.arrow_turn_up_left),
            ),
          ],
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
          leading: SizedBox(),
          title: FittedBox(
            child: Text(
              'Quize'.tr,
              style: TextStyle(fontSize: 15),
            ),
          ),
        ),
        body: _controller.lessons_list[0]['Lesson_Question'].isEmpty
            ? SizedBox(
                width: moreInfo.width,
                height: moreInfo.height * .78,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Nothing to show'.tr,
                      style: TextStyle(
                          fontSize: 20, fontFamily: 'new_project_font'),
                    ),
                    Image.asset('assets/images/Work time-pana.png'),
                  ],
                ),
              )
            : Container(
                margin: EdgeInsets.only(top: 10, bottom: 10),
                child: Column(
                  children: [
                    Container(
                      child: Container(
                        child: Row(
                          children: [
                            Text(
                              _controller.lessons_list[0]['Lesson_Question']
                                  [list]['Question_Title'],
                            )
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: moreInfo.height * .3,
                      width: moreInfo.width * .8,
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
                            child: Container(
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.purple.withOpacity(.5),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: GridTile(
                                footer: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.vertical(
                                        bottom: Radius.circular(20),
                                      ),
                                      color: Colors.white38),
                                  child: Text(
                                    _controller.lessons_list[0]
                                            ['Lesson_Question'][list]
                                        ['Question_First_Answer'],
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
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.vertical(
                                          bottom: Radius.circular(20),
                                        ),
                                        color: Colors.white38),
                                    child: Text(
                                      _controller.lessons_list[0]
                                              ['Lesson_Question'][list]
                                          ['Question_Second_Answer'],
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
                            onTap: () => Get.toNamed('/courses_page'),
                            child: Container(
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.purple.withOpacity(.5),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: GridTile(
                                footer: Container(
                                  width: moreInfo.width * .01,
                                  padding: const EdgeInsets.all(4),
                                  height: moreInfo.height * .05,
                                  decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.vertical(
                                        bottom: Radius.circular(20),
                                      ),
                                      color: Colors.white38),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(500),
                                      color: _controller.color[2],
                                    ),
                                  ),
                                ),
                                child: Text(
                                  _controller.lessons_list[0]['Lesson_Question']
                                      [list]['Question_Third_Answer'],
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      inherit: false,
                                      fontFamily: 'new_project_font',
                                      color: Colors.black),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
      ),
    );
  }
}





// InkWell(
//                         onTap: () {
//                           Get.to(ViewFileandQuize(), arguments: [
//                             _controller.lessons_list[index]
//                                 ['Lesson_Question'],
//                             _controller.lessons_list[index]['Lesson_file'],
//                           ]);
//                         },
//                         child: ListTile(
//                           trailing: Icon(
//                             CupertinoIcons.book_solid,
//                             color: Colors.green.withOpacity(.8),
//                           ),
//                           style: ListTileStyle.drawer,
//                           title: Text(
//                               '${_controller.lessons_list[index]['Lesson_Title']}',
//                               style:
//                                   TextStyle(fontWeight: FontWeight.bold)),
//                           subtitle: SizedBox(
//                             child: Text(
//                                 'Date: ${_controller.lessons_list[index]['Lesson_Year']}'),
//                           ),
//                         ),
//                       ),