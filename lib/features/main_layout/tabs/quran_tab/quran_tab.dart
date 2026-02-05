import 'package:flutter/material.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/core/resources/constangt_manager.dart';
import 'package:islami/features/main_layout/tabs/quran_tab/most_recent_item.dart';
import 'package:islami/features/main_layout/tabs/quran_tab/most_recent_list.dart';
import 'package:islami/features/main_layout/tabs/quran_tab/sura_item.dart';
import 'package:islami/models/sura_model.dart';

class QuranTab extends StatefulWidget {
   QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel> filteredList = SuraModel.suras;
  GlobalKey<MostRecentListState> mostRecentKey = GlobalKey<MostRecentListState>();

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageAssets.quranTabBgImage)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(ImageAssets.islamiLogo),
          SizedBox(height: 20),
          TextField(
            onChanged: (text){
            searchByName(text);
            },
            style: TextStyle(fontSize: 16, color: ColorsManager.ofWhite),
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: ColorsManager.gold),
                borderRadius: BorderRadius.circular(16),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: ColorsManager.gold),
                borderRadius: BorderRadius.circular(16),
              ),
              labelText: "Sura name",
              labelStyle: TextStyle(
                fontWeight: FontWeight.bold,
                color: ColorsManager.ofWhite,
                fontSize: 16,
              ),
              prefixIcon: ImageIcon(
                AssetImage(IconAssets.quran),
                color: ColorsManager.gold,
              ),
            ),
          ),
          SizedBox(height: 20),


          MostRecentList(key: mostRecentKey,),
          SizedBox(height: 10,),
          Text("Sura list", textAlign: TextAlign.start,
            style: TextStyle(fontSize: 16,
                fontWeight: FontWeight.bold,
                color: ColorsManager.ofWhite),),
          SizedBox(height: 10,),
          Expanded(child: ListView.separated(
            padding: EdgeInsets.zero,
            separatorBuilder: (context, index) =>
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 64, vertical: 10),
                  width: double.infinity,
                  height: 2,
                  color: ColorsManager.white,),
            itemBuilder: (context, index) =>
                SuraItem(
                  suraModel:filteredList[index],mostRecentKey: mostRecentKey,), itemCount: filteredList.length,))
        ],
      ),
    );
  }

  void searchByName(String searchKey) {
    if(searchKey.isEmpty){
      filteredList = SuraModel.suras;
    }else{
      filteredList = SuraModel.suras.where((sura)=>
      sura.suraNameEn.toLowerCase().contains(searchKey.toLowerCase()) || sura.suraNameAr.contains(searchKey)
      ).toList();
    }

setState(() {

});

  }
}
