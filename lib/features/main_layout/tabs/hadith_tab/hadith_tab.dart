import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/features/main_layout/tabs/hadith_tab/hadith_item.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,
decoration: BoxDecoration(

  image: DecorationImage(
      fit: BoxFit.fill,
      image: AssetImage(ImageAssets.hadithTabBgImage))
),
    child:Column(
      children: [
        Image.asset(ImageAssets.islamiLogo),
        CarouselSlider(
          options: CarouselOptions(
              height: 600.0,

        viewportFraction: 0.8,
            enableInfiniteScroll: true,
            autoPlay: false,
            enlargeCenterPage: true
          ),
          items: List.generate(50, (index)=> index+1).map((i) {
            return Builder(
              builder: (BuildContext context) {
                return HadithItem(index:i);
              },
            );
          }).toList(),
        ),
      ],
    ));

  }
}
