import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const ChessBoard(),
    );
  }
}

class ChessBoard extends StatelessWidget {
  const new({super.key});

  Color getColor(int outerIndex, int innerIndex) {
    bool oddRow = outerIndex % 2 != 0;
    bool isBlackBox =
        (oddRow && innerIndex % 2 == 0) || (!oddRow && innerIndex % 2 != 0);
    return isBlackBox ? Colors.black : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          for (int o = 1; o <= 8; o++)
            Expanded(
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  for (int i = 1; i <= 8; i++)
                    Expanded(child: Container(color: getColor(o, i))),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
