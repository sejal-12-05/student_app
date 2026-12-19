import 'package:flutter/material.dart';
import 'addstudent.dart';

class StudentsPage extends StatefulWidget {
  const StudentsPage({super.key});

  @override
  State<StudentsPage> createState() => _StudentsPageState();
}

class _StudentsPageState extends State<StudentsPage> {
  bool _isSearching = false;
  final _searchController = TextEditingController();
  final List<Map<String, String>> _students = [
    {'name': 'Sanjana Sejal', 'grade': 'Grade 10', 'rollNo': '2'},
    {'name': 'Rithikha', 'grade': 'Grade 9', 'rollNo': '3'},
    {'name': 'Harishma', 'grade': 'Grade 8', 'rollNo': '6'},
    {'name': 'Kowshi', 'grade': 'Grade 7', 'rollNo': '7'},
  ];

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '';

    final first = parts.first[0].toUpperCase();
    if (parts.length < 2 || parts.last.isEmpty) return first;

    return '$first${parts.last[0].toUpperCase()}';
  }

  Future<void> _updateStudent(int index) async {
    final updatedStudent = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (context) => UpdateStudentPage(
          student: Map<String, String>.from(_students[index]),
        ),
      ),
    );

    if (updatedStudent == null || !mounted) return;
    setState(() {
      _students[index] = updatedStudent;
    });
  }

  Future<void> _deleteStudent(int index) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text('Delete ${_students[index]['name']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete != true || !mounted) return;
    setState(() {
      _students.removeAt(index);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Students',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: _isSearching ? 'Close search' : 'Search',
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                }
              });
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final messenger = ScaffoldMessenger.of(context);
          final newStudent = await Navigator.push<Map<String, String>>(
            context,
            MaterialPageRoute(builder: (context) => const AddStudentPage()),
          );

          if (newStudent == null || !mounted) return;

          setState(() {
            _students.insert(0, newStudent);
            _isSearching = false;
            _searchController.clear();
          });

          messenger.showSnackBar(
            SnackBar(content: Text('${newStudent['name']} added')),
          );
        },
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: Column(
          children: [
            if (_isSearching)
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _searchController,
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Search students',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            Expanded(
              child: ListView(
                children: _students
                    .asMap()
                    .entries
                    .where(
                      (entry) => entry.value['name']!.toLowerCase().contains(
                        _searchController.text.toLowerCase(),
                      ),
                    )
                    .map((entry) {
                      final index = entry.key;
                      final student = entry.value;
                      final name = student['name']!;
                      return ListTile(
                        leading: CircleAvatar(child: Text(_initials(name))),
                        title: Text(name),
                        subtitle: Text(
                          '${student['grade']} | Roll No. ${student['rollNo']}',
                        ),
                        trailing: PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert),
                          onSelected: (action) {
                            if (action == 'update') {
                              _updateStudent(index);
                            } else if (action == 'delete') {
                              _deleteStudent(index);
                            }
                          },
                          itemBuilder: (context) => const [
                            PopupMenuItem(
                              value: 'update',
                              child: Text('Update'),
                            ),
                            PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete'),
                            ),
                          ],
                        ),
                      );
                    })
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UpdateStudentPage extends StatefulWidget {
  const UpdateStudentPage({super.key, required this.student});

  final Map<String, String> student;

  @override
  State<UpdateStudentPage> createState() => _UpdateStudentPageState();
}

class _UpdateStudentPageState extends State<UpdateStudentPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _gradeController;
  late final TextEditingController _rollNoController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.student['name']);
    _gradeController = TextEditingController(text: widget.student['grade']);
    _rollNoController = TextEditingController(text: widget.student['rollNo']);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _gradeController.dispose();
    _rollNoController.dispose();
    super.dispose();
  }

  void _saveStudent() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(context, <String, String>{
      'name': _nameController.text.trim(),
      'grade': _gradeController.text.trim(),
      'rollNo': _rollNoController.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Student')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a name'
                    : null,
              ),
              TextFormField(
                controller: _gradeController,
                decoration: const InputDecoration(labelText: 'Grade'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a grade'
                    : null,
              ),
              TextFormField(
                controller: _rollNoController,
                decoration: const InputDecoration(labelText: 'Roll No.'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a roll number'
                    : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveStudent,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
