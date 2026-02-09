import 'package:flutter/material.dart';

Color black = Colors.black;
Color white = Colors.white;
Color accent = Color(0xFF2563EB);
Color ringOneColor = Colors.purple;
Color ringTwoColor = Colors.purpleAccent;
Color ringThreeColor = const Color.fromARGB(255, 219, 150, 231);
LinearGradient loginGradient = LinearGradient(
  colors: [ringOneColor, ringTwoColor],
  begin: AlignmentGeometry.topRight,
  end: AlignmentGeometry.bottomLeft,
);
