import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CheckController extends GetxController {
  var notFirst = false.obs;
  var userData = {}.obs;

  Future<void> checkFirstRun() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    notFirst.value = pref.getBool('not_first') ?? false;
  }

  Future<void> setNotFirst() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setBool('not_first', true);
  }

  Future<void> saveConfig(Map data) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(data);
    await pref.setString('git_config', jsonString);
    await pref.setBool('not_first', true);
    notFirst.value = true;
    userData.value = data;
  }

  Future<Map<String, dynamic>> getConfig() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? jsonString = pref.getString('git_config');
    return jsonString != null ? jsonDecode(jsonString) : {};
  }
}
