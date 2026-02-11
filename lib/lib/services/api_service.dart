import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:3000'; // local JSON server

  static Future<bool> saveCalculation(String input, String result) async {
    final response = await http.post(
      Uri.parse('$baseUrl/calculations'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'input': input, 'result': result}),
    );
    return response.statusCode == 200 || response.statusCode == 201;
  }

  static Future<List> getHistory() async {
    final response = await http.get(Uri.parse('$baseUrl/calculations'));
    if (response.statusCode == 200) {
      return List<Map<String, dynamic>>.from(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load history');
    }
  }
}
