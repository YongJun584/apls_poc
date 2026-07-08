import 'package:flutter/material.dart';

double sizeW(BuildContext context) => MediaQuery.widthOf(context);
double sizeH(BuildContext context) => MediaQuery.heightOf(context);

const Color kGray = Color(0xff6F6F6F);
const Color kLightGray = Color(0xffE1E1E1);
const Color kRed = Color(0xffE53935);
const Color kWhite = Color(0xffffffff);
const Color kBlack = Color(0xff000000);

ValueNotifier<int> countNum = ValueNotifier(0);
void updateScreen() => countNum.value += 1;

const List<String> kWeekdayNames = [
  'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
];

const List<String> kMonthNames = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

String formatDate(DateTime date) {
  final weekday = kWeekdayNames[date.weekday - 1];
  final month = kMonthNames[date.month - 1];
  return '$weekday, $month ${date.day}, ${date.year}';
}

/// Parses dates in the formats: MM/DD/YYYY, MM-DD-YYYY, YYYY-MM-DD, "Mon DD YYYY".
/// Returns null when the input cannot be understood.
DateTime? parseFlexibleDate(String input) {
  final text = input.trim();
  if (text.isEmpty) return null;

  final slashOrDash = RegExp(r'^(\d{1,2})[/-](\d{1,2})[/-](\d{4})$');
  final isoDash = RegExp(r'^(\d{4})-(\d{1,2})-(\d{1,2})$');
  final monthName = RegExp(
    r'^([A-Za-z]{3,9})[ ,]+(\d{1,2})[ ,]+(\d{4})$',
  );

  Match? m = isoDash.firstMatch(text);
  if (m != null) {
    final year = int.parse(m.group(1)!);
    final month = int.parse(m.group(2)!);
    final day = int.parse(m.group(3)!);
    return _safeDate(year, month, day);
  }

  m = slashOrDash.firstMatch(text);
  if (m != null) {
    final month = int.parse(m.group(1)!);
    final day = int.parse(m.group(2)!);
    final year = int.parse(m.group(3)!);
    return _safeDate(year, month, day);
  }

  m = monthName.firstMatch(text);
  if (m != null) {
    final monthText = m.group(1)!.substring(0, 3);
    final monthIndex = kMonthNames.indexWhere(
      (name) => name.toLowerCase() == monthText.toLowerCase(),
    );
    if (monthIndex == -1) return null;
    final day = int.parse(m.group(2)!);
    final year = int.parse(m.group(3)!);
    return _safeDate(year, monthIndex + 1, day);
  }

  return null;
}

DateTime? _safeDate(int year, int month, int day) {
  if (month < 1 || month > 12) return null;
  final date = DateTime(year, month, day);
  if (date.month != month || date.day != day) return null;
  return date;
}

bool isSameOrAfterToday(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final target = DateTime(date.year, date.month, date.day);
  return !target.isBefore(today);
}
