import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rock Paper Scissors',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // List of possible game choices
  final List<String> choices = ['Rock', 'Paper', 'Scissors'];

  // Emoji representation for each choice
  final Map<String, String> choiceEmoji = {
    'Rock': '🪨',
    'Paper': '📄',
    'Scissors': '✂️',
  };

  String userChoice = '';
  String computerChoice = '';
  String resultMessage = '';
  int playerScore = 0;
  int computerScore = 0;

  // Random number generator
  final Random _random = Random();

  // Determine the winner using conditional logic
  String determineWinner(String user, String computer) {
    if (user == computer) {
      return 'Draw! 🤝';
    } else if ((user == 'Rock' && computer == 'Scissors') ||
        (user == 'Paper' && computer == 'Rock') ||
        (user == 'Scissors' && computer == 'Paper')) {
      return 'You Win! 🎉';
    } else {
      return 'Computer Wins! 🤖';
    }
  }

  // Handle user selection
  void onChoiceSelected(String selected) {
    // Generate computer's choice using random index
    String compChoice = choices[_random.nextInt(choices.length)];
    String result = determineWinner(selected, compChoice);

    setState(() {
      userChoice = selected;
      computerChoice = compChoice;
      resultMessage = result;

      if (result.contains('You Win')) {
        playerScore++;
      } else if (result.contains('Computer Wins')) {
        computerScore++;
      }
    });
  }

  // Reset the game
  void resetGame() {
    setState(() {
      userChoice = '';
      computerChoice = '';
      resultMessage = '';
      playerScore = 0;
      computerScore = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16213E),
        title: const Text(
          'Rock Paper Scissors',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 16),

              // Score Board
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                decoration: BoxDecoration(
                  color: const Color(0xFF16213E),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.deepPurpleAccent, width: 1.5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildScoreColumn('You', playerScore, Colors.greenAccent),
                    const Text(
                      'VS',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    _buildScoreColumn('Computer', computerScore, Colors.redAccent),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Choice Display
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildChoiceDisplay(
                    'Your Choice',
                    userChoice.isEmpty ? '❓' : choiceEmoji[userChoice]!,
                    Colors.greenAccent,
                  ),
                  _buildChoiceDisplay(
                    'Computer',
                    computerChoice.isEmpty ? '❓' : choiceEmoji[computerChoice]!,
                    Colors.redAccent,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Result Message
              Container(
                height: 60,
                alignment: Alignment.center,
                child: Text(
                  resultMessage.isEmpty ? 'Make your choice!' : resultMessage,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: resultMessage.contains('You Win')
                        ? Colors.greenAccent
                        : resultMessage.contains('Computer')
                        ? Colors.redAccent
                        : Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Selection Buttons
              const Text(
                'Choose your move:',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: choices.map((choice) {
                  return _buildChoiceButton(choice);
                }).toList(),
              ),

              const SizedBox(height: 40),

              // Reset Button
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: resetGame,
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  label: const Text(
                    'Reset Game',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreColumn(String label, int score, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 6),
        Text(
          '$score',
          style: TextStyle(
            color: color,
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildChoiceDisplay(String label, String emoji, Color borderColor) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
        const SizedBox(height: 8),
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: const Color(0xFF16213E),
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: borderColor, width: 2),
          ),
          alignment: Alignment.center,
          child: Text(
            emoji,
            style: const TextStyle(fontSize: 40),
          ),
        ),
      ],
    );
  }

  Widget _buildChoiceButton(String choice) {
    bool isSelected = userChoice == choice;
    return GestureDetector(
      onTap: () => onChoiceSelected(choice),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 95,
        height: 95,
        decoration: BoxDecoration(
          color: isSelected ? Colors.deepPurple : const Color(0xFF16213E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.deepPurpleAccent : Colors.white24,
            width: 2,
          ),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: Colors.deepPurple.withOpacity(0.5),
              blurRadius: 12,
              spreadRadius: 2,
            )
          ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              choiceEmoji[choice]!,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: 4),
            Text(
              choice,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}