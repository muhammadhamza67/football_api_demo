import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl =
      "https://api-football-v1.p.rapidapi.com/v3/fixtures/headtohead?h2h=33-34";

  // ⚠️ This is your real API key (never commit this to GitHub!)
  static const String _apiKey =
      "ef845b65b8mshcd4e4a717fbb46cp1d60e6jsnbca51b2c9699";

  static const Map<String, String> _headers = {
    "x-rapidapi-host": "api-football-v1.p.rapidapi.com",
    "x-rapidapi-key": _apiKey,
  };

  Future<Map<String, dynamic>> fetchHeadToHead() async {
    final response = await http.get(Uri.parse(_baseUrl), headers: _headers);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception(
          "Failed to load data: ${response.statusCode} ${response.reasonPhrase}");
    }
  }
}
