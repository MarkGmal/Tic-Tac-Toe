import 'package:flutter/material.dart';
import 'package:x_o/Commen/app_colors.dart';

class GameButton extends StatelessWidget {
  GameButton({super.key, required this.symbol});
  String symbol;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.whiteColor,
      child: symbol.isEmpty
          ? Container()
          : Padding(
              padding: const EdgeInsets.all(15.0),
              child: Image.asset("assets/$symbol.png"),
            ),
    );
  }
}
