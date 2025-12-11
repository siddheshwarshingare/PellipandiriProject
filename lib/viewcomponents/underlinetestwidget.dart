import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pellipandiri/constants/appconstants.dart';
Widget underLineText(
  BuildContext context,
  String titleString,
) {
  return Container(
    margin: const EdgeInsets.all(
      4.0,
    ),
    padding: const EdgeInsets.only(
      bottom: 2, // space between underline and text
    ),
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(
          color: appThemeMerunColor, // Text colour here
          width: 1.0, // Underline width
        ),
      ),
    ),
    child: Text(
      titleString,
      textAlign: TextAlign.center,
      style: MediaQuery.sizeOf(context).width <= 480
          ? Theme.of(context).textTheme.titleLarge?.copyWith(
                color: appThemeMerunColor,
                // decoration: TextDecoration.underline,
                fontWeight: FontWeight.bold,
                // decorationThickness: 2.0,
              )
          : Theme.of(context).textTheme.titleLarge?.copyWith(
              color: appThemeMerunColor,
              fontWeight: FontWeight.bold,
              fontSize: 29),
    ),
  );
}

Widget underLineTextt(
  BuildContext context,
  String titleString, {
  Color underlineColor = Colors.black, // New parameter with default value
  Color? textColor, // Optional text color
}) {
  return Container(
    margin: const EdgeInsets.all(4.0),
    padding: const EdgeInsets.only(
      bottom: 2, // space between underline and text
    ),
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(
          color: underlineColor, // Use parameter here
          width: 1.0,
        ),
      ),
    ),
    child: Text(
      titleString,
      style: MediaQuery.sizeOf(context).width <= 480
          ? GoogleFonts.poppins(
              color: textColor ?? Colors.black, // Use textColor if provided
              fontSize: 12.0,
              fontWeight: FontWeight.normal,
            )
          : Theme.of(context).textTheme.titleLarge?.copyWith(
                color: textColor ?? appThemeMerunColor,
                fontWeight: FontWeight.bold,
                fontSize: 29,
              ),
    ),
  );
}

Widget underLineTextWithCustomColor(
  BuildContext context,
  String titleString,
  Color textColor,
  Color underLineColor,
) {
  return Container(
    margin: const EdgeInsets.all(
      4.0,
    ),
    padding: const EdgeInsets.only(
      bottom: 2, // space between underline and text
    ),
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(
          color: underLineColor,
          width: 1.0, // Underline width
        ),
      ),
    ),
    child: Text(
      titleString,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: textColor,
            // decoration: TextDecoration.underline,
            fontWeight: FontWeight.bold,
            // decorationThickness: 2.0,
          ),
    ),
  );
}
