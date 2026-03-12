import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/article_model.dart';
import 'package:intl/intl.dart';

class NewsDetailsScreen extends StatelessWidget {
  final Article article;

  const NewsDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Format date using intl
    String formattedDate = '';
    try {
      final dateTime = DateTime.parse(article.publishedAt);
      formattedDate = DateFormat('yyyy-MM-dd').format(dateTime);
    } catch (e) {
      formattedDate = article.publishedAt.split('T').first;
    }

    return Scaffold(
      body: Stack(
        children: [
          // Header Image with Hero
          Hero(
            tag: 'article_${article.url}',
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.65,
              width: double.infinity,
              child: article.urlToImage != null && article.urlToImage!.isNotEmpty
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
          Container(
            height: MediaQuery.of(context).size.height * 0.65,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  AppColors.black.withOpacity(1.0),
                  AppColors.black.withOpacity(0.4),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.4, 1.0],
              ),
            ),
          ),

          // Content
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.45),
                // Title - 29sp Bold #f2f2f2 (银色/White-ish)
                Text(
                  article.title,
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: 24),
                // Source and Date - 20sp Regular #f2f2f2
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        article.sourceName ?? 'Unknown',
                        style: theme.textTheme.headlineMedium,
                      ),
                    ),
                    Text(
                      formattedDate,
                      style: theme.textTheme.headlineMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 64),
                // Description - 14sp Regular #bababa
                Text(
                  article.description ?? article.content ?? 'No content available.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),

          // Back Button
          Positioned(
            top: 42,
            left: 16,
            child: InkWell(
              onTap: () => Navigator.pop(context),
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.35),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back, color: AppColors.white, size: 28),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
