import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumGen extends StatefulWidget {
  const NumGen({super.key});

  @override
  State<NumGen> createState() => _NumGenState();
}

class _NumGenState extends State<NumGen> {
  int number = 0;

  void generateNumber() {
    setState(() {
      number = Random().nextInt(100) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      appBar: AppBar(
        title: const Text("NumGen"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: GestureDetector(
          onTap: generateNumber,
          child: Container(
            width: 200,
            height: 200,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(3, 3),
                ),
              ],
            ),
            child: Text(
              number == 0 ? 'Tap Me!' : '$number',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
