import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './infromations_controller.dart';
import '../library/widgets_library.dart';

// ignore: must_be_immutable
class ResultsDetailsPage extends StatelessWidget {
  InformationsController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    var id = Get.arguments[0];
    var name = Get.arguments[1];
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
              bottomRight: Radius.circular(30),
            ),
          ),
          leading: SizedBox(),
          title: FittedBox(
            child: Row(
              children: [
                Text(
                  'Results of '.tr,
                ),
                Text(
                  '$name',
                ),
              ],
            ),
          ),
        ),
        body: FutureBuilder(
          future: _controller.getResultsDetailsList(id),
          builder: (context, snapshot) => RefreshIndicator(
            onRefresh: () => _controller.getResultsDetailsList(id),
            child: _controller.isLoadingD
                ? Center(
                    child:
                        CircularProgressIndicator(color: ColorsInfo.mainColor),
                  )
                : _controller.results_details_list.isEmpty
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
                        builder: (controller) => Container(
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
                                  color: _controller.results_details_list[index]
                                              ['result_status'] ==
                                          "successful"
                                      ? Colors.green.withOpacity(.8)
                                      : Colors.red.withOpacity(.8),
                                  width: 1,
                                  strokeAlign: BorderSide.strokeAlignInside,
                                ),
                              ),
                              child: ListTile(
                                trailing:
                                    _controller.results_details_list[index]
                                                ['result_status'] ==
                                            "successful"
                                        ? Icon(
                                            Icons.check_rounded,
                                            color: Colors.green.withOpacity(.8),
                                          )
                                        : Icon(
                                            Icons.close_rounded,
                                            color: Colors.red.withOpacity(.8),
                                          ),
                                style: ListTileStyle.drawer,
                                title: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${_controller.results_details_list[index]['subject_name']}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          'Degree: '.tr,
                                          style: TextStyle(
                                            overflow: TextOverflow.ellipsis,
                                            color: Colors.black.withOpacity(.5),
                                          ),
                                        ),
                                        Text(
                                          '${_controller.results_details_list[index]['result_degree']}',
                                          style: TextStyle(
                                            overflow: TextOverflow.ellipsis,
                                            color: Colors.black.withOpacity(.5),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                subtitle: FittedBox(
                                  child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          ' ${_controller.results_details_list[index]['subject_time']}',
                                          style: TextStyle(
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        SizedBox(
                                          width: 15,
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              'Date: '.tr,
                                              style: TextStyle(
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            Text(
                                              '${_controller.results_details_list[index]['subject_date']}',
                                              style: TextStyle(
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ]),
                                ),
                              ),
                            ),
                            itemCount: _controller.results_details_list.length,
                          ),
                        ),
                      ),
          ),
        ),
      ),
    );
  }
}
