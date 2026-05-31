import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './infromations_controller.dart';
import '../library/widgets_library.dart';

class AbsencesPage extends StatelessWidget {
  InformationsController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Scaffold(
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
        leading: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => Flexible(
                child: Text(
                  '${controller.length_of_abseneces.value}',
                ),
              ),
            ),
          ],
        ),
        title: FittedBox(
          child: Text(
            'Abseneces'.tr,
          ),
        ),
      ),
      body: FutureBuilder(
        future: controller.getAttendance(),
        builder: (context, snapshot) => RefreshIndicator(
          onRefresh: () => controller.getAttendance(),
          child: controller.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: ColorsInfo.mainColor),
                )
              : controller.absences_list.isEmpty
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
                  : GetBuilder<InformationsController>(
                      builder: (contoller) => Container(
                        margin: EdgeInsets.only(top: 10),
                        child: ListView.builder(
                            physics: BouncingScrollPhysics(),
                            itemBuilder: (context, index) => Container(
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withOpacity(0.05),
                                    border: Border.all(
                                        color: Colors.red,
                                        width: 1,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: ListTile(
                                    trailing: Icon(
                                      Icons.do_not_disturb_on_rounded,
                                      color: Colors.red.withOpacity(.8),
                                    ),
                                    title: Row(
                                      children: [
                                        Text(
                                          'Date: '.tr,
                                        ),
                                        Text(
                                          '${controller.absences_list[index]['attendence_date']}',
                                        ),
                                      ],
                                    ),
                                    subtitle: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                'statuse: '.tr,
                                              ),
                                              Text(
                                                '${controller.absences_list[index]['attendence_status']}',
                                              ),
                                            ],
                                          ),
                                        ]),
                                  ),
                                ),
                            itemCount: controller.absences_list.length),
                      ),
                    ),
        ),
      ),
    );
  }
}
