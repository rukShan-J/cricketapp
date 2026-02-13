import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Ground(),
  ));
}

class Ground extends StatefulWidget {
  const Ground({super.key});

  @override
  State<Ground> createState() => _GroundState();

}

class _GroundState extends State<Ground> {
  int runs = 0;
  int balls = 0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mini Cricket"),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                  Flexible(
                    child: Column(
                      children: [
                      Image.asset(
                        "assets/bat.jpg",
                        fit: BoxFit.contain,
                      ),
                    Text(
                      "Runs",
                      style: TextStyle(fontSize: 20),
                    ),
                    Text(
                      "$runs",
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                  ),
                  ),
                  Flexible(
                    child: Column(
                      children: [
                      Image.asset("assets/ball.jpg",
                      fit: BoxFit.contain, scale: 0.1),
                      Text(
                        "Balls",
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        "$balls",
                        style: TextStyle(fontSize: 20),
                      ),
                      ],
                    ),
                  ),
                  
                Column(),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    balls == 6 ? "" : "Runs",
                    style: TextStyle(fontSize: 20),
                  ),
                )
              ],
            ),
            Row(
              children: [
                balls>0
                ? ElevatedButton(onPressed: (){}, child: Text("Bat"))
                : ElevatedButton(onPressed: (){}, child: Text("Reset"))
              ],
            ),
          ],
        ),
      ),
    );
  }
}



