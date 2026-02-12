import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class Utils {
  static Color? stringToColor(String color) {
    final hex = int.tryParse(color.substring(6, 16));
    if (hex == null) return null;
    return Color(hex);
  }

  static Future<String> determineInitialRoute() async {
    final prefs = await SharedPreferences.getInstance();
    final isLogin = prefs.getBool("is_login") ?? false;
    if (isLogin) {
      return '/bottomBar';
    } else {
      return '/signin';
    }
  }

  // from '22-Nov-2024' to 2024-11-22 00:00:00.000

  static DateTime stringToDate(String dateString) {
    DateFormat format = DateFormat('dd-MMM-yyyy');
    DateTime parsedDate = format.parse(dateString);
    return parsedDate;
  }

  static bool checkIsDateToday(String dateString) {
    final date = stringToDate(dateString);
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}
