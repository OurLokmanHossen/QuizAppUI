import 'package:flutter/material.dart';
import 'package:quiz_app/pages/quiz_page.dart';

class Continuing extends StatefulWidget {
  const Continuing({super.key});

  @override
  State<Continuing> createState() => _ContinuingState();
}

class _ContinuingState extends State<Continuing> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(top: 50.0, left: 20),
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [
          Color(0xff348ef2),
          Color(0xff4183f1),
          Color(0xff5177ee)
        ], begin: Alignment.topLeft, end: Alignment.bottomLeft)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.white60),
                    borderRadius: BorderRadius.circular(20)),
                child: const Icon(
                  Icons.close,
                  color: Colors.white,
                ),
              ),
            ),
            Image.asset('images/air.png'),
            const Text(
              "Level 2",
              style: TextStyle(
                color: Color.fromARGB(224, 255, 255, 255),
                fontSize: 24.0,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Text(
              "Advanturer",
              style: TextStyle(
                color: Color.fromARGB(224, 255, 255, 255),
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            const Padding(
              padding: EdgeInsets.only(right: 20.0),
              child: Text(
                "Do you feel confident? Here you'll challenge one of our most difficult level questions!",
                style: TextStyle(
                  color: Color.fromARGB(224, 255, 255, 255),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(
              height: 60,
            ),
            Container(
              margin: const EdgeInsets.only(right: 20),
              child: Material(
                elevation: 4.0,
                borderRadius: BorderRadius.circular(10),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => const QuizPage()));
                  },
                  child: Container(
                      height: 50,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)),
                      child: const Center(
                        child: Text(
                          'Continue',
                          style: TextStyle(
                              color: Color(0xff5177ee),
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                      )),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
