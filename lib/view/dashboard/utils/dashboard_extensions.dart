import 'package:flutter/material.dart';
import 'package:RegisterMyPlayOwner/view/dashboard/constants/dashboard_constants.dart';

// Extension for spacing
extension SpacingExtension on num {
  SizedBox get width => SizedBox(width: toDouble());
  SizedBox get height => SizedBox(height: toDouble());
}

// Extension for padding
extension PaddingExtension on Widget {
  Widget withPadding([EdgeInsetsGeometry? padding]) => Padding(
        padding: padding ?? const EdgeInsets.all(DashboardConstants.defaultPadding),
        child: this,
      );

  Widget withSymmetricPadding({
    double horizontal = 0.0,
    double vertical = 0.0,
  }) =>
      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: vertical,
        ),
        child: this,
      );
}

// Extension for colors
extension ColorExtension on Color {
  Color darken([double amount = .1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }

  Color lighten([double amount = .1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslLight.toColor();
  }
}

// Extension for strings
extension StringExtension on String {
  String get capitalize =>
      isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';

  String get titleCase => split(' ')
      .map((word) => word.isEmpty ? '' : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
      .join(' ');

  String truncateWithEllipsis(int maxLength) =>
      length <= maxLength ? this : '${substring(0, maxLength)}...';
}

// Extension for date time
extension DateTimeExtension on DateTime {
  String format(String format) {
    try {
      return format
          .replaceAll('yyyy', year.toString().padLeft(4, '0'))
          .replaceAll('MM', month.toString().padLeft(2, '0'))
          .replaceAll('dd', day.toString().padLeft(2, '0'))
          .replaceAll('HH', hour.toString().padLeft(2, '0'))
          .replaceAll('mm', minute.toString().padLeft(2, '0'))
          .replaceAll('ss', second.toString().padLeft(2, '0'));
    } catch (e) {
      return toString();
    }
  }

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '$years year${years > 1 ? 's' : ''} ago';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }
}

// Extension for context
extension ContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;
  double get statusBarHeight => MediaQuery.of(this).padding.top;
  double get bottomInset => MediaQuery.of(this).viewInsets.bottom;
  double get safeAreaHeight =>
      height - statusBarHeight - (kBottomNavigationBarHeight);

  void showSnackBar({
    required String message,
    Color? backgroundColor,
    Duration? duration,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor ?? DashboardConstants.primaryColor,
        duration: duration ?? const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DashboardConstants.buttonRadius),
        ),
      ),
    );
  }

  void showErrorSnackBar(String message) {
    showSnackBar(
      message: message,
      backgroundColor: DashboardConstants.errorColor,
    );
  }

  void showSuccessSnackBar(String message) {
    showSnackBar(
      message: message,
      backgroundColor: DashboardConstants.successColor,
    );
  }
}

// Extension for iterables
extension IterableExtension<T> on Iterable<T> {
  T? firstWhereOrNull(bool Function(T) test) {
    try {
      return firstWhere(test);
    } catch (e) {
      return null;
    }
  }

  Iterable<T> distinctBy<U>(U Function(T) keyOf) {
    final keys = <U>{};
    return where((element) => keys.add(keyOf(element)));
  }
}

// Extension for scroll controllers
extension ScrollControllerExtension on ScrollController {
  void onBottomReached(VoidCallback onReached,
      {double threshold = 200.0}) {
    addListener(() {
      final maxScroll = position.maxScrollExtent;
      final currentScroll = position.pixels;
      if (maxScroll - currentScroll <= threshold) {
        onReached();
      }
    });
  }
}
