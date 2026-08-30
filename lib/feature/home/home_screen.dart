import 'package:flutter/material.dart';
import 'package:news_app/core/model/category_dm.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';
import 'package:news_app/core/widgets/app_drawer.dart';
import 'package:news_app/core/widgets/category_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = context.theme;
    return Scaffold(
      drawer: AppDrawer(showGotoHome: false),
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Image.asset(AppAssets.icSearch, color: theme.secondaryColor),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Good Morning \nHere is Some News For You",
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              buildCategoryList(),
            ],
          ),
        ),
      ),
    );
  }

  Expanded buildCategoryList() => Expanded(
    child: ListView.builder(
      itemCount: CategoryDM.categories.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: CategoryItem(
            categoryDM: CategoryDM.categories[index],
            isLeftSidedText: index.isOdd,
          ),
        );
      },
    ),
  );
}
