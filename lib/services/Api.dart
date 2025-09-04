import 'package:http/http.dart' as http;
import 'package:news_app/common/constants.dart';

class ApiService {
  var client = http.Client();
  // Ensure API_BASE_URL does not include a custom port, only use standard HTTPS.
  // Example: "https://newsapi.org/v2"
  String endpoint = Constants.API_BASE_URL + Constants.API_PREFIX;
  String apiKey = Constants.API_KEY;

  Map<String, String> headers = {
    "Content-Type": "application/json; charset=UTF-8",
    "Accept": "application/json"
  };

  Future<http.Response> getTopHeadlines() {
    return client.get(
      Uri.parse('$endpoint/top-headlines?apiKey=$apiKey'),
      headers: headers,
    );
  }

  Future<http.Response> getEverything(String keyword, int page) {
    return client.get(
      Uri.parse('$endpoint/everything?q=$keyword&language=en&sortBy=publishedAt&page=$page&apiKey=$apiKey'),
      headers: headers,
    );
  } 

}
