import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumGen extends StatefulWidget {
  const NumGen({super.key});

  @override
  State<NumGen> createState() => _NumGenState();
}

class _NumGenState extends State<NumGen> {
  int number1 = 0;
  int number2 = 0;
  int score = 0;
  int attempts = 0;

  bool gameOver = false;

  void generateNumbers() {
    number1 = Random().nextInt(100) + 1;
    number2 = Random().nextInt(100) + 1;
  }

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  void checkAnswer(int selectedBox) {
    if (gameOver) {
      return;
    }
    bool correct = false;
    if (selectedBox == 1 && number1 >= number2) {
      correct = true;
    } else if (selectedBox == 2 && number2 >= number1) {
      correct = true;
    }
    setState(() {
      if (correct) {
        score++;
      }
      attempts++;
      if (attempts >= 10) {
        gameOver = true;
      } else {
        generateNumbers();
      }
    });
  }

  void restartGame() {
    setState(() {
      score = 0;
      attempts = 0;
      gameOver = false;
      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(title: const Text('NumGen'), centerTitle: true),
      body: Center(
        child: gameOver
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    score > 5 ? 'YOU WIN!' : 'YOU LOSE!',
                    style: const TextStyle(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Your Score: $score / 10',
                    style: const TextStyle(fontSize: 25, color: Colors.white),
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    onPressed: restartGame,
                    child: const Text('Restart Game'),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Choose the highest number!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'Attempt ${attempts + 1} of 10',
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => checkAnswer(1),
                        child: Container(
                          width: 130,
                          height: 130,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            '$number1',
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: () => checkAnswer(2),
                        child: Container(
                          width: 130,
                          height: 130,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            '$number2',
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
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
