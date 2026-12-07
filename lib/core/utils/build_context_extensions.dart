import 'package:material_ui/material_ui.dart';

extension BuildContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  bool get isDark => theme.brightness == Brightness.dark;
  bool get isLight => theme.brightness == Brightness.light;
  TextTheme get textTheme => Theme.of(this).textTheme;
  double get height => MediaQuery.sizeOf(this).height;
  double get width => MediaQuery.sizeOf(this).width;
}
extension ThemeExtension on ThemeData {
  Color get secondaryColor => colorScheme.secondary;
}
