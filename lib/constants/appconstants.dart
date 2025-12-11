import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

const kTextColor = Color(0xFF2A4BA0);
const kTextLightColor = Color(0xFFACACAC);

const kDefaultPadding = 16.0;

HexColor kBgColor = HexColor('e7ded7');
HexColor kGreyColor = HexColor('dcdde2');
HexColor kSmProductBgColor = HexColor('f9f9f9');

Map<int, Color> color = {
  50: const Color.fromRGBO(136, 14, 79, .1),
  100: const Color.fromRGBO(136, 14, 79, .2),
  200: const Color.fromRGBO(136, 14, 79, .3),
  300: const Color.fromRGBO(136, 14, 79, .4),
  400: const Color.fromRGBO(136, 14, 79, .5),
  500: const Color.fromRGBO(136, 14, 79, .6),
  600: const Color.fromRGBO(136, 14, 79, .7),
  700: const Color.fromRGBO(136, 14, 79, .8),
  800: const Color.fromRGBO(136, 14, 79, .9),
  900: const Color.fromRGBO(136, 14, 79, 1),
};

//#1D9200
MaterialColor appThemeMerunColor = MaterialColor(0xFF900C3D, color);
//7498f2
MaterialColor appThemeYellowBgColor = MaterialColor(0xFFFFC71D, color);
