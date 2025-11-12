import 'package:intl/intl.dart';

class AppConstants {
  static const String appName = 'Heyaka Stitchery';
  static const String appVersion = '1.0.0';
  
  // Product types
  static const List<String> productTypes = [
    'blanket',
    'toys',
    'gloves',
    'hats',
  ];

  // Order statuses
  static const List<String> orderStatuses = [
    'pending',
    'processing',
    'shipped',
    'delivered',
  ];
}

class Formatters {
  static String formatCurrency(double amount) {
    return '\$${amount.toStringAsFixed(2)}';
  }

  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  static String formatDateTime(DateTime dateTime) {
    return DateFormat('MMM dd, yyyy - hh:mm a').format(dateTime);
  }

  static String formatOrderStatus(String status) {
    return status[0].toUpperCase() + status.substring(1);
  }

  static String capitalizeFirstLetter(String text) {
    return text[0].toUpperCase() + text.substring(1);
  }
}
