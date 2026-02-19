import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(home: Ground()));
}

class Ground extends StatefulWidget {
  const Ground({super.key});

  @override
  State<Ground> createState() => _GroundState();
}

class _GroundState extends State<Ground> {
  int runs = 0;
  int balls = 6;
  String run_text = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        title: Text(
          "Mini Cricket",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
      ),

      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Row(
              // mainAxisAlignment: MainAxisAlignment.spaceAround,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                Flexible(
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/bat.jpg",
                        fit: BoxFit.contain,
                        height: 145,
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Runs",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                      Text(
                        "$runs",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                Flexible(
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/ball.jpg",
                        fit: BoxFit.contain,
                        // scale: 0.1,
                        height: 145,
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Balls",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                      Text(
                        "$balls",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    // balls == 6 ? "" : "0 Runs",
                    run_text,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                balls > 0

                    ? ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 7, 94, 165),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            Random random = Random();
                            // int run = (random.nextInt(6) + 1);
                            // print(run);
                            // if (run != 5) {
                            //   runs += run;
                            //   balls -= 1;
                            //   run_text = run.toString() + " Runs";
                            // } else {
                            //   runs += 0;
                            //   balls -= 1;
                            //   run_text = "No Runs";
                            // }
                            int run = random.nextInt(7); // 0 - 6
                            if (run == 0) {
                              run_text = "No Runs";
                            } else {
                              runs += run;
                              run_text = "$run Runs";
                            }

                            balls--;
                          });
                        },
                        child: Text(
                          "Bat",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                      
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            balls = 6;
                            runs = 0;
                            run_text = "";
                          });
                        },
                        child: Text(
                          "Restart",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

              ],
            ),

          ],
        ),
      ),
    );
  }
}
