import 'package:flutter/material.dart';

class classesPage extends StatelessWidget {
  const classesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Classes')),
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
                  '',
                  const Color.fromARGB(255, 142, 202, 230),
                ),
                _dashboardTile(
                  context,
                  Icons.science,
                  'CHEMISTRY',
                  '',
                  const Color.fromARGB(147, 186, 243, 121),
                ),

                _dashboardTile(
                  context,
                  Icons.biotech,
                  'BIOLOGY',
                  '',
                  const Color.fromARGB(134, 244, 119, 161),
                ),
                _dashboardTile(
                  context,
                  Icons.auto_stories,
                  'ENGLISH',
                  '',
                  const Color.fromARGB(184, 243, 232, 131),
                ),
                _dashboardTile(
                  context,
                  Icons.architecture,
                  'MATHS',
                  '',
                  const Color.fromARGB(172, 230, 177, 237),
                ),
                _dashboardTile(
                  context,
                  Icons.account_balance,
                  'HISTORY',
                  '',
                  const Color.fromARGB(236, 238, 163, 161),
                ),
                _dashboardTile(
                  context,
                  Icons.public,
                  'GEOGRAPHY',
                  '',
                  const Color.fromARGB(184, 249, 178, 131),
                ),
                _dashboardTile(
                  context,
                  Icons.how_to_vote,
                  'CIVICS',
                  '',
                  const Color.fromARGB(184, 183, 241, 229),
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
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32),
            const SizedBox(height: 8),
            Text(title),
            Text(value, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    ),
  );
}
