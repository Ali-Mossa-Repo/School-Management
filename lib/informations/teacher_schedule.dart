import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widget/teacger_schedule_days_widget.dart';
import './infromations_controller.dart';
import '../library/widgets_library.dart';

class TeacherSchedulePage extends StatefulWidget {
  @override
  State<TeacherSchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<TeacherSchedulePage> {
  InformationsController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerTop,
      floatingActionButton:
          TeacherScheduleDaysWidget(moreInfo.width, moreInfo.height),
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
                bottomRight: Radius.circular(30))),
        leading: SizedBox(),
        title: FittedBox(
          child: Text(
            'Week Schedule'.tr,
          ),
        ),
      ),
      body: FutureBuilder(
        future: controller.getTeacherSchedule(),
        builder: (context, snapshot) => RefreshIndicator(
          onRefresh: () =>
              controller.getTeacherSchedule_R(controller.selectedDay),
          child: controller.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: ColorsInfo.mainColor),
                )
              : controller.teacher_schedul_list.isEmpty
                  ? SizedBox(
                      width: moreInfo.width,
                      height: moreInfo.height * .78,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'No thing to show'.tr,
                            style: TextStyle(
                                fontSize: 20, fontFamily: 'new_project_font'),
                          ),
                          Image.asset('assets/images/Work time-pana.png'),
                        ],
                      ),
                    )
                  : Container(
                      margin: EdgeInsets.only(top: 60),
                      child: GetBuilder<InformationsController>(
                        builder: (controller) => ListView.builder(
                          itemBuilder: (context, index) {
                            return Card(
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20)),
                              margin: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              child: ListTile(
                                trailing: Container(
                                  padding: EdgeInsets.all(moreInfo.width * .03),
                                  child: controller.Icons_subjects[controller
                                      .Days1[index]['lecture_Subject']]['icon'],
                                  decoration: BoxDecoration(
                                    color: controller.Icons_subjects[
                                        controller.Days1[index]
                                            ['lecture_Subject']]['color'],
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                title: Text(
                                  controller.Days1[index]['lecture_Timeslot'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        controller.Days1[index]
                                            ['lecture_Subject'],
                                        style: TextStyle(
                                            overflow: TextOverflow.ellipsis),
                                      ),
                                      SizedBox(width: 15),
                                      Text(
                                          controller.Days1[index]
                                              ['lecture_Classroom'],
                                          style: TextStyle(
                                              overflow: TextOverflow.ellipsis)),
                                    ]),
                              ),
                            );
                          },
                          itemCount: controller.length1,
                        ),
                      ),
                    ),
        ),
      ),
    );
  }
}
