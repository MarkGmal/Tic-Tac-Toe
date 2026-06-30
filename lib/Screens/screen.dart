import 'package:flutter/material.dart';
import 'package:x_o/Commen/app_colors.dart';
import 'package:x_o/Screens/player_screen.dart';

class Screen extends StatelessWidget {
  const Screen({super.key});
  static const String  routeName = "screen";

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/bg.png"),
          fit: BoxFit.fill,
        ),
      ),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentColor,
          body: Column(
            children: [
              Expanded(
                flex: 3,
                child: Center(
                  child: Text(
                    "Tix-Tac-Toe",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w600,
                      color: AppColors.whiteColor,
                    ),
                  ),
                ),
              ),
              Text(
                "Pick who goes first?",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                  color: AppColors.whiteColor,
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, PlayerScreen.routeName);
                      },
                      child: Container(
                        margin: EdgeInsets.all(16),
                        padding: EdgeInsets.all(39),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          color: AppColors.whiteColor,
                        ),
                        child: Image.asset("assets/x.png"),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, PlayerScreen.routeName);
                      },
                    child: Container(
                      margin: EdgeInsets.all(16),
                        padding: EdgeInsets.all(39),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          color: AppColors.whiteColor,
                        ),
                        child: Image.asset("assets/o.png"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  } 
}
