import 'dart:convert';

import 'package:http/http.dart' as http;

String apiKey = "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";

class ApiServices {
  static String baseUrl = "https://api.openai.com/v1/chat/completions";
  static Map<String, String> header = {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $apiKey',
  };
  static sendMessage(String message) async {
    await Future.delayed(const Duration(seconds: 4));
    var response = await http.post(Uri.parse(baseUrl),
        headers: header,
        body: jsonEncode({
          "model": "gpt-3.5-turbo",
          "messages": [
            {"role": "user", "content": message}
          ],
          "max_tokens": 1000,
          "temperature": 0.5,
          "top_p": 1,
          "n": 1,
        }));
    if (response.statusCode == 200) {
      Map data = jsonDecode(utf8.decode(response.bodyBytes));
      var msg = data['choices'][0]['message']['content'];
      return msg;
    } else {
      print('Failed To FetchData ${response.statusCode}');
      print('Response Body: ${response.body.toString()}');
      print('Response Headers: ${response.headers}');
    }
  }
}
