import 'package:flutter/material.dart';

// ignore: camel_case_types
class introp1 extends StatelessWidget {
  const introp1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.purpleAccent[100],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              width: double.infinity,
            ),
            Container(
              height: 350,
              child: Image.asset(
                "images/Mathematics-amico.png",
                fit: BoxFit.fitHeight,
              ),
            ),
            Container(
              height: 300,
              width: 300,
              decoration: const BoxDecoration(
                color: Color(0xffba68c8),
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Text(
                    " school managment ",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 25,
                        fontWeight: FontWeight.w500),
                  ),
                  Text(
                    "you can see your exames,       homeworkes, activities, attendance ",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 122,
            )
          ],
        ),
      ),
    );
  }
}
