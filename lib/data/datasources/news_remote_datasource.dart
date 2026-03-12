import 'package:dio/dio.dart';
import '../../core/network/api_constants.dart';
import '../models/article_model.dart';

class NewsRemoteDataSource {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));

  Future<List<Article>> fetchTopHeadlines() async {
    try {
      final response = await _dio.get(
        ApiConstants.topHeadlines,
        queryParameters: {
          'country': 'us',
          'apiKey': ApiConstants.apiKey,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> articlesJson = response.data['articles'];
        return articlesJson.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
