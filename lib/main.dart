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
          children: [
            Row(
              children: [
                Column(
                  children: [
                    Image.asset("assets/bat.jpg"),
                  ],
                ),
                Column(),
                Column(),
              ],
            ),
            Row(),
            Row(),
          ],
        ),
      ),
    );
  }
}



