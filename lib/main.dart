import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const RockPaperScissorsApp());
}

class RockPaperScissorsApp extends StatelessWidget {
  const RockPaperScissorsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rock Paper Scissors',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const GamePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  // Lists for storing game choices
  final List<String> _choices = ['Rock', 'Paper', 'Scissors'];
  final List<IconData> _choiceIcons = [
    Icons.sports_baseball, // Rock alternative
    Icons.description,     // Paper
    Icons.content_cut,     // Scissors
  ];

  // Random number generator
  final Random _random = Random();

  // State variables
  String _userChoice = '';
  String _computerChoice = '';
  String _resultMessage = 'Select an option to start!';
  int _userScore = 0;
  int _computerScore = 0;

  void _playGame(String userSelection) {
    // Generate computer choice programmatically using random method
    int computerIndex = _random.nextInt(3);
    String computerSelection = _choices[computerIndex];

    String result;

    // Conditional logic to determine the winner
    if (userSelection == computerSelection) {
      result = 'Draw';
    } else if ((userSelection == 'Rock' && computerSelection == 'Scissors') ||
        (userSelection == 'Paper' && computerSelection == 'Rock') ||
        (userSelection == 'Scissors' && computerSelection == 'Paper')) {
      result = 'User wins';
      _userScore++;
    } else {
      result = 'Computer wins';
      _computerScore++;
    }

    // Updating UI dynamically
    setState(() {
      _userChoice = userSelection;
      _computerChoice = computerSelection;
      _resultMessage = result;
    });
  }

  void _resetGame() {
    setState(() {
      _userChoice = '';
      _computerChoice = '';
      _resultMessage = 'Select an option to start!';
      _userScore = 0;
      _computerScore = 0;
    });
  }

  Widget _buildChoiceButton(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ElevatedButton.icon(
        onPressed: () => _playGame(_choices[index]),
        icon: Icon(_choiceIcons[index], size: 24),
        label: Text(_choices[index]),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rock Paper Scissors', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetGame,
            tooltip: 'Reset Game',
          )
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Score Board
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text('User', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text('$_userScore', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.deepPurple.shade700)),
                      ],
                    ),
                    const Text('VS', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey)),
                    Column(
                      children: [
                        const Text('Computer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text('$_computerScore', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.deepPurple.shade700)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Choices Display
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              const Text('You Chose', style: TextStyle(fontSize: 16, color: Colors.grey)),
                              const SizedBox(height: 8),
                              Icon(
                                _userChoice.isEmpty ? Icons.help_outline : _choiceIcons[_choices.indexOf(_userChoice)],
                                size: 64,
                                color: Colors.deepPurple,
                              ),
                              const SizedBox(height: 8),
                              Text(_userChoice.isEmpty ? '?' : _userChoice, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                        const Icon(Icons.compare_arrows, size: 40, color: Colors.grey),
                        Expanded(
                          child: Column(
                            children: [
                              const Text('Computer Chose', style: TextStyle(fontSize: 16, color: Colors.grey)),
                              const SizedBox(height: 8),
                              Icon(
                                _computerChoice.isEmpty ? Icons.help_outline : _choiceIcons[_choices.indexOf(_computerChoice)],
                                size: 64,
                                color: Colors.orange,
                              ),
                              const SizedBox(height: 8),
                              Text(_computerChoice.isEmpty ? '?' : _computerChoice, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    // Result Message
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: _resultMessage == 'User wins' ? Colors.green.shade100 :
                        (_resultMessage == 'Computer wins' ? Colors.red.shade100 :
                        (_resultMessage == 'Draw' ? Colors.blue.shade100 : Colors.grey.shade200)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _resultMessage,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: _resultMessage == 'User wins' ? Colors.green.shade800 :
                          (_resultMessage == 'Computer wins' ? Colors.red.shade800 :
                          (_resultMessage == 'Draw' ? Colors.blue.shade800 : Colors.black87)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Action Buttons
              const Text(
                'Make Your Choice',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildChoiceButton(0),
                  _buildChoiceButton(1),
                  _buildChoiceButton(2),
                ],
              ),
              const SizedBox(height: 24),
              // Reset Button
              TextButton.icon(
                onPressed: _resetGame,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Game', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
