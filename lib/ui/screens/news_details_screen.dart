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
          // Header Image with Hero
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.65,
            child: Hero(
              tag: 'article_${article.url}',
              child: article.urlToImage != null
                  ? CachedNetworkImage(
                      imageUrl: article.urlToImage!,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(color: AppColors.darkGrey),
                      errorWidget: (context, url, error) => Container(color: AppColors.darkGrey),
                    )
                  : Container(color: AppColors.darkGrey),
            ),
          ),
          
          // Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    AppColors.black.withOpacity(1.0),
                    AppColors.black.withOpacity(0.6),
                    Colors.transparent,
                  ],
                  stops: const [0.35, 0.6, 1.0],
                ),
              ),
            ),
          ),

          // Content
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.45),
                  // Title
                  Text(
                    article.title,
                    style: theme.textTheme.headlineLarge, // 29sp Bold #f2f2f2
                  ),
                  const SizedBox(height: 24), // 24dp spacing as per spec
                  // Source and Date
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          article.sourceName ?? 'Unknown',
                          style: theme.textTheme.headlineMedium, // 20sp Regular #f2f2f2
                        ),
                      ),
                      Text(
                        dateStr,
                        style: theme.textTheme.headlineMedium, // 20sp Regular #f2f2f2
                      ),
                    ],
                  ),
                  const SizedBox(height: 64), // 64dp spacing as per spec
                  // Description / Content
                  Text(
                    article.description ?? article.content ?? 'No content available.',
                    style: theme.textTheme.bodyMedium, // 14sp Regular #bababa
                  ),
                  const SizedBox(height: 100), // Bottom padding
                ],
              ),
            ),
          ),

          // Back Button at 42dp from top
          Positioned(
            top: 42,
            left: 16,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(30),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(Icons.arrow_back, color: AppColors.white, size: 28),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
