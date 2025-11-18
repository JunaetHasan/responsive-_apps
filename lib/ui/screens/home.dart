import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_app/models/constants.dart';
import 'package:flutter_app/models/helpers.dart';
import 'package:flutter_app/widgets/score_cart.dart';
import 'package:flutter_app/widgets/task_card.dart';

import '../../widgets/home_app_bar.dart';
import '../../widgets/home_emoji.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDark(context);
    return Scaffold(
      body:  Stack(
        children: [
          Container(
            color: isDark ? UPConstants.dark : UPConstants.light,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  HomeAppBar(),

                  ScoreCart(),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      SizedBox(width: 50),
                      HomeEmoji(emoje: '🤮'),
                      HomeEmoji(emoje: '😊'),
                      HomeEmoji(emoje: '🤩'),
                      HomeEmoji(emoje: '😅'),
                      HomeEmoji(emoje: '😭'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  GridView.builder(
                    padding: EdgeInsets.all(0),
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 10,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: UPConstants.spaceBtwItems,
                      mainAxisSpacing: UPConstants.spaceBtwItems,
                      mainAxisExtent:
                          HelperFunctions.screenHeight(context) * 0.19,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      return TaskCard(data: UPConstants.data[index]);
                    },
                  ),
                ],
              ),
            ),
          ),
      Positioned(
        bottom: 0,
        left: UPConstants.screenPadding,
        right: UPConstants.screenPadding,
        child: SafeArea(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(1000),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black12.withValues(
                    alpha: HelperFunctions.isDark(context) ? 0.2 : 0.4,
                  ),
                ),
                child: BottomNavigationBar(
                  backgroundColor: Colors.transparent,
                  elevation: 20,
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: Colors.yellow,
                  unselectedItemColor: Colors.white,

                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.dashboard),
                      label: 'Menu',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person),
                      label: 'Profile',
                    ),
                  ],
                ),
              ),
            ),
          ),
        )
      ),
      ]
      ),
    );
  }
}
