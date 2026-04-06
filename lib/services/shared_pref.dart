
import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static String userIdKey = "USERKEY";
  static String userNameKey = "USERNAMEKEY";
  static String userEmailKey = "USEREMAILKEY";
  static String userImageKey = "USERIMAGEKEY";

  Future<bool> saveUserId(String getUserId) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return await sp.setString(userIdKey, getUserId);
  }

  Future<bool> saveUserName(String getUserName) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return await sp.setString(userNameKey, getUserName);
  }
  Future<bool> saveUserEmail(String getUserEmail) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return await sp.setString(userEmailKey, getUserEmail);
  }
  Future<bool> saveUserImage(String getUserImage) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return await sp.setString(userImageKey, getUserImage);
  }

  Future<String?> getUserId() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.getString(userIdKey);
  }

  Future<String?> getUserName() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.getString(userNameKey);
  }

  Future<String?> getUserEmail() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.getString(userEmailKey);
  }
  Future<String?> getUserImage() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.getString(userImageKey);
  }

}