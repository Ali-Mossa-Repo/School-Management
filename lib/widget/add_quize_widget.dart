import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../lessons/lessons_controller.dart';

class AddQuizeWidget extends StatelessWidget {
  final moreInfo;
  final _controller;
  final arguments;

  AddQuizeWidget(
    this.moreInfo,
    this._controller,
    this.arguments,
  );

  @override
  Widget build(BuildContext context) {
    _controller.choice = arguments['answer'];
    return Form(
      key: _controller.form,
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const SizedBox(
              height: 30,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(30),
              ),
              // width: moreInfo.width * .8,
              child: TextFormField(
                initialValue: arguments['quesion'],
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_controller.answer_1);
                },
                validator: (value) {
                  if (value!.isEmpty || value.length < 8) {
                    return 'Short question'.tr;
                  } else {
                    return null;
                  }
                },
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                onChanged: (value) {
                  _controller.qustion = value;
                },
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Question'.tr,
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(30),
              ),
              margin: EdgeInsets.symmetric(horizontal: 10),
              child: TextFormField(
                initialValue: arguments['first_choice'],
                focusNode: _controller.answer_1,
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).requestFocus(_controller.answer_2),
                validator: (value) {
                  if (value!.isEmpty || value.length < 2) {
                    return 'Short answer'.tr;
                  } else {
                    return null;
                  }
                },
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                onChanged: (value) {
                  _controller.first_answer = value;
                },
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'choice 1'.tr,
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(30),
              ),
              margin: EdgeInsets.symmetric(horizontal: 10),
              child: TextFormField(
                initialValue: arguments['second_choice'],
                focusNode: _controller.answer_2,
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).requestFocus(_controller.answer_3),
                validator: (value) {
                  if (value!.isEmpty || value.length < 2) {
                    return 'Short answer'.tr;
                  } else {
                    return null;
                  }
                },
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                onChanged: (value) {
                  _controller.second_answer = value;
                },
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'choice 2'.tr,
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextFormField(
                initialValue: arguments['third_choice'],
                focusNode: _controller.answer_3,
                validator: (value) {
                  if (value!.isEmpty || value.length < 2) {
                    return 'Short answer'.tr;
                  } else {
                    return null;
                  }
                },
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.done,
                onChanged: (value) {
                  _controller.thurd_answer = value;
                },
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'choice 3'.tr,
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            GetBuilder<LessonsController>(
              builder: (_controller) => Container(
                child: Column(
                  children: [
                    Container(
                      margin:
                          EdgeInsets.symmetric(horizontal: moreInfo.width * .1),
                      child: Row(
                        children: [
                          Text(
                            'Choose the correct answer'.tr,
                            style: TextStyle(
                                fontFamily: 'new_project_font',
                                color: Colors.deepOrange),
                          ),
                        ],
                      ),
                    ),
                    RadioListTile(
                      title: Text(
                        'firsrt answer'.tr,
                      ),
                      value: _controller.first_choice,
                      groupValue: _controller.choice,
                      onChanged: (value) {
                        _controller.choice = value;

                        _controller.change();
                      },
                    ),
                    RadioListTile(
                      title: Text(
                        'second answer'.tr,
                      ),
                      value: _controller.second_choice,
                      groupValue: _controller.choice,
                      onChanged: (value) {
                        _controller.choice = value;
                        _controller.change();
                      },
                    ),
                    RadioListTile(
                      title: Text(
                        'third answer'.tr,
                      ),
                      value: _controller.thurd_choice,
                      groupValue: _controller.choice,
                      onChanged: (value) {
                        _controller.choice = value;
                        _controller.change();
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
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
                    const Color.fromRGBO(243, 97, 58, 1),
                  ),
                ),
                onPressed: () {
                  _controller.watting.value = true;
                  final validate = _controller.form.currentState!.validate();

                  Duration(seconds: 1).delay().then(
                    (value) {
                      if (validate) {
                        var temp = {
                          'quesion': _controller.qustion,
                          'first_choice': _controller.first_answer,
                          'second_choice': _controller.second_answer,
                          'third_choice': _controller.thurd_answer,
                          'answer': _controller.choice,
                        };
                        _controller.update_quize(arguments['index'], temp);

                        Get.close(1);
                        _controller.watting.value = false;
                      } else {
                        _controller.watting.value = false;
                      }
                    },
                  );
                },
                child: Obx(
                  () => !_controller.watting.value
                      ? Text(
                          'Update'.tr,
                          style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'new_project_font'),
                        )
                      : CircularProgressIndicator(
                          color: Colors.white,
                        ),
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
