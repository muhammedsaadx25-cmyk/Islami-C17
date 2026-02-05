import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/models/hadith_model.dart';

class HadithItem extends StatefulWidget {
  HadithItem({super.key, required this.index});

  int index;

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
HadithModel? hadith;
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadHadith(widget.index);
  }
  @override
  Widget build(BuildContext context) {

    return Container(
      
      padding: EdgeInsets.only(top: 12, left: 12, right: 12),
      height: 600,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageAssets.hadithCardImage)),
        borderRadius: BorderRadius.circular(22),
        color: ColorsManager.gold,
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    ImageAssets.suraDetailsPatternLeft,
                    color: Colors.black,
                  ),

                  Image.asset(
                    ImageAssets.suraDetailsPatternRight,
                    color: Colors.black,
                  ),
                ],
              ),
              Text(
                hadith?.title ?? "",
                style: TextStyle(
                  color: ColorsManager.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Expanded(
            child: hadith == null ? Center(child: CircularProgressIndicator(color: Colors.black,),):
            SingleChildScrollView(
              child: Text(
                hadith!.content,
                textAlign: TextAlign.center,

                style: TextStyle(
                  color: ColorsManager.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Image.asset(ImageAssets.hadithBottomImage)

        ],
      ),
    );
  }

  void loadHadith(int index)async{
    String filePath = "assets/files/hadith/h$index.txt";
   String fileContent = await  rootBundle.loadString(filePath);
  List<String> hadithLines = fileContent.trim().split("\n");
  String title = hadithLines[0];
  hadithLines.remove(0);
  String content = hadithLines.join();
  hadith = HadithModel(title: title, content: content);
  await Future.delayed(Duration(seconds: 1));
  setState(() {

  });
  }
}
