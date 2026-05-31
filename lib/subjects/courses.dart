import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widget/appbar.dart';
import '../widget/colors.dart';
import './subjects_controller.dart';

class CoursesPage extends GetView<SubjectsController> {
  SubjectsController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Hero(
      tag: 'courses',
      transitionOnUserGestures: true,
      child: Scaffold(
        appBar: AppBar(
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
              'Courses'.tr,
            ),
          ),
        ),
        body: FutureBuilder(
          future: _controller.get_courses(),
          builder: (context, snapshot) => RefreshIndicator(
            onRefresh: () => _controller.get_courses(),
            child: _controller.isLoading
                ? Center(
                    child:
                        CircularProgressIndicator(color: ColorsInfo.mainColor),
                  )
                : _controller.courses_list.isEmpty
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
                        child: ListView.builder(
                          physics: BouncingScrollPhysics(),
                          itemBuilder: (context, index) => Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.grey.withOpacity(0.03),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: Colors.grey.withOpacity(.8),
                                  width: 1,
                                  strokeAlign: BorderSide.strokeAlignInside),
                            ),
                            child: InkWell(
                              onTap: () async {
                                final url = Uri(
                                  scheme: 'https',
                                  path: 'pub.dev',
                                );

                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url);
                                }
                              },
                              child: ListTile(
                                trailing: Icon(
                                  CupertinoIcons.book_solid,
                                  color: Colors.green.withOpacity(.8),
                                ),
                                style: ListTileStyle.drawer,
                                title: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${_controller.courses_list[index]['LessonOnline_Topic']}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '${_controller.courses_list[index]['LessonOnline_Duration']}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                subtitle: FittedBox(
                                  child: Row(
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            'Duration: '.tr,
                                          ),
                                          Text(
                                            '${_controller.courses_list[index]['LessonOnline_Duration']} mins',
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            'Password: '.tr,
                                          ),
                                          Text(
                                            '${_controller.courses_list[index]['LessonOnline_Password']}',
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          itemCount: _controller.courses_list.length,
                        ),
                      ),
          ),
        ),
      ),
    );
  }
}
