import 'package:flutter/material.dart';
import 'physics.dart' show TeacherTimetablePage, physicsTimetable;
import 'chemistry.dart' show chemistryTimetable;
import 'biology.dart' show biologyTimetable;
import 'maths.dart' show mathsTimetable;
import 'english.dart' show englishTimetable;
import 'history.dart' show historyTimetable;
import 'geography.dart' show geographyTimetable;
import 'civics.dart' show civicsTimetable;

class PhysicsPage extends StatelessWidget {
  const PhysicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TeacherTimetablePage(
      subject: 'Physics',
      teacher: 'Manikandan R',
      timetable: physicsTimetable,
    );
  }
}

class ChemistryPage extends StatelessWidget {
  const ChemistryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TeacherTimetablePage(
      subject: 'Chemistry',
      teacher: 'Nandhakumar S',
      timetable: chemistryTimetable,
    );
  }
}

class BiologyPage extends StatelessWidget {
  const BiologyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TeacherTimetablePage(
      subject: 'Biology',
      teacher: 'Kalyani S',
      timetable: biologyTimetable,
    );
  }
}

class MathsPage extends StatelessWidget {
  const MathsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TeacherTimetablePage(
      subject: 'Maths',
      teacher: 'Meenakshi M',
      timetable: mathsTimetable,
    );
  }
}

class EnglishPage extends StatelessWidget {
  const EnglishPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TeacherTimetablePage(
      subject: 'English',
      teacher: 'Leediyal M',
      timetable: englishTimetable,
    );
  }
}

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TeacherTimetablePage(
      subject: 'History',
      teacher: 'Prabhu D',
      timetable: historyTimetable,
    );
  }
}

class GeographyPage extends StatelessWidget {
  const GeographyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TeacherTimetablePage(
      subject: 'Geography',
      teacher: 'Ramesh S',
      timetable: geographyTimetable,
    );
  }
}

class CivicsPage extends StatelessWidget {
  const CivicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TeacherTimetablePage(
      subject: 'Civics',
      teacher: 'Suresh K',
      timetable: civicsTimetable,
    );
  }
}

class TeachersPage extends StatelessWidget {
  const TeachersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Teachers')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [
                _dashboardTile(
                  context,
                  Icons.bolt,
                  'PHYSICS',
                  'Manikandan R',
                  const Color.fromARGB(255, 142, 202, 230),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PhysicsPage(),
                      ),
                    );
                  },
                ),
                _dashboardTile(
                  context,
                  Icons.science,
                  'CHEMISTRY',
                  'Nandhakumar S',
                  const Color.fromARGB(147, 186, 243, 121),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChemistryPage(),
                      ),
                    );
                  },
                ),
                _dashboardTile(
                  context,
                  Icons.biotech,
                  'BIOLOGY',
                  'Kalyani S',
                  const Color.fromARGB(134, 244, 119, 161),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BiologyPage(),
                      ),
                    );
                  },
                ),
                _dashboardTile(
                  context,
                  Icons.auto_stories,
                  'ENGLISH',
                  'Leediyal M',
                  const Color.fromARGB(184, 243, 232, 131),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EnglishPage(),
                      ),
                    );
                  },
                ),
                _dashboardTile(
                  context,
                  Icons.architecture,
                  'MATHS',
                  'Meenakshi M',
                  const Color.fromARGB(172, 230, 177, 237),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MathsPage(),
                      ),
                    );
                  },
                ),
                _dashboardTile(
                  context,
                  Icons.account_balance,
                  'HISTORY',
                  'Prabhu D',
                  const Color.fromARGB(236, 238, 163, 161),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HistoryPage(),
                      ),
                    );
                  },
                ),
                _dashboardTile(
                  context,
                  Icons.public,
                  'GEOGRAPHY',
                  'Ramesh S',
                  const Color.fromARGB(184, 249, 178, 131),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const GeographyPage(),
                      ),
                    );
                  },
                ),
                _dashboardTile(
                  context,
                  Icons.how_to_vote,
                  'CIVICS',
                  'Suresh K',
                  const Color.fromARGB(184, 183, 241, 229),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CivicsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget _dashboardTile(
  BuildContext context,
  IconData icon,
  String title,
  String value,
  Color color, {
  VoidCallback? onTap,
}) {
  return Card(
    color: color,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 36, color: Colors.blue),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    ),
  );
}
