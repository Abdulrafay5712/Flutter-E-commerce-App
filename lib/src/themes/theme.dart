import 'package:flutter/material.dart';

import 'light_color.dart';

class AppTheme {
  const AppTheme();
  static ThemeData lightTheme = ThemeData(
      primaryColor: LightColor.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: LightColor.background,
        surface: LightColor.background,
      ),
      cardTheme: const CardThemeData(color: LightColor.background),
      textTheme: const TextTheme(bodyLarge: TextStyle(color: LightColor.black)),
      iconTheme: const IconThemeData(color: LightColor.iconColor),
      bottomAppBarTheme: const BottomAppBarThemeData(color: LightColor.background),
      dividerColor: LightColor.lightGrey,
      primaryTextTheme:
          const TextTheme(bodyLarge: TextStyle(color: LightColor.titleTextColor)));

  static const TextStyle titleStyle =
      TextStyle(color: LightColor.titleTextColor, fontSize: 16);
  static const TextStyle subTitleStyle =
      TextStyle(color: LightColor.subTitleTextColor, fontSize: 12);

  static const TextStyle h1Style =
      TextStyle(fontSize: 24, fontWeight: FontWeight.bold);
  static const TextStyle h2Style = TextStyle(fontSize: 22);
  static const TextStyle h3Style = TextStyle(fontSize: 20);
  static const TextStyle h4Style = TextStyle(fontSize: 18);
  static const TextStyle h5Style = TextStyle(fontSize: 16);
  static const TextStyle h6Style = TextStyle(fontSize: 14);

  static const List<BoxShadow> shadow = <BoxShadow>[
    BoxShadow(color: Color(0xfff8f8f8), blurRadius: 10, spreadRadius: 15),
  ];

  static const EdgeInsets padding =
      EdgeInsets.symmetric(horizontal: 20, vertical: 10);
  static const EdgeInsets hPadding = EdgeInsets.symmetric(
    horizontal: 10,
  );

  static double fullWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double fullHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }
}
