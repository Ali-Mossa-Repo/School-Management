import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:new_team_project/informations/view_file_page.dart';
import 'package:get/get.dart';

import '../widget/appbar.dart';
import '../widget/colors.dart';
import './infromations_controller.dart';

class CurriculumPage extends StatelessWidget {
  InformationsController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Hero(
      tag: 'curriculum',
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
              'Crriculum'.tr,
            ),
          ),
        ),
        body: FutureBuilder(
          future: _controller.getCurriculum(),
          builder: (context, snapshot) => RefreshIndicator(
            onRefresh: () => _controller.getCurriculum(),
            child: _controller.isLoading
                ? Center(
                    child:
                        CircularProgressIndicator(color: ColorsInfo.mainColor),
                  )
                : _controller.curriculum.isEmpty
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
                                    strokeAlign: BorderSide.strokeAlignInside)),
                            child: InkWell(
                              onTap: () {
                                Get.to(ViewFilePage(), arguments: [
                                  _controller.curriculum[index]
                                      ['Curriculum_path'],
                                  _controller.curriculum[index]
                                      ['Curriculum_Subject'],
                                ]);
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
                                      '${_controller.curriculum[index]['Curriculum_Subject']}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '${_controller.curriculum[index]['Curriculum_Classroom']}',
                                      style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                        color: Colors.black.withOpacity(.5),
                                      ),
                                    ),
                                  ],
                                ),
                                subtitle: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        child: Row(
                                          children: [
                                            Text(
                                              'Date: '.tr,
                                            ),
                                            Text(
                                              '${_controller.curriculum[index]['Curriculum_Year']}',
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        '${_controller.curriculum[index]['Curriculum_Grade']}',
                                        style: TextStyle(
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ]),
                              ),
                            ),
                          ),
                          itemCount: _controller.curriculum.length,
                        ),
                      ),
          ),
        ),
      ),
    );
  }
}
