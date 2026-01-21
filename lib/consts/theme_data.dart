import 'package:flutter/material.dart';
import 'package:skriptarnica/consts/app_colours.dart';

class Styles{
  static ThemeData themeData(
    {required bool isDarkTheme, required BuildContext context})
  {
    return ThemeData(
      scaffoldBackgroundColor: isDarkTheme
        ? AppColours.darkScaffordColour
        : AppColours.lightScaffoldColour,
      cardColor: isDarkTheme ? Colors.grey[800] : AppColours.lightCardColour,
      brightness: isDarkTheme ? Brightness.dark : Brightness.light,
      appBarTheme: AppBarTheme(
        iconTheme: IconThemeData(
          color: isDarkTheme? Colors.black :Colors.white
        ),
        backgroundColor: isDarkTheme? AppColours.darkScaffordColour : AppColours.lightScaffoldColour,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: isDarkTheme? Colors.white :Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      )
    );
  }
}