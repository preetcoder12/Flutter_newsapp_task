import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../logic/providers/news_provider.dart';
import '../widgets/news_card.dart';
import 'news_details_screen.dart';

class HeadlinesScreen extends ConsumerWidget {
  const HeadlinesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final headlinesAsync = ref.watch(headlinesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('HEADLINES'),
      ),
      body: headlinesAsync.when(
        data: (articles) {
          if (articles.isEmpty) {
            return const Center(child: Text('No news available.'));
          }
          return RefreshIndicator(
            onRefresh: () => ref.refresh(headlinesProvider.future),
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final article = articles[index];
                return NewsCard(
                  article: article,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NewsDetailsScreen(article: article),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: $err'),
              ElevatedButton(
                onPressed: () => ref.refresh(headlinesProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
