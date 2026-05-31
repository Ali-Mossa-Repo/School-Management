import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './infromations_controller.dart';
import '../widget/appbar.dart';

class AddNote extends StatelessWidget {
  InformationsController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;

    return Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          flexibleSpace: AppBarWidget(),
          toolbarHeight: moreInfo.height * .2,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30)),
          ),
          leading: const SizedBox(),
          centerTitle: true,
          title: FittedBox(
            child: Text('Add Note'.tr),
          ),
          actions: [
            IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(CupertinoIcons.arrow_turn_up_left),
            ),
          ],
        ),
        body: Form(
          key: controller.form,
          child: Center(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 10, bottom: 10),
                  child: SizedBox(
                    width: moreInfo.width * .8,
                    child: TextFormField(
                      maxLines: 5,
                      minLines: 1,
                      validator: (value) {
                        if (value!.isEmpty || value.length < 5) {
                          return 'Short notice'.tr;
                        } else {
                          return null;
                        }
                      },
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      onChanged: (value) {
                        controller.student_notice = value;
                      },
                      decoration: InputDecoration(
                        hintText: 'Notice'.tr,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                SizedBox(
                  width: moreInfo.width * .6,
                  height: moreInfo.height * .1,
                  child: ElevatedButton(
                      style: ButtonStyle(
                        elevation: MaterialStateProperty.all(10),
                        shape: MaterialStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        backgroundColor: MaterialStateProperty.all(
                            const Color.fromRGBO(243, 97, 58, 1)),
                      ),
                      onPressed: () {
                        final validate =
                            controller.form.currentState!.validate();

                        if (validate) {
                          controller.createNote(controller.student_notice, 16);
                        }
                      },
                      child: controller.isLoading
                          ? Center(
                              child: CircularProgressIndicator(
                                  color: Colors.white),
                            )
                          : Container(
                              margin: EdgeInsets.all(10),
                              child: Column(
                                children: [
                                  Icon(Icons.upload_rounded),
                                  FittedBox(child: Text('Add note'.tr))
                                ],
                              ),
                            )),
                )
              ],
            ),
          ),
        ));
  }
}
