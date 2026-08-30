import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/app_cubit/app_theme/app_theme_cubit.dart';
import 'package:news_app/core/utils/app_routes.dart';
import 'package:news_app/core/utils/app_theme.dart';
import 'package:news_app/core/utils/service_locator.dart';
import 'package:news_app/feature/news/data/model/source_dm_adapter.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  Hive.initFlutter();
  Hive.registerAdapter(SourceDMAdapter());
  setup();
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) =>
          BlocProvider(create: (context) => AppThemeCubit(), child: NewsApp()),
    ),
  );
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state) {
        var themeCubit = context.read<AppThemeCubit>();
        return MaterialApp.router(
          routerConfig: AppRouter.router,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeCubit.themeMode,
        );
      },
    );
  }
}
