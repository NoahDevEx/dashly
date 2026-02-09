import 'package:flutter/material.dart';

class ScreenSizes {
  double height = 0, width = 0;

  double getScreenHeight(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    return height;
  }

  double getScreenWidth(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return width;
  }
}

ScreenSizes screenSize = ScreenSizes();
