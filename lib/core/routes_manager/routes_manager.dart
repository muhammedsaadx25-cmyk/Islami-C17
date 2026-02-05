import 'package:flutter/material.dart';
import 'package:islami/features/main_layout/main_layout_screen.dart';
import 'package:islami/features/sura_details/sura_details_screen.dart';

abstract class RoutesManager{
  static const String mainLayout = '/mainLayout';
  static const String suraDetails = '/suraDetails';
  static Map<String, WidgetBuilder> routes = {
    mainLayout : (context)=> MainLayoutScreen(),
    suraDetails : (context)=> SuraDetailsScreen(),
  };
}