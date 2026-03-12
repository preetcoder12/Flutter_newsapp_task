import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../logic/providers/news_provider.dart';
import '../widgets/news_card.dart';
import 'news_details_screen.dart';
import '../../core/theme/app_colors.dart';

class HeadlinesScreen extends ConsumerWidget {
  const HeadlinesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final headlinesAsync = ref.watch(headlinesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('H E A D L I N E S'),
      ),
      body: headlinesAsync.when(
        data: (articles) {
          if (articles.isEmpty) {
            return const Center(child: Text('No news available. Check connection.'));
          }
          return RefreshIndicator(
            onRefresh: () => ref.refresh(headlinesProvider.future),
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 12, bottom: 24),
              itemCount: articles.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                final article = articles[index];
                return Hero(
                  tag: 'article_${article.url}',
                  child: NewsCard(
                    article: article,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NewsDetailsScreen(article: article),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.white),
        ),
        error: (err, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.cloud_off, size: 60, color: AppColors.mutedGrey),
                const SizedBox(height: 16),
                Text(
                  'Unable to load headlines.',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.black,
                    foregroundColor: AppColors.white,
                  ),
                  onPressed: () => ref.refresh(headlinesProvider),
                  child: const Text('RETRY'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
