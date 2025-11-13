import 'package:flutter/material.dart';

void main() {
  runApp(TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tic Tac Toe',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

// Home Page
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _player1Controller = TextEditingController();
  final _player2Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tic Tac Toe')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Enter Player Names',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            TextField(
              controller: _player1Controller,
              decoration: InputDecoration(
                  labelText: 'Player 1 (X)', border: OutlineInputBorder()),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _player2Controller,
              decoration: InputDecoration(
                  labelText: 'Player 2 (O)', border: OutlineInputBorder()),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                String p1 = _player1Controller.text.isEmpty
                    ? 'Player 1'
                    : _player1Controller.text;
                String p2 = _player2Controller.text.isEmpty
                    ? 'Player 2'
                    : _player2Controller.text;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => GamePage(player1: p1, player2: p2)),
                );
              },
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                child: Text('Start Game', style: TextStyle(fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Game Page
class GamePage extends StatefulWidget {
  final String player1;
  final String player2;

  GamePage({required this.player1, required this.player2});

  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  List<String> board = List.filled(9, '');
  String currentPlayer = 'X';
  String result = '';
  List<int> winningLine = [];

  void _switchPlayer() {
    setState(() {
      currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
    });
  }

  void _resetBoard() {
    setState(() {
      board = List.filled(9, '');
      currentPlayer = 'X';
      result = '';
      winningLine = [];
    });
  }

  void _makeMove(int index) {
    if (board[index] == '' && result == '') {
      setState(() {
        board[index] = currentPlayer;
        if (_checkWinner(currentPlayer)) {
          result =
              '${currentPlayer == 'X' ? widget.player1 : widget.player2} wins!';
        } else if (!board.contains('')) {
          result = 'Draw!';
        } else {
          _switchPlayer();
        }
      });
    }
  }

  bool _checkWinner(String player) {
    List<List<int>> winningPositions = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var pos in winningPositions) {
      if (board[pos[0]] == player &&
          board[pos[1]] == player &&
          board[pos[2]] == player) {
        winningLine = pos;
        return true;
      }
    }
    winningLine = [];
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double gridSize =
        size.width < size.height ? size.width * 0.7 : size.height * 0.5;

    String currentPlayerName =
        currentPlayer == 'X' ? widget.player1 : widget.player2;

    return Scaffold(
      appBar: AppBar(title: Text('Tic Tac Toe')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$currentPlayerName\'s Turn ($currentPlayer)',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              Container(
                width: gridSize,
                height: gridSize,
                padding: EdgeInsets.all(10),
                child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    bool isWinningCell = winningLine.contains(index);
                    bool isEmpty = board[index] == '';
                    return GestureDetector(
                      onTap: () => _makeMove(index),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.blue),
                          color: isWinningCell
                              ? Colors.greenAccent
                              : Colors.blue[50],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Faded hint for current player
                              if (isEmpty)
                                Text(
                                  currentPlayer,
                                  style: TextStyle(
                                      fontSize: gridSize / 7,
                                      color: Colors.grey.withOpacity(0.3),
                                      fontWeight: FontWeight.bold),
                                ),
                              // Actual symbol when filled
                              Text(
                                board[index],
                                style: TextStyle(
                                    fontSize: gridSize / 6,
                                    fontWeight: FontWeight.bold,
                                    color: board[index] == 'X'
                                        ? Colors.red
                                        : Colors.black),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Text(result,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _resetBoard,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: Text('Reset', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
