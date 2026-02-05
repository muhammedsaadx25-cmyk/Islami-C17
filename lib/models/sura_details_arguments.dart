import 'package:flutter/cupertino.dart';
import 'package:islami/features/main_layout/tabs/quran_tab/most_recent_list.dart';
import 'package:islami/models/sura_model.dart';

class SuraDetailsArguments{
  SuraModel sura;
GlobalKey<MostRecentListState> mostRecentKey;
  SuraDetailsArguments({required this.sura, required this.mostRecentKey});
}