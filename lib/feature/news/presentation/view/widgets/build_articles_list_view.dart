import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';
import 'package:news_app/feature/news/data/model/article_response.dart';
import 'package:news_app/feature/news/presentation/view/widgets/article_bottom_sheet.dart';
import 'package:timeago/timeago.dart' as timeago;

class BuildArticlesListView extends StatefulWidget {
  const BuildArticlesListView({
    super.key,
    required this.article,
    required this.scrollController,
    required this.itemCount,
  });
  final List<ArticleDM> article;
  final ScrollController scrollController;
  final int itemCount;
  @override
  State<BuildArticlesListView> createState() => _BuildArticlesListViewState();
}

class _BuildArticlesListViewState extends State<BuildArticlesListView> {
  @override
  Widget build(BuildContext context) {
    if (widget.article.isEmpty) {
      return Center(child: Text("No articles found in this source"));
    }
    return ListView.builder(
      controller: widget.scrollController,
      itemCount: widget.itemCount,
      itemBuilder: (context, index) {
        if (index >= widget.article.length) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        return buildArticleItem(context, widget.article[index]);
      },
    );
  }

  Widget buildArticleItem(BuildContext context, ArticleDM article) {
    var theme = context.theme;
    var dateTime = DateTime.parse(article.publishedAt!);
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          backgroundColor: theme.colorScheme.secondary,
          isScrollControlled: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          context: context,
          builder: (context) {
            return ArticleBottomSheet(article: article);
          },
        );
      },
      child: Container(
        padding: EdgeInsets.all(8),
        margin: EdgeInsets.only(left: 16, right: 16, top: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.secondaryColor, width: 1),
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
            Text(
              article.title ?? "Unknown",
              style: theme.textTheme.titleSmall?.copyWith(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                if (article.author != null)
                  Expanded(
                    child: Text(
                      "By: ${article.author}",
                      style: theme.textTheme.displayMedium,
                    ),
                  ),
                if (article.publishedAt != null)
                  Text(
                    timeago.format(dateTime),
                    style: theme.textTheme.displayMedium,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
