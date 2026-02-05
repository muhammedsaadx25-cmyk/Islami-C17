import 'package:islami/core/resources/constangt_manager.dart';
import 'package:islami/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static Future<void> saveSuraIndex(String suraIndex) async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex =
        sharedPrefs.getStringList(CacheConstant.mostRecentSurasKey) ?? [];

    if (mostRecentSurasIndex.contains(suraIndex)) {
      mostRecentSurasIndex.remove(suraIndex);
    }
    if(mostRecentSurasIndex.length > 6){
      mostRecentSurasIndex.remove(mostRecentSurasIndex.first);
    }
    mostRecentSurasIndex.add(suraIndex);
    sharedPrefs.setStringList(
      CacheConstant.mostRecentSurasKey,
      mostRecentSurasIndex,
    );
  }

  static Future<List<SuraModel>> getMostRecentSuras() async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex =
        sharedPrefs.getStringList(CacheConstant.mostRecentSurasKey) ?? [];

    List<SuraModel> mostRecentSuras = [];
    for (int i = 0; i < mostRecentSurasIndex.length; i++) {
      int index = int.parse(mostRecentSurasIndex[i]);
      mostRecentSuras.add(SuraModel.suras[index - 1]);
    }
    return mostRecentSuras.reversed.toList();
  }
}
