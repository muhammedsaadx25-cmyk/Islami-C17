import 'package:flutter/material.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/tabs/hadith_tab/hadith_tab.dart';
import 'package:islami/features/main_layout/tabs/quran_tab/quran_tab.dart';
import 'package:islami/features/main_layout/tabs/radio_tab/radio_tab.dart';
import 'package:islami/features/main_layout/tabs/sebha_tab/sebha_tab.dart';
import 'package:islami/features/main_layout/tabs/time_tab/time_tab.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  List<Widget> tabs = [
    QuranTab(),
    HadithTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: ColorsManager.black,
      body: tabs[selectedIndex],
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: _onTap,

      items: [
        BottomNavigationBarItem(
          icon: _buildIconWidget(
            icon: IconAssets.quran,
            isSelected: selectedIndex == 0,
          ),
          label: "Quran",
        ),
        BottomNavigationBarItem(
          icon: _buildIconWidget(
            icon: IconAssets.hadith,
            isSelected: selectedIndex == 1,
          ),
          label: "Hadith",
        ),
        BottomNavigationBarItem(
          icon: _buildIconWidget(
            icon: IconAssets.sebha,
            isSelected: selectedIndex == 2,
          ),
          label: "Sebha",
        ),
        BottomNavigationBarItem(
          icon: _buildIconWidget(
            icon: IconAssets.radio,
            isSelected: selectedIndex == 3,
          ),
          label: "Radio",
        ),
        BottomNavigationBarItem(
          icon: _buildIconWidget(
            icon: IconAssets.time,
            isSelected: selectedIndex == 4,
          ),
          label: "Time",
        ),
      ],
    );
  }

  Widget _buildIconWidget({required String icon, required bool isSelected}) {
    return isSelected
        ? Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            decoration: BoxDecoration(
              color: ColorsManager.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
            ),
            child: ImageIcon(AssetImage(icon)),
          )
        : ImageIcon(AssetImage(icon));
  }

  void _onTap(int newIndex) {
    setState(() {
      selectedIndex = newIndex;
    });
  }
}
