import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

String getSalonOpenStatus(List<WorkHoursStruct> salonWorkHours) {
  final now = DateTime.now();
  final weekdayName = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ][now.weekday - 1];

  // Try to find today's work entry
  WorkHoursStruct? today;
  for (final w in salonWorkHours) {
    if (w.weekName == weekdayName) {
      today = w;
      break;
    }
  }

  if (today == null || today.status == 'Closed') return 'Closed';

  try {
    final openParts = today.from.split(':');
    final closeParts = today.to.split(':');

    final openTime = DateTime(now.year, now.month, now.day,
        int.tryParse(openParts[0]) ?? 0, int.tryParse(openParts[1]) ?? 0);
    final closeTime = DateTime(now.year, now.month, now.day,
        int.tryParse(closeParts[0]) ?? 0, int.tryParse(closeParts[1]) ?? 0);

    if (now.isAfter(openTime) && now.isBefore(closeTime)) {
      return 'Open';
    } else {
      return 'Closed';
    }
  } catch (e) {
    // Handle any parsing errors
    return 'Closed';
  }
}

String getTodayClosingTimeText(List<WorkHoursStruct> workHours) {
  final now = DateTime.now();
  final today = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ][now.weekday - 1];

  final todayHours = workHours.firstWhere(
    (day) => day.weekName == today,
    orElse: () => WorkHoursStruct(
      weekName: today,
      status: 'Closed',
      from: '',
      to: '',
    ),
  );

  if (todayHours.status != 'Open' || todayHours.to.isEmpty) {
    return 'Closed today';
  }

  return 'Open until ${todayHours.to}';
}

List<String> searchResultsCities(
  List<String> cities,
  List<String> results,
) {
  return results.isNotEmpty ? results : cities;
}

List<String> generateTimeSlots() {
  final List<String> timeSlots = [];

  for (int hour = 9; hour <= 23; hour++) {
    for (int minute = 0; minute < 60; minute += 15) {
      if (hour == 23 && minute > 0) break; // Stop after 23:00

      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : hour;
      final displayMinute = minute.toString().padLeft(2, '0');

      timeSlots.add('$displayHour:$displayMinute $period');
    }
  }

  return timeSlots;
}

int durationToMinutes(String duration) {
  duration = duration.toLowerCase();
  int totalMinutes = 0;

  // Handle hours (supports "hr", "hour", with/without 's')
  if (duration.contains('hr') || duration.contains('hour')) {
    final hourMatch = RegExp(r'(\d+)\s*(?:hrs?|hours?)').firstMatch(duration);
    if (hourMatch != null) {
      totalMinutes += int.parse(hourMatch.group(1)!) * 60;
    }
  }

  // Handle minutes
  final minuteMatch = RegExp(r'(\d+)\s*mins?').firstMatch(duration);
  if (minuteMatch != null) {
    totalMinutes += int.parse(minuteMatch.group(1)!);
  }

  return totalMinutes;
}

String minutesToDuration(double totalMinutes) {
  if (totalMinutes < 0) {
    return "0 mins";
  }

  // If less than 60 minutes, return in minutes only
  if (totalMinutes < 60) {
    return '$totalMinutes ${totalMinutes == 1 ? 'min' : 'mins'}';
  }

  // Calculate hours and remaining minutes
  final hours = totalMinutes ~/ 60;
  final minutes = totalMinutes % 60;

  // Format based on whether there are remaining minutes
  if (minutes == 0) {
    return '$hours ${hours == 1 ? 'hr' : 'hrs'}';
  } else {
    return '$hours ${hours == 1 ? 'hr' : 'hrs'} $minutes ${minutes == 1 ? 'min' : 'mins'}';
  }
}

double minutes(String duration) {
  duration = duration.toLowerCase();
  double totalMinutes = 0;

  // Check for hours and convert to minutes
  final hourMatch =
      RegExp(r'(\d+(\.\d+)?)\s*(hr|hrs|hour|hours)').firstMatch(duration);
  if (hourMatch != null) {
    totalMinutes += double.parse(hourMatch.group(1)!) * 60;
  }

  // Check for minutes
  final minuteMatch =
      RegExp(r'(\d+(\.\d+)?)\s*(min|mins)').firstMatch(duration);
  if (minuteMatch != null) {
    totalMinutes += double.parse(minuteMatch.group(1)!);
  }

  return totalMinutes;
}

String generateTimeRange(
  String startTime,
  double totalMinutes,
) {
  final timeFormat = DateFormat('hh:mm a');
  final startDateTime = timeFormat.parse(startTime);

  // Calculate end time
  final endDateTime =
      startDateTime.add(Duration(minutes: totalMinutes.round()));

  // Format both times
  final startStr = timeFormat.format(startDateTime);
  final endStr = timeFormat.format(endDateTime);

  return '$startStr - $endStr';
}

bool isLastItem(
  int currentIndex,
  int totalItems,
) {
  return currentIndex == totalItems - 1;
}

DateTime getLastMonthDateTime(DateTime inputDate) {
  int year = inputDate.year;
  int month = inputDate.month;

  if (month == 1) {
    year--;
    month = 12;
  } else {
    month--;
  }
  return DateTime(year, month);
}

DateTime getNextMonthDateTime(DateTime inputDate) {
  int year = inputDate.year;
  int month = inputDate.month;

  if (month == 12) {
    year++;
    month = 1;
  } else {
    month++;
  }
  return DateTime(year, month);
}

List<CalendarDayStruct> getCalendarForMonth(DateTime inputDate) {
  List<CalendarDayStruct> calendar = [];

  // Start by finding the first day of the current month
  DateTime firstOfMonth = DateTime(inputDate.year, inputDate.month, 1);

  // Find the last day of the current month
  DateTime lastOfMonth = DateTime(inputDate.year, inputDate.month + 1, 0);

  // Find the first Monday on or before the first of the month
  DateTime startCalendar =
      firstOfMonth.subtract(Duration(days: firstOfMonth.weekday - 1));

  // Find the last Sunday after the end of the month
  DateTime endCalendar = lastOfMonth.weekday == 7
      ? lastOfMonth
      : lastOfMonth.add(Duration(days: 7 - lastOfMonth.weekday));

  // Populate the calendar
  for (DateTime date = startCalendar;
      date.isBefore(endCalendar.add(Duration(days: 1)));
      date = date.add(Duration(days: 1))) {
    bool isPreviousMonth = date.isBefore(firstOfMonth);
    bool isNextMonth = date.isAfter(lastOfMonth);

    CalendarDayStruct dayStruct = CalendarDayStruct(
        calendarDate: date,
        isPreviousMonth: isPreviousMonth,
        isNextMonth: isNextMonth);

    calendar.add(dayStruct);
  }
  return calendar;
}

List<DocumentReference> generateListOfUsers(
  DocumentReference authUser,
  DocumentReference otherUser,
) {
  return [authUser, otherUser];
}

String getAverageRating(List<int> ratings) {
  if (ratings.isEmpty) return "0.0";

  int total = ratings.reduce((a, b) => a + b);
  double average = total / ratings.length.toDouble();
  return average.toStringAsFixed(1); // always shows 1 decimal place
}

String getFirstLetter(String word) {
  if (word.isEmpty) return '';
  return word[0];
}

double getAverageRatingNumber(List<int> ratings) {
  if (ratings.isEmpty) return 0.0;

  int total = ratings.reduce((a, b) => a + b);
  return total / ratings.length;
}

double formatToDouble(int rating) {
  return rating.toDouble();
}

double getRatingProgress(
  List<int> filteredRatings,
  int totalCount,
) {
  if (totalCount == 0) return 0.0;
  return filteredRatings.length / totalCount;
}

int? intOrNull(int value) {
  return value == 0 ? null : value;
}

List<SalonsRecord> searchResults(
  List<SalonsRecord> salons,
  List<SalonsRecord> results,
) {
  return results.isNotEmpty ? results : salons;
}
