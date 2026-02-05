import 'package:flutter/material.dart';
import 'package:islami/core/resources/colors_manager.dart';

class ThemeManager{
  static final ThemeData light = ThemeData(

      appBarTheme: AppBarTheme(
          backgroundColor: ColorsManager.black,
          centerTitle: true,
          foregroundColor: ColorsManager.gold,
          titleTextStyle:TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ColorsManager.gold)
      ),
      scaffoldBackgroundColor: ColorsManager.black,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: ColorsManager.gold,
          type: BottomNavigationBarType.fixed,
          selectedItemColor:  ColorsManager.white,
          unselectedItemColor:  ColorsManager.black,
          showSelectedLabels: true,
          showUnselectedLabels:  false
      )
  );
}