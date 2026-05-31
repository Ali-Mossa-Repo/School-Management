// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class Welcome2 extends StatelessWidget {
//   const Welcome2({Key? key}) : super(key: key);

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
//               "images/Thesis-pana.png",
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
//                   "as a parent ",
//                   style: TextStyle(
//                       color: Colors.black,
//                       fontSize: 25,
//                       fontWeight: FontWeight.w500),
//                 ),
//                 const Text(
//                   "you can see your child performance ",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(color: Colors.black, fontSize: 20),
//                 ),
//                 MaterialButton(
//                     onPressed: () {
//                       Get.to(Welcome2());
//                     },
//                     color: Colors.black26,
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: const [
//                         Icon(Icons.arrow_forward, color: Colors.white),
//                         Text(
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
