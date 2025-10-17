import 'package:shared_preferences/shared_preferences.dart';

class AppPreference {
  static String KEY_USER_IS_ADMIN = "KEY_USER_IS_ADMIN";
  static String KEY_TOKEN = "KEY_TOKEN";
  static String KEY_USER_ID = "KEY_USER_ID";
  static String KEY_ATTENDANCE_LOGIN = "KEY_ATTENDANCE_LOGIN";
  static String KEY_USER_ROLE = "KEY_USER_ROLE";
  static String KEY_SELECTED_UID = "KEY_SELECTED_UID";
  static String KEY_USER_FIRST_NAME = "KEY_USER_FIRST_NAME";
  static String KEY_USER_LAST_NAME = "KEY_USER_LAST_NAME";
  static String KEY_USER_TOKEN = "KEY_USER_TOKEN";
  static String KEY_USER_DOB = "KEY_USER_DOB";
  static String KEY_LOGIN_TYPE_IS_SOCIAL = "KEY_LOGIN_TYPE_IS_SOCIAL";
  static String KEY_REFERRAL_CODE = "KEY_REFERRAL_CODE";
  static String KEY_SOCIAL_LOGIN_PROVIDER = "KEY_SOCIAL_LOGIN_PROVIDER";
  static String KEY_USER_IMAGE = "KEY_USER_IMAGE";
  static String KEY_USER_COMPANY_NAME = "KEY_USER_COMPANY_NAME";
  static String KEY_USER_MOBILE = "KEY_USER_MOBILE";
  static String KEY_USER_WORKLOCATION = "KEY_USER_WORKLOCATION";
  static String KEY_USER_MACHINE = "KEY_USER_MACHINE";
  static String KEY_USER_Email = "KEY_USER_Email";
  static String KEY_INTERNET_STATUS = "KEY_INTERNET_STATUS";
  static String KEY_BLE_MAC = "KEY_BLE_MAC";
  static String KEY_BLE_CONNECTED = "KEY_BLE_CONNECTED";
  static String KEY_BLE_NAME = "KEY_BLE_NAME";
  static String KEY_STEPS = "KEY_STEPS";
  static String KEY_HEARTRATE = "KEY_HEARTRATE";
  static String KEY_O2 = "KEY_O2";
  static String KEY_BATTERY = "KEY_BATTERY";
  static String KEY_CALORIES = "KEY_CALORIES";
  static String KEY_SLEEP_TIME = "KEY_SLEEP_TIME";
  static String KEY_DURATION = "KEY_DURATION";
  static String KEY_DURATION_IN_SECONDS = "KEY_DURATION_IN_SECONDS";
  static String KEY_LAST_SYNC_TIMESTAMP = "KEY_LAST_SYNC_TIMESTAMP";
  static String KEY_LAST_CONNECTED_TIMESTAMP = "KEY_LAST_CONNECTED_TIMESTAMP";
  static String KEY_SELECTED_HEIGHT = "KEY_SELECTED_HEIGHT";
  static String KEY_SELECTED_WEIGHT = "KEY_SELECTED_WEIGHT";
  static String KEY_LOGIN_AS_GUEST = "KEY_LOGIN_AS_GUEST";
  static String KEY_DEVICE_NAME = "KEY_DEVICE_NAME";
  static String KEY_DEVICE_MAC = "KEY_DEVICE_MAC";
  static String KEY_SURVEY_SUBMITTED = "KEY_SURVEY_SUBMITTED";

  // Notification preference keys
  static String KEY_ENABLE_NOTIFICATIONS = "KEY_ENABLE_NOTIFICATIONS";
  static String KEY_NEW_FEATURED_POSTS = "KEY_NEW_FEATURED_POSTS";
  static String KEY_ALL_NEW_POSTS = "KEY_ALL_NEW_POSTS";

  Future<String> get({required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? value = prefs.getString(key);
    return value ?? "";
  }

  Future set({required String key, required String value}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(key, value);
    return true;
  }

  Future<bool> getBool({required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var value = prefs.getBool(key);
    return value ?? false;
  }

  Future setBool({required bool value, required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(key, value);
    return true;
  }

  Future<bool> getBoolFW({required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var value = prefs.getBool(key);
    return value ?? true;
  }

  Future setBoolFW({required bool value, required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(key, value);
    return true;
  }

  Future<int> getInt({required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var value = prefs.getInt(key);
    return value ?? 0;
  }

  Future setInt({required int value, required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt(key, value);
    return true;
  }

  Future<double> getDouble({required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var value = prefs.getDouble(key);
    return value ?? 0.0;
  }

  Future setDouble({required double value, required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setDouble(key, value);
    return true;
  }

  Future<void> clearAll() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.clear();
  }

  static Future<void> remove({required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove(key);
  }

  Future<void> clearByKey({required String key}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove(key);
  }
}
