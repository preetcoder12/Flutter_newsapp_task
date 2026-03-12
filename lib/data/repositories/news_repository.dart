import '../datasources/news_local_datasource.dart';
import '../datasources/news_remote_datasource.dart';
import '../models/article_model.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class NewsRepository {
  final NewsRemoteDataSource remoteDataSource;
  final NewsLocalDataSource localDataSource;

  NewsRepository({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  Future<List<Article>> getTopHeadlines() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    
    // Check if connected to internet (mobile or wifi)
    final bool hasConnection = !connectivityResult.contains(ConnectivityResult.none);

    if (hasConnection) {
      try {
        final articles = await remoteDataSource.fetchTopHeadlines();
        // Cache for offline use
        await localDataSource.cacheArticles(articles);
        return articles;
      } catch (e) {
        // Fallback to cache if remote fails
        return localDataSource.getCachedArticles();
      }
    } else {
      // Offline mode: load from persistence
      return localDataSource.getCachedArticles();
    }
  }
}
