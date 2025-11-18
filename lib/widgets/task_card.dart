import 'package:flutter/material.dart';
import 'package:flutter_app/models/constants.dart';
import 'package:flutter_app/models/data_model.dart';
import 'package:flutter_app/models/helpers.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.data, });
final DataModel data;
  @override
  Widget build(BuildContext context) {
    bool isDark = HelperFunctions.isDark(context);
    return Stack(
      children: [
        Card(
          color: Colors.white,
          elevation: 5,
          clipBehavior: Clip.antiAlias,
          child: Container(
            height: HelperFunctions.screenHeight(context) * 0.19,
            width: double.infinity,
            decoration: BoxDecoration(
              color: isDark ? UPConstants.dark : UPConstants.light,
              borderRadius: BorderRadius.circular(UPConstants.borderRadiusLg),
              // boxShadow:
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 5),
                  Text(
                    data.title1
                   ,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),

                  Text(
                    data.title2,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    data.name,
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                  ),
                  const SizedBox(height: 5),
                  Flexible(
                    child: Text(
                      data.description,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        Positioned(
          top: 3.0,
          right: 3.0,

          child: SizedBox(
            width: 55,
            height: 55,
            child: Stack(
              children: [
                SizedBox(
                  width: 55,
                  height: 55,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.purple.withValues(alpha: 0.2),
                    ),
                    child: CircularProgressIndicator(
                      value: 0.2,
                      backgroundColor: Colors.black,
                      strokeWidth: 6.0,
                      strokeCap: StrokeCap.round,
                      color: Colors.purple,
                    ),
                  ),
                ),
                Center(
                  child: Icon(
                    data.icon,
                    color: isDark ? UPConstants.light : UPConstants.dark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
