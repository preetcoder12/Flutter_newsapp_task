import 'package:hive_flutter/hive_flutter.dart';
import '../models/article_model.dart';

class NewsLocalDataSource {
  static const String _boxName = 'news_box';
  static const String _articlesKey = 'cached_articles';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(_boxName);
  }

  Future<void> cacheArticles(List<Article> articles) async {
    final box = Hive.box(_boxName);
    final List<Map<String, dynamic>> jsonList = 
        articles.map((article) => article.toJson()).toList();
    await box.put(_articlesKey, jsonList);
  }

  List<Article> getCachedArticles() {
    final box = Hive.box(_boxName);
    final List<dynamic>? cachedData = box.get(_articlesKey);
    if (cachedData == null) return [];
    
    return cachedData
        .map((e) => Article.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
