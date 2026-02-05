import 'package:flutter/material.dart';
import 'package:islami/core/prefs_manager/prefs_manager.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/core/routes_manager/routes_manager.dart';
import 'package:islami/features/main_layout/tabs/quran_tab/most_recent_list.dart';
import 'package:islami/models/sura_details_arguments.dart';
import 'package:islami/models/sura_model.dart';

class SuraItem extends StatelessWidget {
   SuraItem({super.key,required this.suraModel, required this.mostRecentKey});
SuraModel suraModel;
GlobalKey<MostRecentListState> mostRecentKey ;
// int index ;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        PrefsManager.saveSuraIndex(suraModel.suraIndex);
        Navigator.pushNamed(context, RoutesManager.suraDetails, arguments: SuraDetailsArguments(sura: suraModel, mostRecentKey: mostRecentKey));
      },
      child: Container(
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(ImageAssets.suraNumberFrame),
                Text(suraModel.suraIndex, style: TextStyle(fontSize:16 ,color: ColorsManager.white, fontWeight: FontWeight.bold),)
              ],
            ),
            SizedBox(width: 24,),
            Column(
              children: [
                Text(suraModel.suraNameEn, style: TextStyle(fontSize:16 ,color: ColorsManager.white, fontWeight: FontWeight.bold),),
                Text("${suraModel.versesNum} Verses  ", style: TextStyle(fontSize:16 ,color: ColorsManager.white, fontWeight: FontWeight.bold),)

              ],
            ),
            Spacer(),
            Text(suraModel.suraNameAr, style: TextStyle(fontSize:16 ,color: ColorsManager.white, fontWeight: FontWeight.bold),),

          ],
        ),
      ),
    );
  }
}



