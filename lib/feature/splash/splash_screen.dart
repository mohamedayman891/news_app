import 'package:material_ui/material_ui.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/app_routes.dart';
import 'package:news_app/core/utils/build_context_extensions.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: ZoomIn(
                  duration: Duration(seconds: 1),
                  child: Image.asset(
                    context.isDark
                        ? AppAssets.splashDark
                        : AppAssets.splashLight,
                  ),
                ),
              ),
              FadeInUp(
                onFinish: (direction) {
                  Future.delayed(Duration(seconds: 1), () {
                    if (context.mounted)GoRouter.of(context).push(AppRouter.kHomeScreen);
                  });
                },
                delay: Duration(seconds: 1),
                child: Text("Mohamed Ayman"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
