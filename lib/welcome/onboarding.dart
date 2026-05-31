// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:progetx/controller/controller.dart';
// import 'introp1.dart';
// import 'introp2.dart';
// import 'introp3.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// class onboarding extends StatefulWidget {
//   @override
//   State<StatefulWidget> createState() {
//     return onboardingscreen();
//   }
// }

// // ignore: camel_case_types
// class onboardingscreen extends State<onboarding> {
//   final PageController _controller = PageController();
//   // bool onlastpage = false;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: GetBuilder<controller1>(
//       init: controller1(),
//       builder: (controller) => Stack(
//         children: [
//           PageView(
//             controller: _controller,
//             onPageChanged: (index) {
//               controller.lastpage(index);
//             },
//             children: const [introp1(), introp2(), introp3()],
//           ),
//           Container(
//               alignment: const Alignment(0, 0.85),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   GestureDetector(
//                       onTap: () {
//                         _controller.jumpToPage(2);
//                       },
//                       child: const Text("skip")),
//                   SmoothPageIndicator(controller: _controller, count: 3),
//                   //lastpage
//                   controller.onlastpage
//                       ? GestureDetector(
//                           onTap: () {
//                             _controller.nextPage(
//                                 duration: const Duration(milliseconds: 500),
//                                 curve: Curves.easeIn);
//                           },
//                           child: const Text("done"))
//                       : GestureDetector(
//                           onTap: () {
//                             _controller.nextPage(
//                                 duration: const Duration(milliseconds: 500),
//                                 curve: Curves.easeIn);
//                           },
//                           child: const Text("next"))
//                 ],
//               )),
//         ],
//       ),
//     ));
//   }
// }
