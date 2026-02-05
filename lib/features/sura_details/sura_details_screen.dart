import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/models/sura_details_arguments.dart';
import 'package:islami/models/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
  SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];
  late SuraDetailsArguments arguments;

  @override
  void didChangeDependencies() {
    print("ana da5alt el did");
    super.didChangeDependencies();
    arguments =
        ModalRoute.of(context)?.settings.arguments as SuraDetailsArguments;
    loadSuraContent(arguments.sura.suraIndex);
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    arguments.mostRecentKey.currentState?.fetchMostRecentSuras();

  }

  @override
  Widget build(BuildContext context) {
    print("ana da5alt el build");

    return Scaffold(
      appBar: AppBar(title: Text(arguments.sura.suraNameEn)),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(ImageAssets.suraDetailsPatternLeft),
                Text(
                  arguments.sura.suraNameAr,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.gold,
                  ),
                ),

                Image.asset(ImageAssets.suraDetailsPatternRight),
              ],
            ),
            Expanded(
              child: verses.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(
                        color: ColorsManager.gold,
                      ),
                    )
                  : ListView.builder(
                      itemBuilder: (context, index) => Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 8,
                        ),
                        margin: EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: ColorsManager.gold,
                            width: 2,
                          ),
                        ),
                        child: Text(
                          verses[index],
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: ColorsManager.gold,
                          ),
                        ),
                      ),
                      itemCount: verses.length,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void loadSuraContent(String index) async {
    String filePath = "assets/files/suras/${index}.txt";

    String fileContent = await rootBundle.loadString(filePath); // 2 mins
    List<String> suraLines = fileContent.trim().split("\n");
    for (int i = 0; i < suraLines.length; i++) {
      suraLines[i] += "[${i + 1}]";
    }
    verses = suraLines;
   await   Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
