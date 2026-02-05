import 'package:flutter/material.dart';
import 'package:islami/core/prefs_manager/prefs_manager.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/core/routes_manager/routes_manager.dart';
import 'package:islami/features/main_layout/tabs/quran_tab/most_recent_list.dart';
import 'package:islami/models/sura_details_arguments.dart';
import 'package:islami/models/sura_model.dart';

class MostRecentItem extends StatelessWidget {
   MostRecentItem({super.key, required this.sura, required this.mostRecentKey});
  SuraModel sura;
  GlobalKey<MostRecentListState> mostRecentKey;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
      PrefsManager.saveSuraIndex(sura.suraIndex);
        Navigator.pushNamed(context, RoutesManager.suraDetails, arguments: SuraDetailsArguments(sura: sura, mostRecentKey: mostRecentKey));
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
            color: ColorsManager.gold,

            borderRadius: BorderRadius.circular(20)
        ),


        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(sura.suraNameEn, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: ColorsManager.black),),
                Text(sura.suraNameAr, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: ColorsManager.black),),
                Text("${sura.versesNum} Verses  ", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: ColorsManager.black),),
              ],
            ),
            Image.asset(ImageAssets.mostRecentCardImage)
          ],
        ),
      ),
    );
  }
}
