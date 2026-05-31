// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:progetx/view/test/welcome1.dart';
// //import 'welcome2.dart';
// //import 'package:get/get.dart';

// class Welcome extends StatelessWidget {
//   const Welcome({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           Container(
//             height: 385,
//             child: Image.asset(
//               "images/End of school-pana.png",
//               fit: BoxFit.fitHeight,
//             ),
//           ),
//           //Image.asset("images/"),
//           Container(
//             height: 387,
//             width: double.infinity,
//             decoration: const BoxDecoration(
//                 color: Color(0xfff3613a),
//                 borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(15),
//                     topRight: Radius.circular(15))),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 const Text(
//                   "your school managment ",
//                   style: TextStyle(
//                       color: Colors.black,
//                       fontSize: 25,
//                       fontWeight: FontWeight.w500),
//                 ),
//                 const Text(
//                   "you can see your exames,       homeworkes, activities, attendance ",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(color: Colors.black, fontSize: 20),
//                 ),
//                 MaterialButton(
//                     onPressed: () {
//                       Get.to(welcome1());
//                     },
//                     color: Colors.black26,
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(Icons.arrow_forward, color: Colors.white),
//                         const Text(
//                           "Next",
//                           style: TextStyle(color: Colors.white, fontSize: 20),
//                         ),
//                       ],
//                     ))
//               ],
//             ),
//           )
//         ],
//       ),
//     ));
//   }
// }
