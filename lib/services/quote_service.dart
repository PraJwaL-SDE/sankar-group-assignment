import 'dart:convert';
import 'package:http/http.dart' as http;

class QuoteService {
  static const String _baseUrl = 'https://api.quotable.io/random';

  Future<Map<String, String>> fetchRandomQuote() async {
    try {
      final response = await http.get(
        Uri.parse(_baseUrl),
        headers: {
          'Accept': 'application/json',
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print(data);
        return {
          'content': data['content'] ?? 'Keep pushing forward!',
          'author': data['author'] ?? 'Unknown',
        };
      } else {
        return {
          'content': 'Believe in yourself and all that you are.',
          'author': 'Christian D. Larson',
        };
      }
    } catch (e) {
      print(e);
      
      return {
        'content': 'Success is not final, failure is not fatal: it is the courage to continue that counts.',
        'author': 'Winston Churchill',
      };
    }
  }
}
