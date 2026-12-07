import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';
import 'package:news_app/feature/news/domain/entities/article.dart';
import 'package:news_app/feature/news/ui/screens/widgets/article_bottom_sheet.dart';
import 'package:timeago/timeago.dart' as timeago;

class ArticlesItemListView extends StatefulWidget {
  const ArticlesItemListView({
    super.key,
    required this.article,
    required this.scrollController,
  });
  final List<Article> article;
  final ScrollController scrollController;
  @override
  State<ArticlesItemListView> createState() => _ArticlesItemListViewState();
}

class _ArticlesItemListViewState extends State<ArticlesItemListView> {
  @override
  Widget build(BuildContext context) {
    if (widget.article.isEmpty) {
      return Center(child: Text("No articles found in this source"));
    }
    return ListView.builder(
      controller: widget.scrollController,
      itemCount: widget.article.length,
      itemBuilder: (context, index) {
        return buildArticleItem(widget.article[index]);
      },
    );
  }

  Widget buildArticleItem(Article article) {
    final dateTime = DateTime.parse(article.publishedAt ?? '');
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          backgroundColor: context.theme.colorScheme.secondary,
          isScrollControlled: true,
          isDismissible: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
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
          border: Border.all(color: context.theme.secondaryColor, width: 1),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: CachedNetworkImage(
                imageUrl: article.urlToImage ?? "",
                height: context.height * .25,
                fit: BoxFit.fill,
                placeholder: (context, url) =>
                    Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              article.title ?? "Unknown",
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: context.theme.textTheme.titleSmall?.copyWith(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                if (article.author != null)
                  Expanded(
                    child: Text(
                      "By: ${article.author}",
                      style: context.theme.textTheme.displayMedium,
                    ),
                  ),
                if (article.publishedAt != null)
                  Text(
                    timeago.format(dateTime),
                    style: context.theme.textTheme.displayMedium,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
