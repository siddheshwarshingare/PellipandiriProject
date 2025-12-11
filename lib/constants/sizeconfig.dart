import 'package:flutter/material.dart';

class SizeConfig {
  static double screenWidth = 0;
  static double screenHeight = 0;
  static double blockSizeHorizontal = 0;
  static double blockSizeVertical = 0;

  static void init(BuildContext context) {
    // This media query data contains information about the size and orientation of the screen, as well as other 
    //properties such as padding and text scaling factors. 
    final mediaQueryData = MediaQuery.of(context);
    screenWidth = mediaQueryData.size.width;
    screenHeight = mediaQueryData.size.height;
    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;
  }

  static double getProportionalHeight(double inputHeight) {
    return (inputHeight / 812.0) * screenHeight;
  }

  static double getProportionalWidth(double inputWidth) {
    return (inputWidth / 375.0) * screenWidth;
  }
}

/**
 * (inputHeight / 812.0): This part of the formula normalizes the inputHeight to a relative scale based on a reference
 *  height. The value 812.0 is a reference height that corresponds to a standard screen height (typically the height of
 *  an iPhone X or similar devices). By dividing inputHeight by 812.0, you get a ratio that represents the proportion of
 *  the height you are working with relative to this standard height.
 */