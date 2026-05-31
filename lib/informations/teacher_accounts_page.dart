import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './infromations_controller.dart';
import '../library/widgets_library.dart';

class TeacherAccountsPage extends StatelessWidget {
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
        leading: SizedBox(),
        title: FittedBox(
          child: Text(
            'Teachers accounts'.tr,
          ),
        ),
      ),
      body: FutureBuilder(
        future: controller.getTeacherAccounts(),
        builder: (context, snapshot) => RefreshIndicator(
            onRefresh: () async {
              await controller.getTeacherAccounts();
            },
            child: controller.isLoading
                ? Center(
                    child:
                        CircularProgressIndicator(color: ColorsInfo.mainColor),
                  )
                : controller.teacher_accounts.isEmpty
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
                              color: Colors.grey.withOpacity(0.05),
                              border: Border.all(
                                  color: Colors.grey.withOpacity(.8),
                                  width: 1,
                                  strokeAlign: BorderSide.strokeAlignInside),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: ListTile(
                              trailing: FittedBox(
                                child: Icon(
                                  CupertinoIcons.money_dollar,
                                  color: Colors.purple.withOpacity(.5),
                                ),
                              ),
                              style: ListTileStyle.drawer,
                              title: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Debit: '.tr,
                                      ),
                                      Text(
                                        '${controller.teacher_accounts[index]['Account_Debit']}',
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        'Credit: '.tr,
                                      ),
                                      Text(
                                        '${controller.teacher_accounts[index]['Account_Credit']}',
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              subtitle: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${controller.teacher_accounts[index]['Account_Type']}',
                                    style: TextStyle(
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  SizedBox(
                                    width: moreInfo.width * .4,
                                    child: FittedBox(
                                      child: Text(
                                          '${controller.teacher_accounts[index]['Account_Created']}',
                                          style: TextStyle(
                                              overflow: TextOverflow.ellipsis)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          itemCount: controller.teacher_accounts.length,
                        ),
                      )),
      ),
    );
  }
}
