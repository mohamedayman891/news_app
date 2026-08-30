import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/model/category_dm.dart';
import 'package:news_app/core/utils/app_routes.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.categoryDM,
    required this.isLeftSidedText,
  });
  final CategoryDM categoryDM;
  final bool isLeftSidedText;
  @override
  Widget build(BuildContext context) {
    var theme = context.theme;
    return InkWell(
      onTap: () {
        GoRouter.of(context).push(AppRouter.kNewsScreen, extra: categoryDM);
      },
      child: Container(
        height: context.height * .23,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          image: DecorationImage(
            image: AssetImage(
              context.isDark ? categoryDM.imageLight : categoryDM.imageDark,
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: isLeftSidedText
            ? Row(
                children: [
                  SizedBox(width: 24),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(categoryDM.name, style: theme.textTheme.titleLarge),
                      Container(
                        decoration: BoxDecoration(
                          color: theme.primaryColor.withValues(alpha: .5),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CircleAvatar(
                              radius: 24,
                              child: Icon(
                                Icons.arrow_back_ios_new_outlined,
                                color: theme.secondaryColor,
                              ),
                            ),
                            SizedBox(width: 8),
                            Text("View All"),
                            SizedBox(width: 16),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                ],
              )
            : Row(
                children: [
                  Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(categoryDM.name, style: theme.textTheme.titleLarge),
                      Container(
                        decoration: BoxDecoration(
                          color: theme.primaryColor.withValues(alpha: .5),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(width: 16),
                            Text("View All"),
                            SizedBox(width: 8),
                            CircleAvatar(
                              radius: 24,
                              child: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: theme.secondaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 24),
                ],
              ),
      ),
    );
  }
}
