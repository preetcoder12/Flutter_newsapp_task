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
    final connectivity = await Connectivity().checkConnectivity();
    final hasConnection = !connectivity.contains(ConnectivityResult.none);

    if (hasConnection) {
      try {
        final articles = await remoteDataSource.fetchTopHeadlines();
        await localDataSource.cacheArticles(articles);
        return articles;
      } catch (e) {
        return localDataSource.getCachedArticles();
      }
    }
    
    return localDataSource.getCachedArticles();
  }
}
