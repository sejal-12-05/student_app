import 'package:flutter/material.dart';

class EditStudentPage extends StatefulWidget {
  final Map<String, dynamic> student;

  const EditStudentPage({super.key, required this.student});

  @override
  State<EditStudentPage> createState() => _EditStudentPageState();
}

class _EditStudentPageState extends State<EditStudentPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _rollNumberController = TextEditingController();
  final _classController = TextEditingController();
  final _dateOfBirthController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  String? _gender;

  @override
  void initState() {
    super.initState();

    _nameController.text = widget.student['name']?.toString() ?? '';
    _rollNumberController.text = widget.student['rollNo']?.toString() ?? '';
    _classController.text =
        (widget.student['class'] ?? widget.student['grade'])?.toString() ?? '';
    _dateOfBirthController.text =
        widget.student['dateOfBirth']?.toString() ?? '';
    _phoneController.text = widget.student['phone']?.toString() ?? '';
    _addressController.text = widget.student['address']?.toString() ?? '';

    final gender = widget.student['gender']?.toString();
    if (gender == 'Female' || gender == 'Male' || gender == 'Other') {
      _gender = gender;
    }
  }

  Future<void> _selectDateOfBirth() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(2008),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      _dateOfBirthController.text =
          '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}';
    }
  }


  Widget _textField(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: 'Enter $label',
            border: const OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter $label';
            }
            return null;
          },
        ),
      ],
    );
  }

  void _saveStudent() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(context, {
      'name': _nameController.text.trim(),
      'class': _classController.text.trim(),
      'rollNo': _rollNumberController.text.trim(),
      'gender': _gender!,
      'dateOfBirth': _dateOfBirthController.text.trim(),
      'phone': _phoneController.text.trim(),
      'address': _addressController.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Student')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _textField('Full Name', _nameController),
              const SizedBox(height: 16),
              _textField('Roll Number', _rollNumberController),
              const SizedBox(height: 16),
              _textField(
                'Class / Grade',
                _classController,
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 16),
              const Text(
                'Gender',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _gender,
                decoration: const InputDecoration(
                  hintText: 'Select gender',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Female', child: Text('Female')),
                  DropdownMenuItem(value: 'Male', child: Text('Male')),
                  DropdownMenuItem(value: 'Other', child: Text('Other')),
                ],
                onChanged: (value) => setState(() => _gender = value),
                validator: (value) =>
                    value == null ? 'Please select gender' : null,
              ),
              const SizedBox(height: 16),
              const Text(
                'Date of Birth',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _dateOfBirthController,
                readOnly: true,
                onTap: _selectDateOfBirth,
                decoration: const InputDecoration(
                  hintText: 'Select date of birth',
                  suffixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Please select date of birth'
                    : null,
              ),
              const SizedBox(height: 16),
              _textField(
                'Phone Number',
                _phoneController,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              _textField('Address', _addressController, maxLines: 3),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saveStudent,
                child: const Text('Save Student'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
