import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './infromations_controller.dart';

import '../library/widgets_library.dart';

class ResultsPage extends GetView<InformationsController> {
  const ResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Hero(
      tag: 'result_page',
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
                  bottomRight: Radius.circular(30))),
          leading: SizedBox(),
          title: FittedBox(
            child: Text(
              'Results'.tr,
            ),
          ),
        ),
        body: FutureBuilder(
          future: controller.getResultsList(),
          builder: (context, snapshot) => RefreshIndicator(
            onRefresh: () => controller.getResultsList(),
            child: controller.isLoading
                ? Center(
                    child:
                        CircularProgressIndicator(color: ColorsInfo.mainColor),
                  )
                : controller.results_list.isEmpty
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
                        builder: (contrller) => Container(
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
                                      color: Colors.green.withOpacity(.8),
                                      width: 1,
                                      strokeAlign:
                                          BorderSide.strokeAlignInside)),
                              child: InkWell(
                                onTap: () {
                                  Get.toNamed(
                                    '/results_details_page',
                                    arguments: [
                                      controller.results_list[index]
                                          ['quizze_id'],
                                      controller.results_list[index]
                                          ['quizze_name'],
                                    ],
                                  );
                                },
                                child: ListTile(
                                  trailing: Icon(
                                    Icons.fact_check_rounded,
                                    color: Colors.green.withOpacity(.8),
                                  ),
                                  style: ListTileStyle.drawer,
                                  title: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '${controller.results_list[index]['quizze_name']}',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            'type: '.tr,
                                            style: TextStyle(
                                              overflow: TextOverflow.ellipsis,
                                              color:
                                                  Colors.black.withOpacity(.5),
                                            ),
                                          ),
                                          Text(
                                            '${controller.results_list[index]['quizze_type']}',
                                            style: TextStyle(
                                              overflow: TextOverflow.ellipsis,
                                              color:
                                                  Colors.black.withOpacity(.5),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  subtitle: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          constraints: BoxConstraints(
                                              maxWidth: moreInfo.width * .4),
                                          child: Text(
                                            '${controller.results_list[index]['quizze_semester']}',
                                            style: TextStyle(
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 15,
                                        ),
                                        Container(
                                          child: Row(
                                            children: [
                                              Text(
                                                'Date: '.tr,
                                                style: TextStyle(
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                              Container(
                                                child: Text(
                                                  '${controller.results_list[index]['quizze_year']}',
                                                  style: TextStyle(
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ]),
                                ),
                              ),
                            ),
                            itemCount: controller.results_list.length,
                          ),
                        ),
                      ),
          ),
        ),
      ),
    );
  }
}
