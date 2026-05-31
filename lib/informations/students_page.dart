import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/informations/show_teacher_student_note_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import './infromations_controller.dart';
import '../widget/appbar.dart';
import '../widget/colors.dart';

class StudentsPage extends StatelessWidget {
  InformationsController controller = Get.find();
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
        title: FittedBox(
          child: Text(
            'Students list'.tr,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: FutureBuilder(
        future: controller.getStudentsList(),
        builder: (context, snapshot) => RefreshIndicator(
          onRefresh: () async {
            await controller.getStudentsList();
          },
          child: controller.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: ColorsInfo.mainColor),
                )
              : controller.students_list.isEmpty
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
                          margin:
                              EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.05),
                            border: Border.all(
                                color: Colors.grey.withOpacity(.8),
                                width: 1,
                                strokeAlign: BorderSide.strokeAlignInside),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: InkWell(
                            onLongPress: () {
                              controller.add_student_notice(
                                  moreInfo,
                                  controller.students_list[index]
                                      ['Student_Name'],
                                  controller.students_list[index]
                                      ['Student_Id']);
                            },
                            onTap: () async {
                              SharedPreferences t =
                                  await SharedPreferences.getInstance();
                              t.setInt(
                                  'student_id',
                                  controller.students_list[index]
                                      ['Student_Id']);
                              Get.toNamed('/show_student_teacher_notes_page',
                                  arguments: [
                                    index,
                                  ]);
                            },
                            child: ListTile(
                              trailing: Icon(
                                CupertinoIcons.person_solid,
                                color: Colors.green.withOpacity(.5),
                              ),
                              style: ListTileStyle.drawer,
                              title: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    child: Text(
                                      '${controller.students_list[index]['Student_Name']}',
                                      style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    child: Text(
                                      ' ${controller.students_list[index]['Student_Classroom']}',
                                      style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                        color: Colors.black.withOpacity(.5),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              subtitle: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'section: '.tr,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        '${controller.students_list[index]['Student_Section']}',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        'gender: '.tr,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        '${controller.students_list[index]['Student_Gender']}',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        itemCount: controller.students_list.length,
                      ),
                    ),
        ),
      ),
    );
  }
}
