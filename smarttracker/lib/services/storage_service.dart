import 'dart:convert';
import 'package:hive/hive.dart';

class StorageService {
  Future<void> saveRecent(List<Map> logs) async {
    final b = await Hive.openBox("recent");
    await b.put("list", jsonEncode(logs));
  }

  Future<List<Map>> loadRecent() async {
    final b = await Hive.openBox("recent");
    final data = b.get("list");
    if (data == null) return [];
    return List<Map>.from(jsonDecode(data));
  }
}
