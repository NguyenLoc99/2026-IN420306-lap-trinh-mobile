import 'package:flutter/material.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _lastNameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _birthdayController = TextEditingController();
  String _gender = 'Nam';
  double _age = 18;

  @override
  void dispose() {
    _lastNameController.dispose();
    _firstNameController.dispose();
    _birthdayController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().length <= 3) {
      return 'Nhập hơn 3 ký tự';
    }
    return null;
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (date == null) return;
    _birthdayController.text = '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chúc mừng!'),
        content: Text(
          'Họ tên: ${_lastNameController.text} ${_firstNameController.text}\n'
              'Giới tính: $_gender\n'
              'Tuổi: ${_age.round()}\n'
              'Ngày sinh: ${_birthdayController.text}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    _clearForm();
  }

  void _clearForm() {
    _formKey.currentState!.reset();
    _lastNameController.clear();
    _firstNameController.clear();
    _birthdayController.clear();
    setState(() {
      _gender = 'Nam';
      _age = 18;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thông tin người dùng')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _lastNameController,
                      decoration: const InputDecoration(
                        labelText: 'Họ',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validateName,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _firstNameController,
                      decoration: const InputDecoration(
                        labelText: 'Tên',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validateName,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Giới tính'),
              RadioGroup<String>(
                groupValue: _gender,
                onChanged: (value) => setState(() => _gender = value!),
                child: const Row(
                  children: [
                    Radio<String>(value: 'Nam'),
                    Text('Nam'),
                    SizedBox(width: 24),
                    Radio<String>(value: 'Nữ'),
                    Text('Nữ'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text('Độ tuổi: ${_age.round()}'),
              Slider(
                value: _age,
                min: 0,
                max: 100,
                divisions: 100,
                label: '${_age.round()}',
                onChanged: (value) => setState(() => _age = value),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _birthdayController,
                readOnly: true,
                onTap: _pickDate,
                decoration: const InputDecoration(
                  labelText: 'Ngày sinh',
                  suffixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Vui lòng chọn ngày sinh'
                    : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: _submit, child: const Text('Gửi')),
            ],
          ),
        ),
      ),
    );
  }
}