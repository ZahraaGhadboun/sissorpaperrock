import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Game());
  }
}

class Game extends StatefulWidget {
  const Game({super.key});
  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
  int yourScore = 0;
  int computerScore = 0;
  List<String> options = ['rock', 'paper', 'scissors'];
  String yourChoice = '';
  String computerChoice = '';
  String result = '';

  void playGame(String choice) {
    yourChoice = choice;
    options.shuffle();
    computerChoice = options.first;
    if (yourChoice == computerChoice) {
      result = 'It is a Tie';
    } else if ((yourChoice == 'rock' && computerChoice == 'scissors') ||
        (yourChoice == 'paper' && computerChoice == 'rock') ||
        (yourChoice == 'scissors' && computerChoice == 'paper')) {
      result = 'You win';
      yourScore++;
    } else {
      result = 'you lose';
      computerScore++;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color.fromARGB(255, 0, 174, 255),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Let\s Play Rock Paper Scissors!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 70),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "You:",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  yourChoice == 'rock'
                      ? Icon(
                        Icons.sports_mma,
                        size: 30,
                        color: const Color.fromARGB(255, 28, 124, 148),
                      )
                      : yourChoice == 'paper'
                      ? Icon(
                        Icons.front_hand_rounded,
                        size: 30,
                        color: const Color.fromARGB(255, 255, 0, 0),
                      )
                      : yourChoice == 'scissors'
                      ? Icon(
                        Icons.content_cut,
                        size: 30,
                        color: const Color.fromARGB(255, 33, 149, 10),
                      )
                      : Icon(
                        Icons.question_mark,
                        size: 30,
                        color: const Color.fromARGB(255, 255, 0, 0),
                      ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Computer:",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  computerChoice == 'rock'
                      ? Icon(Icons.sports_mma, size: 30, color: Colors.green)
                      : computerChoice == 'paper'
                      ? Icon(
                        Icons.front_hand_rounded,
                        size: 30,
                        color: Colors.green,
                      )
                      : computerChoice == 'scissors'
                      ? Icon(Icons.content_cut, size: 30, color: Colors.green)
                      : Icon(Icons.question_mark, size: 30, color: Colors.red),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        playGame("rock");
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    child: Image.asset(
                      'assets/images/rock.png',
                      width: 60,
                      height: 40,
                    ),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        playGame("paper");
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    child: Image.asset(
                      'assets/images/paper.png',
                      width: 60,
                      height: 40,
                    ),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        playGame("scissors");
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    child: Image.asset(
                      'assets/images/scissorss.png',
                      width: 60,
                      height: 40,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "$result",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 5),
                  result == 'You win'
                      ? Icon(
                        Icons.sentiment_very_satisfied,
                        size: 25,
                        color: const Color.fromARGB(255, 0, 0, 0),
                      )
                      : result == 'you lose'
                      ? Icon(Icons.mood_bad, size: 25, color: const Color.fromARGB(255, 0, 0, 0))
                      : result == 'It is a Tie'
                      ? Icon(
                        Icons.sentiment_neutral,
                        size: 25,
                        color: const Color.fromARGB(255, 0, 0, 0),
                      )
                      : SizedBox(width: 1),
                ],
              ),

              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Your score: $yourScore",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 40),
                  Text(
                    "Computer score: $computerScore",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              OutlinedButton(
                onPressed: () {
                  setState(() {
                    yourScore = 0;
                    computerScore = 0;
                    result = '';
                    yourChoice = '';
                    computerChoice = '';
                  });
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide.none,
                  shape: CircleBorder(),
                  padding: EdgeInsets.all(0),
                ),
                child: Icon(Icons.refresh, size: 35, color: const Color.fromARGB(255, 255, 17, 0)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}