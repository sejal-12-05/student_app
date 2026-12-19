import 'package:flutter/material.dart';

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key, this.onContactSupport});

  final VoidCallback? onContactSupport;

  static const _faqs = [
    (
      question: 'I forgot my password. What should I do?',
      answer:
          'Use the Change Password option if you can sign in. Otherwise, contact your school administrator.',
    ),
    (
      question: 'Where can I check attendance?',
      answer:
          'Open the Attendance section from the app to view attendance information.',
    ),
    (
      question: 'Where can I view marks?',
      answer: 'Open the Marks section from the app to view available marks.',
    ),
    (
      question: 'How do I update my profile?',
      answer:
          'Open Profile and select My Profile to view your profile information.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help and Support')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Frequently Asked Questions',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                for (var i = 0; i < _faqs.length; i++) ...[
                  ExpansionTile(
                    title: Text(_faqs[i].question),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(_faqs[i].answer),
                      ),
                    ],
                  ),
                  if (i < _faqs.length - 1) const Divider(height: 1),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Still need help?',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.support_agent),
              title: const Text('Contact Support'),
              subtitle: const Text('Get help from your school administrator'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                if (onContactSupport != null) {
                  onContactSupport!();
                  return;
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please contact your school administrator.'),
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
