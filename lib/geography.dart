import 'package:flutter/material.dart';

const Map<String, List<String>> geographyTimetable = {
  'Monday': [
    '9:00 AM - 10:00 AM — Class 10A',
    '10:00 AM - 11:00 AM — Class 7B',
    '1:00 PM - 2:00 PM — Class 8C',
    '3:00 PM - 4:00 PM — Class 9D',
  ],
  'Tuesday': [
    '11:00 AM - 12:00 PM — Class 10C',
    '1:00 PM - 2:00 PM — Class 9E',
    '3:00 PM - 4:00 PM — Class 7E',
  ],
  'Wednesday': [
    '9:00 AM - 10:00 AM — Class 8A',
    '2:00 PM - 3:00 PM — Class 7E',
    '4:00 PM - 5:00 PM — Class 9F',
  ],
  'Thursday': [
    '10:00 AM - 11:00 AM — Class 7B',
    '3:00 PM - 4:00 PM — Class 10F',
  ],
  'Friday': [
    '9:00 AM - 10:00 AM — Class 10D',
    '11:00 AM - 12:00 PM — Class 7C',
    '1:00 PM - 2:00 PM — Class 9E',
    '4:00 PM - 5:00 PM — Class 8G',
  ],
  'Saturday': [],
  'Sunday': [],
};

void showTeacherTimetable(
  BuildContext context, {
  required String subject,
  required String teacher,
  required Map<String, List<String>> timetable,
}) {
  const days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  var selectedDay = days[DateTime.now().weekday - 1];

  showDialog<void>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setState) {
        final lessons = timetable[selectedDay] ?? [];

        return AlertDialog(
          title: Text('$subject Teacher — $teacher'),
          content: SizedBox(
            width: 350,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Subject: $subject'),
                const SizedBox(height: 12),
                DropdownButton<String>(
                  value: selectedDay,
                  isExpanded: true,
                  items: days
                      .map(
                        (day) => DropdownMenuItem(value: day, child: Text(day)),
                      )
                      .toList(),
                  onChanged: (day) {
                    if (day != null) {
                      setState(() => selectedDay = day);
                    }
                  },
                ),
                const SizedBox(height: 8),
                if (lessons.isEmpty)
                  Text('No classes scheduled for $selectedDay.')
                else
                  SizedBox(
                    height: 220,
                    child: ListView(
                      shrinkWrap: true,
                      children: lessons
                          .map(
                            (lesson) => ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(lesson),
                            ),
                          )
                          .toList(),
                    ),
                  ),
              ],
            ),
          ),
          
        );
      },
    ),
  );
}
