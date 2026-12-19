import 'package:flutter/material.dart';
import 'attendance.dart';
import 'editstudent.dart';
import 'marks.dart';

class StudentDetailsPage extends StatelessWidget {
  const StudentDetailsPage({super.key});

  static const students = [
    {
      'name': 'Sanjana Sejal',
      'class': 'Grade 10',
      'rollNo': '2',
      'gender': 'Female',
      'dateOfBirth': '12/02/2008',
      'phone': '9876543210',
      'address':
          '456 Main St,  \n                                 City, Country',
    },
    {
      'name': 'Rithikha R',
      'class': 'Grade 9',
      'rollNo': '3',
      'gender': 'Female',
      'dateOfBirth': '11/04/2009',
      'phone': '9876543210',
      'address':
          '789 Main St, \n                                 City, Country',
    },
    {
      'name': 'Harishma R',
      'class': 'Grade 8',
      'rollNo': '6',
      'gender': 'Female',
      'dateOfBirth': '01/11/2010',
      'phone': '9876543210',
      'address':
          '314 Main St, \n                                 City, Country',
    },
    {
      'name': 'Kowshi',
      'class': 'Grade 7',
      'rollNo': '7',
      'gender': 'Female',
      'dateOfBirth': '07/02/2011',
      'phone': '9876543210',
      'address':
          '156 Main St, \n                                 City, Country',
    },
  ];

  static final Map<String, Map<DateTime, AttendanceStatus>> attendanceByRollNo =
      {
        '2': {
          DateTime(2026, 11, 2): AttendanceStatus.absent,
          DateTime(2026, 11, 3): AttendanceStatus.present,
          DateTime(2026, 11, 4): AttendanceStatus.absent,
          DateTime(2026, 11, 5): AttendanceStatus.present,
          DateTime(2026, 11, 6): AttendanceStatus.absent,
        },
        '3': {
          DateTime(2026, 11, 1): AttendanceStatus.present,
          DateTime(2026, 11, 2): AttendanceStatus.present,
          DateTime(2026, 11, 4): AttendanceStatus.absent,
          DateTime(2026, 11, 5): AttendanceStatus.present,
          DateTime(2026, 11, 6): AttendanceStatus.absent,
        },
        '6': {
          DateTime(2026, 11, 1): AttendanceStatus.present,
          DateTime(2026, 11, 2): AttendanceStatus.absent,
          DateTime(2026, 11, 4): AttendanceStatus.present,
          DateTime(2026, 11, 5): AttendanceStatus.present,
          DateTime(2026, 11, 6): AttendanceStatus.present,
        },
        '7': {
          DateTime(2026, 11, 2): AttendanceStatus.absent,
          DateTime(2026, 11, 4): AttendanceStatus.present,
          DateTime(2026, 11, 5): AttendanceStatus.present,
          DateTime(2026, 11, 6): AttendanceStatus.absent,
        },
      };

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.map((part) => part[0].toUpperCase()).take(2).join();
  }

  Widget _dashboardButton(
    IconData icon,
    String label,
    String width,
    Color color, {
    VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: double.tryParse(width) ?? 120,
      child: ElevatedButton.icon(
        onPressed: onPressed ?? () {},
        icon: Icon(icon),
        label: Text(label),
        style: ElevatedButton.styleFrom(backgroundColor: color),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Students')),
      body: Padding(
        padding: const EdgeInsets.only(top: 60),

        child: PageView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: students.length,
          itemBuilder: (context, index) {
            final student = students[index];
            final name = student['name']!;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        child: Text(
                          _initials(name),
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Class: ${student['class']} | Roll No: ${student['rollNo']}',
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Gender  :                 ${student['gender']}',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Date of Birth  :        ${student['dateOfBirth']}',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Phone  :                  ${student['phone']}',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),

                      Text(
                        'Address  :               ${student['address']}',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 35),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _dashboardButton(
                      Icons.edit,
                      'Edit student',
                      '350',

                      const Color.fromARGB(255, 190, 153, 197),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                EditStudentPage(student: student),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 25),

                    _dashboardButton(
                      Icons.fact_check,
                      'Attendance',
                      '350',
                      const Color.fromARGB(255, 190, 153, 197),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AttendancePage(
                              studentName: name,
                              attendance:
                                  attendanceByRollNo[student['rollNo']!] ?? {},
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 25),

                    _dashboardButton(
                      Icons.bar_chart,
                      'Marks',
                      '350',
                      const Color.fromARGB(255, 190, 153, 197),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MarksPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
