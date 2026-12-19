import 'package:flutter/material.dart';

class StudentMark {
  const StudentMark({
    required this.name,
    required this.rollNo,
    required this.className,
    required this.marks,
  });

  final String name;
  final String rollNo;
  final String className;
  final Map<String, double> marks;
}

class MarksPage extends StatefulWidget {
  const MarksPage({super.key});

  @override
  State<MarksPage> createState() => _MarksPageState();
}

class _MarksPageState extends State<MarksPage> {
  static const tests = ['Unit Test 1', 'Midterm', 'Final Exam'];
  static const classes = [
    'All Classes',
    'Grade 7',
    'Grade 8',
    'Grade 9',
    'Grade 10',
  ];

  static const students = [
    StudentMark(
      name: 'Sanjana Sejal',
      rollNo: '2',
      className: 'Grade 10',
      marks: {
        'Unit Test 1': 78 / 100,
        'Midterm': 81 / 100,
        'Final Exam': 85 / 100,
      },
    ),
    StudentMark(
      name: 'Rithikha R',
      rollNo: '3',
      className: 'Grade 9',
      marks: {
        'Unit Test 1': 54 / 100,
        'Midterm': 70 / 100,
        'Final Exam': 88 / 100,
      },
    ),
    StudentMark(
      name: 'Harishma R',
      rollNo: '6',
      className: 'Grade 8',
      marks: {
        'Unit Test 1': 86 / 100,
        'Midterm': 48 / 100,
        'Final Exam': 71 / 100,
      },
    ),
    StudentMark(
      name: 'Kowshi',
      rollNo: '7',
      className: 'Grade 7',
      marks: {
        'Unit Test 1': 59 / 100,
        'Midterm': 83 / 100,
        'Final Exam': 69 / 100,
      },
    ),
  ];

  String _selectedClass = 'All Classes';
  String _selectedTest = tests.first;

  Color _markColor(int mark) {
    if (mark >= 80) return Colors.green;
    if (mark >= 70) return Colors.blue;
    if (mark >= 50) return Colors.amber;
    return Colors.red;
  }

  String _initials(String name) {
    return name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part[0].toUpperCase())
        .join();
  }

  @override
  Widget build(BuildContext context) {
    final visibleStudents = students
        .where(
          (student) =>
              _selectedClass == 'All Classes' ||
              student.className == _selectedClass,
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Student Marks')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  value: _selectedClass,
                  decoration: const InputDecoration(
                    labelText: 'Select class',
                    border: OutlineInputBorder(),
                  ),
                  items: classes
                      .map(
                        (className) => DropdownMenuItem(
                          value: className,
                          child: Text(className),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedClass = value);
                    }
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _selectedTest,
                  decoration: const InputDecoration(
                    labelText: 'Select test',
                    border: OutlineInputBorder(),
                  ),
                  items: tests
                      .map(
                        (test) =>
                            DropdownMenuItem(value: test, child: Text(test)),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedTest = value);
                    }
                  },
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Student',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text('Marks', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: visibleStudents.isEmpty
                ? const Center(child: Text('No students in this class.'))
                : ListView.separated(
                    itemCount: visibleStudents.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final student = visibleStudents[index];
                      final mark = ((student.marks[_selectedTest] ?? 0) * 100)
                          .round();
                      final color = _markColor(mark);

                      return ListTile(
                        leading: CircleAvatar(
                          child: Text(_initials(student.name)),
                        ),
                        title: Text(student.name),
                        subtitle: Text(
                          '${student.className} | Roll No: ${student.rollNo}',
                        ),
                        trailing: Container(
                          width: 80,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '$mark/100',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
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
