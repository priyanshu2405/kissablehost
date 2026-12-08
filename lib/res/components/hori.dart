import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HorizontalWeekPicker extends StatefulWidget {
  const HorizontalWeekPicker({super.key});

  @override
  _HorizontalWeekPickerState createState() => _HorizontalWeekPickerState();
}

class _HorizontalWeekPickerState extends State<HorizontalWeekPicker> {
  DateTime selectedDate = DateTime.now();
  DateTime currentWeekStart = DateTime.now();

  @override
  void initState() {
    super.initState();
    // Start week from Sunday
    currentWeekStart = DateTime.now().subtract(
      Duration(days: DateTime.now().weekday % 7),
    );
    selectedDate = DateTime.now();
  }

  List<DateTime> getWeekDates() {
    return List.generate(
      7,
      (index) => currentWeekStart.add(Duration(days: index)),
    );
  }

  void nextWeek() {
    setState(() {
      currentWeekStart = currentWeekStart.add(Duration(days: 7));
    });
  }

  void prevWeek() {
    setState(() {
      currentWeekStart = currentWeekStart.subtract(Duration(days: 7));
    });
  }

  bool isCurrentWeek(DateTime date) {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday % 7));
    final weekEnd = weekStart.add(Duration(days: 6));
    // Only highlight the real current week
    return date.isAfter(weekStart.subtract(Duration(days: 1))) &&
        date.isBefore(weekEnd.add(Duration(days: 1)));
  }

  @override
  Widget build(BuildContext context) {
    final weekDates = getWeekDates();
    final isPrevEnabled = currentWeekStart.isAfter(
      DateTime.now().subtract(Duration(days: DateTime.now().weekday % 7)),
    );

    return Column(
      children: [
        // Week navigation
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: Text(
                "<",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w100,
                  color: isPrevEnabled
                      ? Colors.black
                      : Colors.grey, // color change
                ),
              ),
              onPressed: isPrevEnabled ? prevWeek : null,
            ),

            Text(
              DateFormat('MMMM yyyy').format(currentWeekStart),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            IconButton(
              icon: Text(
                ">",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w100),
              ),
              onPressed: nextWeek,
            ),
          ],
        ),

        SizedBox(height: 10),

        // Weekdays
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: weekDates.length,
            itemBuilder: (context, index) {
              final date = weekDates[index];
              final isSelected =
                  selectedDate.day == date.day &&
                  selectedDate.month == date.month &&
                  selectedDate.year == date.year;

              final highlightCurrentWeek = isCurrentWeek(date);

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDate = date;
                  });
                },
                child: Container(
                  width: 50,
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.pink
                        : highlightCurrentWeek
                        ? Colors.white.withOpacity(0.2)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat('E').format(date),
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : highlightCurrentWeek
                              ? Colors.grey[900]
                              : Colors.grey[700],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        date.day.toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isSelected
                              ? Colors.white
                              : highlightCurrentWeek
                              ? Colors.grey[900]
                              : Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
