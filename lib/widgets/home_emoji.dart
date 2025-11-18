import 'package:flutter/material.dart';

class HomeEmoji extends StatelessWidget {
  const HomeEmoji({super.key, required this.emoje});
  final String emoje;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      height: 40,
      width: 40,
      decoration: BoxDecoration(color: Colors.white,
      borderRadius: BorderRadius.circular(5)
      ),
      child: Center(child: Text(emoje, style: TextStyle(fontSize: 25))),
    );
  }
}
