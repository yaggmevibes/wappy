// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class HorizontalCalendar extends StatefulWidget {
  const HorizontalCalendar({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  State<HorizontalCalendar> createState() => _HorizontalCalendarState();
}

class _HorizontalCalendarState extends State<HorizontalCalendar> {
  DateTime selectedDate = DateTime.now();

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _isWeekend(DateTime date) {
    return date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color primaryColor = const Color(0xFF9B2748);
    final Color cardBackgroundColor =
        isDarkMode ? const Color(0xFF1F1F1F) : const Color(0xFFF4F4F4);
    final Color textColor = isDarkMode ? Colors.white : Colors.black87;
    final Color secondaryTextColor =
        isDarkMode ? Colors.white70 : Colors.black54;
    final Color disabledColor =
        isDarkMode ? Colors.grey[800]! : Colors.grey[300]!;
    final Color disabledTextColor =
        isDarkMode ? Colors.grey[500]! : Colors.grey[400]!;

    // Generate dates for next 5 months (~150 days)
    final dates = List.generate(
      150,
      (index) => DateTime.now().add(Duration(days: index)),
    );

    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? 110,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Month & Year title
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 10, bottom: 16),
            child: Text(
              DateFormat('MMMM yyyy').format(selectedDate),
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ),
          // Scrollable calendar row
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: dates.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final date = dates[index];
                final bool isSelected = _isSameDay(date, selectedDate);
                final bool isWeekend = _isWeekend(date);

                return GestureDetector(
                  onTap: isWeekend
                      ? null
                      : () {
                          setState(() {
                            selectedDate = date;
                            FFAppState().selectedDateAppointment = date;
                          });
                        },
                  child: Opacity(
                    opacity: isWeekend ? 0.5 : 1.0,
                    child: Container(
                      width: 60,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: isWeekend
                            ? disabledColor
                            : isSelected
                                ? primaryColor
                                : cardBackgroundColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            DateFormat('d').format(date),
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isWeekend
                                  ? disabledTextColor
                                  : isSelected
                                      ? Colors.white
                                      : textColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('E').format(date),
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: isWeekend
                                  ? disabledTextColor
                                  : isSelected
                                      ? Colors.white
                                      : secondaryTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
