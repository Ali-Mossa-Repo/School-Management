import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../login/login_controller.dart';

class SecondLoginPage extends StatelessWidget {
  final LoginController _controller = Get.find();

  SecondLoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      //bottomNavigationBar: (margin: EdgeInsets.only(bottom: 50)),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
            child: Form(
              key: _controller.form,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: MediaQuery.of(context).size.height * .5,
                        width: MediaQuery.of(context).size.width,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                        ),
                        child: Image.asset(
                          _controller.isStudent
                              ? 'assets/images/Studying-bro.png'
                              : _controller.isTeacher
                                  ? 'assets/images/Teacher-pana.png'
                                  : 'assets/images/Child adoption-pana.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                      Column(
                        children: [
                          Center(
                            child: Text(
                              'Let\'s Dive'.tr,
                              style: TextStyle(
                                  color: Colors.black54, fontSize: 30),
                            ),
                          ),
                          Center(
                            child: Text(
                              'Welcome back'.tr,
                              style: TextStyle(
                                  color: Colors.black54, fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextFormField(
                      validator: (value) {
                        if (value!.length < 12 || value.isEmpty) {
                          return 'You Can\'t login with this Email'.tr;
                        } else {
                          return null;
                        }
                      },
                      focusNode: _controller.emalFocusNode,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      onChanged: (value) => _controller.emale = value,
                      onFieldSubmitted: (value) {
                        FocusScope.of(context)
                            .requestFocus(_controller.passwordFocusNode);
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Email'.tr,
                        suffixIcon: Icon(Icons.email_rounded),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Obx(
                      () => TextFormField(
                        validator: (value) {
                          if (value!.isEmpty || value.length < 8) {
                            return 'Short password'.tr;
                          } else if (!RegExp(r'^[\w]').hasMatch(value)) {
                            return 'Invalid password'.tr;
                          } else {
                            return null;
                          }
                        },
                        focusNode: _controller.passwordFocusNode,
                        obscureText: _controller.eye.value,
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.done,
                        onChanged: (value) {
                          _controller.password = value;
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Password'.tr,
                          suffixIcon: IconButton(
                            onPressed: () {
                              _controller.eye.value = !_controller.eye.value;
                            },
                            icon: _controller.eye.value
                                ? const Icon(Icons.visibility_off_rounded)
                                : const Icon(Icons.visibility_rounded),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * .8,
                    height: MediaQuery.of(context).size.height * .1,
                    child: Obx(
                      () => ElevatedButton(
                        onPressed: () {
                          final validate =
                              _controller.form.currentState!.validate();

                          if (validate) {
                            _controller.login().then(
                              (value) {
                                if (!value) {
                                  Get.dialog(
                                    AlertDialog(
                                      title: Text('Error'.tr),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      elevation: 2,
                                      titleTextStyle: const TextStyle(
                                        color: Colors.red,
                                        fontSize: 20,
                                      ),
                                      contentTextStyle: TextStyle(
                                        color: Colors.red.withOpacity(0.9),
                                        fontSize: 15,
                                      ),
                                      content: Text(
                                        _controller.error,
                                      ),
                                      actions: [
                                        Center(
                                          child: ElevatedButton(
                                            onPressed: () => Get.close(1),
                                            child: Text('OK'.tr),
                                            style: ButtonStyle(
                                              shape: MaterialStateProperty.all(
                                                RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                ),
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  );
                                } else {
                                  Get.offAllNamed('/home_page');
                                }
                              },
                            ).catchError(
                              (error) {
                                Get.dialog(
                                  transitionCurve: Curves.linearToEaseOut,
                                  AlertDialog(
                                    title: Text(
                                      'Error'.tr,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    elevation: 2,
                                    titleTextStyle: const TextStyle(
                                      color: Colors.red,
                                      fontSize: 20,
                                    ),
                                    contentTextStyle: TextStyle(
                                      color: Colors.red.withOpacity(0.9),
                                      fontSize: 15,
                                    ),
                                    content: Text(
                                      error.toString(),
                                    ),
                                    actions: [
                                      Center(
                                        child: ElevatedButton(
                                          style: ButtonStyle(
                                            shape: MaterialStateProperty.all(
                                              RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                              ),
                                            ),
                                          ),
                                          onPressed: () {
                                            Get.close(1);
                                          },
                                          child: Text('OK'.tr),
                                        ),
                                      )
                                    ],
                                  ),
                                ).then((value) =>
                                    _controller.isLoging.value = false);
                              },
                            );
                          }
                        },
                        style: ButtonStyle(
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          // side: MaterialStateProperty.all(
                          //     const BorderSide(color: Colors.white)),
                          backgroundColor: MaterialStateProperty.all(
                            const Color.fromRGBO(243, 97, 58, 1),
                          ),
                        ),
                        child: _controller.isLoging.value
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : Text(
                                'Login'.tr,
                                style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.white,
                                    fontFamily: 'new_project_font'),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
