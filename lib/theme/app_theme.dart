import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// 应用全局主题配置
///
/// 集中管理应用的颜色、字体、格式化工具等公共常量，
/// 确保视觉风格一致性，便于主题切换与维护。
class AppTheme {
  AppTheme._();

  // —— 颜色常量 ——

  /// 主色调（深靛蓝色）：AppBar、主要按钮
  static const primaryColor = Color(0xFF1A237E);

  /// 强调色（亮绿色）：成功状态、收入高亮
  static const accentColor = Color(0xFF00C853);

  /// 页面背景色（浅灰）
  static const backgroundColor = Color(0xFFF5F7FA);

  /// 卡片背景色（白色）
  static const cardColor = Colors.white;

  /// 主文本颜色（深灰黑）
  static const textPrimary = Color(0xFF212121);

  /// 次要文本颜色（灰色）
  static const textSecondary = Color(0xFF757575);

  /// 占位符文本颜色（浅灰）
  static const hintColor = Color(0xFFBDBDBD);

  /// 收入类交易颜色（绿色）
  static const incomeColor = Color(0xFF00C853);

  /// 支出类交易颜色（红色）
  static const expenseColor = Color(0xFFFF5252);

  /// 表面/分隔区域颜色
  static const surfaceColor = Color(0xFFF5F5F5);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: const TextStyle(color: hintColor),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: textSecondary,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: surfaceColor,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  static final NumberFormat _amountFormat = NumberFormat.currency(
    locale: 'en_US',
    symbol: '',
    decimalDigits: 2,
  );

  static String formatAmount(double amount) {
    return _amountFormat.format(amount).trim();
  }

  static String formatAmountWithSymbol(double amount) {
    return '¥${_amountFormat.format(amount).trim()}';
  }
}