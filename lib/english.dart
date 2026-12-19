import 'package:flutter/material.dart';

const Map<String, List<String>> englishTimetable = {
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
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => TeacherTimetablePage(
        subject: subject,
        teacher: teacher,
        timetable: timetable,
      ),
    ),
  );
}

class TeacherTimetablePage extends StatefulWidget {
  const TeacherTimetablePage({
    super.key,
    required this.subject,
    required this.teacher,
    required this.timetable,
  });

  final String subject;
  final String teacher;
  final Map<String, List<String>> timetable;

  @override
  State<TeacherTimetablePage> createState() => _TeacherTimetablePageState();
}

class _TeacherTimetablePageState extends State<TeacherTimetablePage> {
  static const days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  late String selectedDay;

  @override
  void initState() {
    super.initState();
    selectedDay = days[DateTime.now().weekday - 1];
  }

  @override
  Widget build(BuildContext context) {
    final lessons = widget.timetable[selectedDay] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text('${widget.subject} — ${widget.teacher}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Subject: ${widget.subject}'),
            const SizedBox(height: 12),
            DropdownButton<String>(
              value: selectedDay,
              isExpanded: true,
              items: days
                  .map((day) => DropdownMenuItem(value: day, child: Text(day)))
                  .toList(),
              onChanged: (day) {
                if (day != null) {
                  setState(() => selectedDay = day);
                }
              },
            ),
            const SizedBox(height: 8),
            Expanded(
              child: lessons.isEmpty
                  ? Center(
                      child: Text('No classes scheduled for $selectedDay.'),
                    )
                  : ListView(
                      children: lessons
                          .map((lesson) => ListTile(title: Text(lesson)))
                          .toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
