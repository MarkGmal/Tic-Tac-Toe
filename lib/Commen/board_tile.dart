import 'package:flutter/material.dart';

class BoardTile extends StatelessWidget {
  String symbol;
   BoardTile({super.key, required this.symbol});

  @override
  Widget build(BuildContext context) {
    return
      symbol.isEmpty?Container():
      Expanded(child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Image.asset( "assets/$symbol.png"),
      ));
  }
}
