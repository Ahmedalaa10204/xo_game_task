// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:xo_game_task/constant/colors.dart';

// class GameScreen extends StatefulWidget {
//   const GameScreen({super.key});

//   @override
//   State<GameScreen> createState() => _GameScreenState();
// }

// class _GameScreenState extends State<GameScreen> {
//   bool oTurn = true;
//   String result = "";
//   int oScore = 0;
//   int xScore = 0;
//   int filledBoxes = 0;
//   bool isWinner = false;
//   int attempt = 0;
//   List<int> winningRow = [];
//   List<String> displayXO = [
//     "",
//     "",
//     "",
//     "",
//     "",
//     "",
//     "",
//     "",
//     "",
//   ];

//   static var customFont = GoogleFonts.coiny(
//     textStyle: TextStyle(
//       color: Colors.white,
//       letterSpacing: 3,
//       fontSize: 28,
//     ),
//   );

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: MainColor.primaryColor,
//       body: Padding(
//         padding: EdgeInsets.all(30),
//         child: Column(
//           children: [
//             Expanded(
//               flex: 1,
//               child: Container(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Text(
//                           "player O",
//                           style: customFont,
//                         ),
//                         Text(
//                           oScore.toString(),
//                           style: customFont,
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       width: 20,
//                     ),
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Text(
//                           "player X",
//                           style: customFont,
//                         ),
//                         Text(
//                           xScore.toString(),
//                           style: customFont,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Expanded(
//               flex: 4,
//               child: GridView.builder(
//                 itemCount: 9,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 3,
//                 ),
//                 itemBuilder: (BuildContext context, int index) {
//                   return GestureDetector(
//                     onTap: () {
//                       _tapped(index);
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(15),
//                         border: Border.all(
//                           width: 5,
//                           color: MainColor.primaryColor,
//                         ),
//                         color: winningRow.contains(index)
//                             ? MainColor.lastColor
//                             : MainColor.secondaryColor,
//                       ),
//                       child: Center(
//                         child: Text(
//                           displayXO[index],
//                           style: GoogleFonts.coiny(
//                             textStyle: TextStyle(
//                               fontSize: 65,
//                               color: MainColor.primaryColor,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//             Expanded(
//               flex: 2,
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       result,
//                       style: customFont,
//                     ),
//                     SizedBox(
//                       height: 20,
//                     ),
//                     ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.white,
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 32,
//                           vertical: 16,
//                         ),
//                       ),
//                       onPressed: () {
//                         setState(() {
//                           MainColor.secondaryColor;
//                           _clearBoard();
//                           attempt++;
//                         });
//                       },
//                       child: Text(attempt == 0 ? "new game" : "play again",
//                           style: TextStyle(fontSize: 20, color: Colors.black)),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _tapped(int index) {
//     setState(() {
//       if (oTurn && displayXO[index] == "") {
//         displayXO[index] = "O";
//         filledBoxes++;
//       } else if (!oTurn && displayXO[index] == "") {
//         displayXO[index] = "X";
//         filledBoxes++;
//       }

//       oTurn = !oTurn;
//       _checkWinner();
//     });
//   }

//   void _checkWinner() {
//     if (displayXO[0] == displayXO[1] &&
//         displayXO[0] == displayXO[2] &&
//         displayXO[0] != "") {
//       setState(() {
//         result = "player " + displayXO[0] + " wins!";
//         winningRow.addAll({0, 1, 2});
//         _update(displayXO[0]);
//       });
//     }
//     // el row el tany
//     if (displayXO[3] == displayXO[4] &&
//         displayXO[3] == displayXO[5] &&
//         displayXO[3] != "") {
//       setState(() {
//         result = "player " + displayXO[3] + " wins!";
//         winningRow.addAll({3, 4, 5});
//         _update(displayXO[3]);
//       });
//     }
//     // el row el talat

//     if (displayXO[6] == displayXO[7] &&
//         displayXO[6] == displayXO[8] &&
//         displayXO[6] != "") {
//       setState(() {
//         result = "player " + displayXO[6] + " wins!";
//         winningRow.addAll({6, 7, 8});
//         _update(displayXO[6]);
//       });
//     }
//     // dah awel colum 3ashan la8bat el gabony
//     if (displayXO[0] == displayXO[3] &&
//         displayXO[0] == displayXO[6] &&
//         displayXO[0] != "") {
//       setState(() {
//         result = "player " + displayXO[0] + " wins!";
//         winningRow.addAll({0, 3, 6});
//         _update(displayXO[0]);
//       });
//     }
//     // dah el column el tany
//     if (displayXO[1] == displayXO[4] &&
//         displayXO[1] == displayXO[7] &&
//         displayXO[1] != "") {
//       setState(() {
//         result = "player " + displayXO[1] + " wins!";
//         winningRow.addAll({1, 4, 7});
//         _update(displayXO[1]);
//       });
//     }
//     // dah el column el tlet
//     if (displayXO[2] == displayXO[5] &&
//         displayXO[2] == displayXO[8] &&
//         displayXO[2] != "") {
//       setState(() {
//         result = "player " + displayXO[2] + " wins!";
//         winningRow.addAll({2, 5, 8});
//         _update(displayXO[2]);
//       });
//     }
//     // dah el diagonal
//     if (displayXO[0] == displayXO[4] &&
//         displayXO[0] == displayXO[8] &&
//         displayXO[0] != "") {
//       setState(() {
//         result = "player " + displayXO[0] + " wins!";
//         winningRow.addAll({0, 4, 8});
//         _update(displayXO[0]);
//       });
//     }
//     // dah el diagonal el tany
//     if (displayXO[6] == displayXO[4] &&
//         displayXO[6] == displayXO[2] &&
//         displayXO[6] != "") {
//       setState(() {
//         result = "player " + displayXO[6] + " wins!";
//         winningRow.addAll({6, 4, 2});
//         _update(displayXO[6]);
//       });
//     }

//     if (!isWinner && filledBoxes == 9) {
//       setState(() {
//         result = "Nobody wins!";
//       });
//     }
//   }

//   void _update(String winner) {
//     if (winner == "O") {
//       oScore++;
//     } else if (winner == "X") {
//       xScore++;
//     }
//     isWinner = true;
//   }

//   void _clearBoard() {
//     MainColor.secondaryColor;
//     setState(() {
//       for (int i = 0; i < 9; i++) {
//         displayXO[i] = "";
//       }
//       result = "";
//       isWinner = false;
//       filledBoxes = 0;
//     });
//   }
// }
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////this is the final and correct code
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:xo_game_task/constant/colors.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  bool oTurn = true;
  String result = "";
  int oScore = 0;
  int xScore = 0;
  int filledBoxes = 0;
  bool isWinner = false;
  bool gameStarted = false; // Indicates whether the game has started
  bool gameOver = false; // Indicates whether the game is over
  int attempt = 0;
  List<int> winningRow = [];
  List<String> displayXO = [
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
  ];

  static var customFont = GoogleFonts.coiny(
    textStyle: TextStyle(
      color: Colors.white,
      letterSpacing: 3,
      fontSize: 28,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColor.primaryColor,
      body: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "player O",
                          style: customFont,
                        ),
                        Text(
                          oScore.toString(),
                          style: customFont,
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "player X",
                          style: customFont,
                        ),
                        Text(
                          xScore.toString(),
                          style: customFont,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: GridView.builder(
                itemCount: 9,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {
                      _tapped(index);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          width: 5,
                          color: MainColor.primaryColor,
                        ),
                        color: winningRow.contains(index)
                            ? MainColor.lastColor
                            : MainColor.secondaryColor,
                      ),
                      child: Center(
                        child: Text(
                          displayXO[index],
                          style: GoogleFonts.coiny(
                            textStyle: TextStyle(
                              fontSize: 65,
                              color: MainColor.primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              flex: 2,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      result,
                      style: customFont,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          gameStarted = true;
                          gameOver = false; // Reset the gameOver flag
                          MainColor.secondaryColor;
                          _clearBoard();
                          attempt++;
                        });
                      },
                      child: Text(attempt == 0 ? "new game" : "play again",
                          style: TextStyle(fontSize: 20, color: Colors.black)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _tapped(int index) {
    setState(() {
      if (!gameStarted || gameOver || displayXO[index] != "") return; // Prevent moves if the game hasn't started or is over
      
      if (oTurn) {
        displayXO[index] = "O";
      } else {
        displayXO[index] = "X";
      }
      
      filledBoxes++;
      oTurn = !oTurn;
      _checkWinner();
    });
  }

  void _checkWinner() {
    if (displayXO[0] == displayXO[1] &&
        displayXO[0] == displayXO[2] &&
        displayXO[0] != "") {
      setState(() {
        result = "player " + displayXO[0] + " wins!";
        winningRow.addAll({0, 1, 2});
        _update(displayXO[0]);
        gameOver = true; // Set gameOver flag to true
      });
    }
    // el row el tany
    if (displayXO[3] == displayXO[4] &&
        displayXO[3] == displayXO[5] &&
        displayXO[3] != "") {
      setState(() {
        result = "player " + displayXO[3] + " wins!";
        winningRow.addAll({3, 4, 5});
        _update(displayXO[3]);
        gameOver = true; // Set gameOver flag to true
      });
    }
    // el row el talat

    if (displayXO[6] == displayXO[7] &&
        displayXO[6] == displayXO[8] &&
        displayXO[6] != "") {
      setState(() {
        result = "player " + displayXO[6] + " wins!";
        winningRow.addAll({6, 7, 8});
        _update(displayXO[6]);
        gameOver = true; // Set gameOver flag to true
      });
    }
    // dah awel colum 3ashan la8bat el gabony
    if (displayXO[0] == displayXO[3] &&
        displayXO[0] == displayXO[6] &&
        displayXO[0] != "") {
      setState(() {
        result = "player " + displayXO[0] + " wins!";
        winningRow.addAll({0, 3, 6});
        _update(displayXO[0]);
        gameOver = true; // Set gameOver flag to true
      });
    }
    // dah el column el tany
    if (displayXO[1] == displayXO[4] &&
        displayXO[1] == displayXO[7] &&
        displayXO[1] != "") {
      setState(() {
        result = "player " + displayXO[1] + " wins!";
        winningRow.addAll({1, 4, 7});
        _update(displayXO[1]);
        gameOver = true; // Set gameOver flag to true
      });
    }
    // dah el column el tlet
    if (displayXO[2] == displayXO[5] &&
        displayXO[2] == displayXO[8] &&
        displayXO[2] != "") {
      setState(() {
        result = "player " + displayXO[2] + " wins!";
        winningRow.addAll({2, 5, 8});
        _update(displayXO[2]);
        gameOver = true; // Set gameOver flag to true
      });
    }
    // dah el diagonal
    if (displayXO[0] == displayXO[4] &&
        displayXO[0] == displayXO[8] &&
        displayXO[0] != "") {
      setState(() {
        result = "player " + displayXO[0] + " wins!";
        winningRow.addAll({0, 4, 8});
        _update(displayXO[0]);
        gameOver = true; // Set gameOver flag to true
      });
    }
    // dah el diagonal el tany
    if (displayXO[6] == displayXO[4] &&
        displayXO[6] == displayXO[2] &&
        displayXO[6] != "") {
      setState(() {
        result = "player " + displayXO[6] + " wins!";
        winningRow.addAll({6, 4, 2});
        _update(displayXO[6]);
        gameOver = true; // Set gameOver flag to true
      });
    }

    if (!isWinner && filledBoxes == 9) {
      setState(() {
        result = "Nobody wins!";
        gameOver = true; // Set gameOver flag to true
      });
    }
  }

  void _update(String winner) {
    if (winner == "O") {
      oScore++;
    } else if (winner == "X") {
      xScore++;
    }
    isWinner = true;
  }

  void _clearBoard() {
    MainColor.secondaryColor;
    setState(() {
      for (int i = 0; i < 9; i++) {
        displayXO[i] = "";
      }
      result = "";
      isWinner = false;
      filledBoxes = 0;
      winningRow.clear();
    });
  }
}
