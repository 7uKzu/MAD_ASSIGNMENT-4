import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final base = "https://your-server/api/activities";

  Future<List<dynamic>> getActivities() async {
    final r = await http.get(Uri.parse(base));
    return jsonDecode(r.body);
  }

  Future<void> createActivity(Map data) async {
    await http.post(
      Uri.parse(base),
      body: jsonEncode(data),
      headers: {"Content-Type": "application/json"},
    );
  }

  Future<void> deleteActivity(String id) async {
    await http.delete(Uri.parse("$base/$id"));
  }
}
