import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static SharedPreferences? _prefs;
  static Future init() async{
    _prefs = await SharedPreferences.getInstance();
  }

  static Future setFirstTime(bool value) async{
    await _prefs?.setBool("isFirstTime", value);
  }
  static Future setProfileCompleted(bool value) async{
    await _prefs?.setBool("profileCompleted", value);
  }

  static bool getFirstTimeState() {
    return _prefs?.getBool("isFirstTime")??true;
  }
  static bool getProfileCompletedState() {
    return _prefs?.getBool("profileCompleted")??false;
  }

}