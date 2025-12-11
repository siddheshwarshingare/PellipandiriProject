import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';

Widget formSectionTitle(
  String title,
  BuildContext context,
) {
  return Center(
    child: Container(
      padding: const EdgeInsets.all(
        8.0,
      ),
      decoration: BoxDecoration(
        color: appThemeYellowBgColor,
        borderRadius: const BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      width: MediaQuery.of(context).size.width * 0.85,
      child: Center(
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    ),
  );
}



Widget eventformSectionTitle(
  String title,
  BuildContext context,
  double width
) {
  return Center(
    child: Container(
      padding: const EdgeInsets.all(
        8.0,
      ),
      decoration: BoxDecoration(
        color: appThemeMerunColor,
        borderRadius: const BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      width: MediaQuery.of(context).size.width * width,
      child: Center(
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    ),
  );
}
Widget formSubSectionTitle(
  String title,
  BuildContext context,
) {
  return Center(
    child: Container(
      padding: const EdgeInsets.symmetric(
        vertical: 6.0,
        horizontal: 6.0,
      ),
      decoration: BoxDecoration(
        color: HexColor('A4C639'),
        borderRadius: const BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      width: MediaQuery.of(context).size.width * 0.8,
      child: Center(
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    ),
  );
}
