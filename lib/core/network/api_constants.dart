import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static const String baseUrl = 'https://newsapi.org/v2';
  
  static String get apiKey => dotenv.get('NEWS_API_KEY', fallback: ''); 
  
  static const String topHeadlines = '/top-headlines';
}
