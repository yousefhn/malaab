import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_model.dart';


abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getUser();
  Future<void> clearUser();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences prefs;

  AuthLocalDataSourceImpl(this.prefs);

  @override
  Future<void> cacheUser(UserModel user) async {
    await prefs.setString('user', jsonEncode(user.toJson()));
  }

  @override
  Future<UserModel?> getUser() async {
    final jsonString = prefs.getString('user');
    if (jsonString == null) return null;

    return UserModel.fromJson(jsonDecode(jsonString));
  }
  @override
  Future<void> clearUser() async {
  await prefs.remove('user');
}
}