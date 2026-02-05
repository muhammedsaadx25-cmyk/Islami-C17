import 'package:flutter/material.dart';
import 'package:islami/core/prefs_manager/prefs_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/tabs/quran_tab/most_recent_item.dart';
import 'package:islami/models/sura_model.dart';

class MostRecentList extends StatefulWidget {
  const MostRecentList({super.key});

  @override
  State<MostRecentList> createState() => MostRecentListState();
}

class MostRecentListState extends State<MostRecentList> {
  List<SuraModel> mostRecentSuras = [];
 void  fetchMostRecentSuras()async{
    mostRecentSuras = await PrefsManager.getMostRecentSuras();
    setState(() {

    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchMostRecentSuras();

  }
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: mostRecentSuras.isEmpty ? false : true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Most Recently", textAlign: TextAlign.start,
            style: TextStyle(fontSize: 16,
                fontWeight: FontWeight.bold,
                color: ColorsManager.ofWhite),),
          SizedBox(
              height: 150,
              child: ListView.separated(
                separatorBuilder: (context, index) => SizedBox(width: 16,),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => MostRecentItem(sura: mostRecentSuras[index],mostRecentKey:widget.key as GlobalKey<MostRecentListState> ,),
                itemCount: mostRecentSuras.length,)),
        ],
      ),
    );
  }
}
