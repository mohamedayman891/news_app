import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';
import 'package:news_app/feature/news/ui/screens/widgets/article_button.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleBottomSheet extends StatelessWidget {
  const ArticleBottomSheet({super.key, required this.article});
  final Article article;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.5,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.secondary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: CachedNetworkImage(
              imageUrl: article.urlToImage ?? "",
              height: context.height * .25,
              placeholder: (context, url) =>
                  Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            article.content ?? "Unknown",
            style: context.theme.textTheme.displayLarge?.copyWith(fontSize: 16),
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
          Spacer(),
          ArticleButton(
            onPressed: () async {
              Uri uri = Uri.parse(article.url ?? "");
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri);
              }
            },
          ),
        ],
      ),
    );
  }
}
