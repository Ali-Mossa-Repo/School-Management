import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../library/widgets_library.dart';
import './contact_us_controller.dart';

class ContactUs extends StatelessWidget {
  ContactUsController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        flexibleSpace: AppBarWidget(),
        toolbarHeight: moreInfo.height * .15,
        title: FittedBox(
          child: Text(
            'Keep in touch',
            style: TextStyle(
              fontFamily: 'new_project_font',
            ),
          ),
        ),
        centerTitle: true,
        leading: SizedBox(),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: SizedBox(
        width: moreInfo.width,
        height: moreInfo.height,
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Form(
            key: _controller.key,
            child: Column(children: [
              SizedBox(
                height: moreInfo.height * .05,
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextFormField(
                  maxLines: 2,
                  minLines: 1,
                  validator: (value) {
                    if (value!.length < 7 || value.isEmpty) {
                      return 'You Can\'t send email with this name';
                    } else {
                      return null;
                    }
                  },
                  focusNode: _controller.name,
                  onChanged: (value) => _controller.subjectS = value,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (value) {
                    FocusScope.of(context).requestFocus(_controller.message);
                    // _controller.emale = value;
                  },
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Enter your subject',
                    suffixIcon: Icon(Icons.person_pin_rounded),
                  ),
                ),
              ),
              SizedBox(
                height: moreInfo.height * .05,
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextFormField(
                  maxLines: 10,
                  minLines: 1,
                  validator: (value) {
                    if (value!.length < 12 || value.isEmpty) {
                      return 'You Can\'t send this message';
                    } else {
                      return null;
                    }
                  },
                  onChanged: (value) => _controller.messageS = value,
                  focusNode: _controller.message,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Enter your message',
                    suffixIcon: Icon(Icons.email_rounded),
                  ),
                ),
              ),
              SizedBox(
                height: moreInfo.height * .05,
              ),
              SizedBox(
                width: moreInfo.width * .8,
                height: moreInfo.height * .1,
                child: ElevatedButton(
                  style: ButtonStyle(
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    backgroundColor: MaterialStateProperty.all(
                        const Color.fromRGBO(243, 97, 58, 1)),
                  ),
                  onPressed: () async {
                    final validate = _controller.key.currentState!.validate();
                    if (validate) {
                      await _controller.send_email().then((value) {
                        if (value) {
                          Get.close(1);
                        } else {
                          showDialog(
                            context: context,
                            builder: (ctx) {
                              return AlertDialog(
                                title: const Text('Error'),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                elevation: 2,
                                titleTextStyle: const TextStyle(
                                  color: Colors.red,
                                ),
                                contentTextStyle: TextStyle(
                                  color: Colors.red.withOpacity(0.9),
                                ),
                                content: Text(
                                  _controller.error,
                                ),
                                actions: [
                                  Center(
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Get.close(1);
                                        _controller.done.value = false;
                                      },
                                      child: const Text('OK'),
                                    ),
                                  )
                                ],
                              );
                            },
                          );
                        }
                      }).catchError((onError) {
                        print('the error in page is  : ${onError.toString()}');
                      });
                    }
                  },
                  child: Obx(() => _controller.done.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          'send',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontFamily: 'new_project_font'),
                        )),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
