import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/form_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiProvider {
  static const String CACHE_KEY = 'cached_form_data';

  Future<List<FormSchema>> getFormSchema() async {
    await Future.delayed(Duration(seconds: 1));

    final String response = await rootBundle.loadString('assets/data.json');
    final List<dynamic> data = json.decode(response);
    await cacheData(response);

    return data.map((e) => FormSchema.fromJson(e)).toList();
  }

  Future<List<FormSchema>> getCachedFormSchema() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cachedData = prefs.getString(CACHE_KEY);

    if (cachedData != null) {
      final List<dynamic> data = json.decode(cachedData);
      return data.map((e) => FormSchema.fromJson(e)).toList();
    } else {
      throw Exception('No cached data found');
    }
  }

  Future<void> cacheData(String jsonString) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(CACHE_KEY, jsonString);
  }
}
