import 'package:flutter/material.dart';
import 'package:flutter_app/models/constants.dart';
import 'package:flutter_app/widgets/box_shadow_score.dart';

class ScoreCart extends StatelessWidget {
  const ScoreCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        height: UPConstants.scoreCardSize,
        decoration: BoxDecoration(
          color: UPConstants.primaryColor,
          borderRadius: BorderRadius.circular(UPConstants.borderRadiusLg),
          boxShadow: BoxShadowScore.scoreShadow,
        ),

        padding: EdgeInsets.symmetric(
          horizontal: UPConstants.lg,
          vertical: UPConstants.lg,
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Daily Score',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  Row(children: [Text('4/7'), Text('task completed')]),
                ],
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: SizedBox(
                  width: UPConstants.homeCircularIndicator,
                  height: UPConstants.homeCircularIndicator,
                  child: Stack(
                    children: [
                      SizedBox(
                        width: UPConstants.homeCircularIndicator,
                        height: UPConstants.homeCircularIndicator,
                        child: CircularProgressIndicator(
                          value: 0.9,
                          color: Colors.black,
                          strokeWidth: 14.0,
                          backgroundColor: Colors.black12,
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Center(
                        child: Text(
                          '90%',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
