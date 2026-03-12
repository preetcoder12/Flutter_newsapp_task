import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/news_local_datasource.dart';
import '../../data/datasources/news_remote_datasource.dart';
import '../../data/repositories/news_repository.dart';
import '../../data/models/article_model.dart';

final newsRemoteDataSourceProvider = Provider((ref) => NewsRemoteDataSource());
final newsLocalDataSourceProvider = Provider((ref) => NewsLocalDataSource());

final newsRepositoryProvider = Provider((ref) {
  return NewsRepository(
    remoteDataSource: ref.watch(newsRemoteDataSourceProvider),
    localDataSource: ref.watch(newsLocalDataSourceProvider),
  );
});

final headlinesProvider = FutureProvider<List<Article>>((ref) async {
  return ref.watch(newsRepositoryProvider).getTopHeadlines();
});
