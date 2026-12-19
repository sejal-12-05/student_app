import 'dart:math' as math;

import 'package:flutter/material.dart';

class StudentAttendancePage extends StatelessWidget {
  final String count;

  const StudentAttendancePage({super.key, this.count = '0'});

  static const students = [
    _Student(
      name: 'Sanjana Sejal',
      className: '10',
      rollNo: '103',
      isBoy: false,
      present: 16,
      total: 20,
    ),
    _Student(
      name: 'Rithikha',
      className: '9',
      rollNo: '104',
      isBoy: false,
      present: 19,
      total: 20,
    ),
    _Student(
      name: 'Harishma',
      className: '9',
      rollNo: '104',
      isBoy: false,
      present: 20,
      total: 20,
    ),
    _Student(
      name: 'Kowshi',
      className: '9',
      rollNo: '104',
      isBoy: false,
      present: 14,
      total: 20,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Attendance')),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: students.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final student = students[index];

          return ListTile(
            leading: Icon(
              student.isBoy ? Icons.boy : Icons.girl,
              color: student.isBoy ? Colors.blue : Colors.pink,
              size: 50,
            ),
            title: Text(student.name),
            subtitle: Text(
              'Class: ${student.className} | Roll no: ${student.rollNo}',
            ),
            trailing: AttendanceDonut(
              present: student.present,
              total: student.total,
            ),
          );
        },
      ),
    );
  }
}

class _Student {
  final String name;
  final String className;
  final String rollNo;
  final bool isBoy;
  final int present;
  final int total;

  const _Student({
    required this.name,
    required this.className,
    required this.rollNo,
    required this.isBoy,
    required this.present,
    required this.total,
  });
}

class AttendanceDonut extends StatelessWidget {
  final int present;
  final int total;

  const AttendanceDonut({
    super.key,
    required this.present,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final safeTotal = total > 0 ? total : 0;
    final safePresent = present.clamp(0, safeTotal);
    final percentage = safeTotal == 0
        ? 0
        : (safePresent * 100 / safeTotal).round();

    final color = percentage >= 75 ? Colors.green : Colors.orange;

    return Semantics(
      label: '$percentage% attendance',
      child: SizedBox(
        width: 52,
        height: 52,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: _DonutPainter(
                percentage: safeTotal == 0 ? 0 : safePresent / safeTotal,
                color: color,
              ),
            ),
            Center(
              child: Text(
                '$percentage%',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final double percentage;
  final Color color;

  const _DonutPainter({required this.percentage, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 6.0;
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(strokeWidth / 2);

    final backgroundPaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(arcRect, 0, 2 * math.pi, false, backgroundPaint);
    canvas.drawArc(
      arcRect,
      -math.pi / 2,
      2 * math.pi * percentage,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) {
    return oldDelegate.percentage != percentage || oldDelegate.color != color;
  }
}
