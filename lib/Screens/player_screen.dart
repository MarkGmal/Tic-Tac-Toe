import 'package:flutter/material.dart';
import 'package:x_o/Commen/app_colors.dart';

import '../Commen/game_button.dart';

class PlayerScreen extends StatefulWidget {
  PlayerScreen({super.key});
  static const String routeName = "playerScreen";

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  List<String> boardState = List.filled(9, "x");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBlueColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(44),
                ),
                padding: EdgeInsets.all(19),
                child: Text(
                  "00.05",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w400),
                ),
              ),
              Text(
                "Player 1’s Turn",
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppColors.whiteColor,
                ),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    double height = constraints.maxHeight;
                    return ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(44),
                      child: Container(
                        color: AppColors.blackColor,
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisExtent: height / 3,
                                mainAxisSpacing: 2,
                                crossAxisSpacing: 2,
                              ),
                          itemBuilder: (context, index) =>
                          GameButton(symbol: boardState[index],),
                          //     Container(
                          //   color: AppColors.whiteColor,
                          //   child: BoardTile(symbol: choice[index]),
                          // ),
                          itemCount: 9,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
