import 'dart:convert';

import 'package:mid_journal/src/models/entities/mood.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefRepository {
  final SharedPreferences _preferences;
  PrefRepository(SharedPreferences preferences) : _preferences = preferences;

  void setMoods(String key, List<Mood> value) {
    _preferences.setString(key, jsonEncode(value.map((item) => item.toJson()).toList()));
  }

  List<Mood> getMoods(String key) {
    final jsonString = _preferences.getString(key);
    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }
    try {
      final decoded = jsonDecode(jsonString) as List<dynamic>;
      final sorted = decoded..sort((a, b) => -a['date'].compareTo(b['date']));
      return sorted.map((item) => Mood.fromJson(item as Map<String, dynamic>)).toList();

    } catch (e) {
      return [];
    }
  }
  
}