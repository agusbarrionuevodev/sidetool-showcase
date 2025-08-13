import 'package:flutter/material.dart';
import 'app_theme.dart';

extension ThemeExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;
}

class AppThemeColors {
  const AppThemeColors();
  Color get primary => AppTheme.primaryColor;
  Color get secondary => AppTheme.secondaryColor;
  Color get background => AppTheme.backgroundColor;
  Color get surface => AppTheme.surfaceColor;
  Color get card => AppTheme.cardColor;
  Color get primaryText => AppTheme.primaryTextColor;
  Color get secondaryText => AppTheme.secondaryTextColor;
  Color get error => AppTheme.errorColor;
  Color get border => AppTheme.borderColor;
  Color get shadow => AppTheme.shadowColor;
}

class AppThemeSpacing {
  const AppThemeSpacing();
  double get xs => AppTheme.spacing4;
  double get sm => AppTheme.spacing8;
  double get md => AppTheme.spacing12;
  double get lg => AppTheme.spacing16;
  double get xl => AppTheme.spacing20;
  double get xxl => AppTheme.spacing24;
  double get xxxl => AppTheme.spacing32;
}

class AppThemeRadius {
  const AppThemeRadius();
  double get sm => AppTheme.radius8;
  double get md => AppTheme.radius12;
  double get lg => AppTheme.radius16;
}

extension AppThemeExtension on BuildContext {
  AppThemeColors get appColors => AppThemeColors();
  AppThemeSpacing get spacing => AppThemeSpacing();
  AppThemeRadius get radius => AppThemeRadius();
}

class AppStyles {
  static const AppStyles _instance = AppStyles._();
  factory AppStyles() => _instance;
  const AppStyles._();
  
  ButtonStyle get primaryButton => AppTheme.primaryButtonStyle;
}

final appStyles = AppStyles(); 