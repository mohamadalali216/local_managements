import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Extension على DateTime لإضافة وظائف خاصة بالتواريخ
extension DateOnlyComparison on DateTime {
  /// تحسب عدد الأيام المتبقية للأرشفة
  /// إذا الفرق أكبر من 0 → "ستتم أرشفته غداً"
  /// إذا الفرق <= 0 → "ستتم أرشفته اليوم"
  String get calculateArchiveDays {
    final daysLeft = 1 - DateTime.now().difference(this).inDays;
    return daysLeft > 0 ? 'ستتم أرشفته غداً' : 'ستتم أرشفته اليوم';
  }

  /// تتحقق إذا التاريخ هو اليوم أو قبل اليوم الحالي
  bool get isNowOrBefore {
    final today = DateTime.now();
    final currentDate = DateTime(today.year, today.month, today.day);
    final targetDate = DateTime(year, month, day);

    return targetDate.isBefore(currentDate) || targetDate.isAtSameMomentAs(currentDate);
  }
}

/// Extension على String? للتحقق من النصوص الفارغة أو null
extension StringExtension on String? {
  /// ترجع true إذا النص null أو فارغ
  bool get isNullOrEmpty {
    return !(this != null && this!.isNotEmpty);
  }
}

/// Extension على String لإضافة وظائف تحويل ومعالجة النصوص
extension StringParser on String {
  /// يحول حالة المشروع إلى لون معين حسب النص
  Color toActiveProjectColor() {
    return switch (this) {
      'نشط جدا' => AppTheme.primaryColor,
      'نشط' => AppTheme.primaryColor.withAlpha(150),
      'خامد' => AppTheme.secondaryColor,
      'متوقف' => AppTheme.errorColor,
      _ => Colors.transparent,
    };
  }

  /// يحول snake_case إلى UpperCamelCase
  String toUpperCamelCase() {
    return split('_')
        .map(
          (word) => word.isNotEmpty ? word[0].toUpperCase() + word.substring(1).toLowerCase() : '',
        )
        .join();
  }

  /// يحول snake_case إلى lowerCamelCase
  String toLowerCamelCase() {
    String upperCamel = toUpperCamelCase();
    return upperCamel.isNotEmpty ? upperCamel[0].toLowerCase() + upperCamel.substring(1) : '';
  }

  /// يحول UpperCamelCase أو lowerCamelCase إلى snake_case
  String toSnakeCase() {
    return replaceAllMapped(
      RegExp(r'([a-z])([A-Z])'),
      (match) => "${match[1]}_${match[2]}",
    ).toLowerCase();
  }

  /// يحول نص Hex إلى Color
  Color toColor() {
    String hashColor = replaceAll("#", "0xff");
    return Color(int.parse(hashColor));
  }

  /// يحول Unicode string إلى نص عادي
  String parseUnicode() {
    return split("\\u").length == 1
        ? this
        : String.fromCharCodes([int.parse(split('\\u').last, radix: 16)]);
  }

  /// يحول نص بصيغة rgb(r,g,b) إلى Color
  Color parseRgbString() {
    List<String> values = replaceAll("rgb(", "").replaceAll(")", "").split(",");
    int r = int.parse(values[0].trim());
    int g = int.parse(values[1].trim());
    int b = int.parse(values[2].trim());

    return Color.fromARGB(255, r, g, b); // Full opacity
  }

  /// يحول النص إلى double إذا ممكن
  double toDouble() {
    return double.tryParse(this) ?? 0;
  }

  /// يحول صيغة "ساعات:دقائق" إلى نص منسق بالأيام والدقائق
  String toHoursMinutes() {
    final parts = split(':');
    if (parts.length != 2) return this;

    final totalHours = int.tryParse(parts[0]) ?? 0;
    final minutes = int.tryParse(parts[1]) ?? 0;

    final extraHours = minutes ~/ 60;
    final normalizedMinutes = minutes % 60;
    final normalizedHours = totalHours + extraHours;
    final normalizedDays = normalizedHours ~/ 8;

    return "$normalizedDays يوم${normalizedMinutes == 0 ? '' : '  -  $normalizedMinutes دقيقة'}";
  }
}

/// Extension على Color لإضافة تحويلات خاصة بالألوان
extension ColorParser on Color {
  /// يحول اللون إلى Hex string
  String toHex() {
    return toARGB32().toRadixString(16).replaceRange(0, 2, "#");
  }
}
