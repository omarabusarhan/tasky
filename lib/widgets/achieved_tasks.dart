import 'dart:math';
import 'package:flutter/material.dart';
import '../core/theme/theme_controller.dart';
class AchievedTasks extends StatelessWidget {
  const AchievedTasks(
      {super.key,required this.totalTssks,required this.totaldoneTssks, required this.precent});
final int totalTssks;
  final int totaldoneTssks;
  final double precent;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // height: 72,
      decoration: BoxDecoration(
        color:Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        border:themeController.isDark()
            ? Border.all(color: Colors.transparent):Border.all(color: Color(0xffD1DAD6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Achieved Tasks",
                  style: Theme.of(context).textTheme.titleMedium
                ),
                SizedBox(height: 2),
                Text(
                  "${totaldoneTssks} Out of ${totalTssks} Done",
                    style: Theme.of(context).textTheme.titleSmall
                ),
              ],
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                Transform.rotate(
                  // i can use RotatedBox
                  angle: -pi / 2,
                  child: SizedBox(
                    height: 48,
                    width: 48,
                    child: CircularProgressIndicator(
                      value: precent,
                      backgroundColor: Color(0xff6D6D6D),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xff15B86C),
                      ),
                      strokeWidth: 4,
                    ),
                  ),
                ),

                //todo: make the value not const
                Text(
                  "${(precent * 100).toInt()}%",
                  style:Theme.of(context).textTheme.titleMedium

                  // TextStyle(
                  //   fontSize: 14,
                  //   color: Color(0xffFFFCFC),
                  //   fontWeight: FontWeight.w500,
                  // ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
