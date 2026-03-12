import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/article_model.dart';

class NewsDetailsScreen extends StatelessWidget {
  final Article article;

  const NewsDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateStr = article.publishedAt.split('T').first;

    return Scaffold(
      body: Stack(
        children: [
          // Header Image
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.6,
            child: article.urlToImage != null
                ? CachedNetworkImage(
                    imageUrl: article.urlToImage!,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(color: AppColors.darkGrey),
                    errorWidget: (context, url, error) => Container(color: AppColors.darkGrey),
                  )
                : Container(color: AppColors.darkGrey),
          ),
          
          // Gradient Overlay on Image
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    AppColors.black.withOpacity(0.95),
                    AppColors.black.withOpacity(0.4),
                    Colors.transparent,
                  ],
                  stops: const [0.3, 0.7, 1.0],
                ),
              ),
            ),
          ),

          // Content
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.45),
                  Text(
                    article.title,
                    style: theme.textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 64),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        article.sourceName ?? 'Unknown',
                        style: theme.textTheme.headlineMedium,
                      ),
                      Text(
                        dateStr,
                        style: theme.textTheme.headlineMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    article.description ?? article.content ?? 'No content available.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // Back Button
          Positioned(
            top: 42,
            left: 16,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.white, size: 28),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
