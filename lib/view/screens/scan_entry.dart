import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../utils/colors/colors.dart';
import '../../widgets/elevated_button_widget.dart';

class ScanEntryScrren extends StatefulWidget {
  const ScanEntryScrren({super.key});

  @override
  State<ScanEntryScrren> createState() => _ScanEntryScrrenState();
}

class _ScanEntryScrrenState extends State<ScanEntryScrren> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _pagesScannedController = TextEditingController();
  final TextEditingController _pendingPagesController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  String? _selectedDepartment;
  final List<String> _departments = [
    'Distribution Development',
    'Sales',
    'Marketing',
    'Finance',
    'HR',
  ];
  String get _currentDate => DateFormat('yyyy-MM-dd').format(DateTime.now(),);

  void _saveData() {
    if (_formKey.currentState!.validate()) {
      final data = {
        'date': _currentDate,
        'department': _selectedDepartment,
        'pagesScanned': _pagesScannedController.text,
        'pendingPages': _pendingPagesController.text,
        'notes': _notesController.text,
      };

      debugPrint('Form Submitted: $data');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data saved successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            "assets/images/sbg.png",
          ), // fixed path
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          shadowColor: Colors.white12,
          elevation: 2,
          centerTitle: true,
          title: const Text(
            'Scan Entry',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
          ),
          backgroundColor: UtilsColors.orange,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                Center(
                  child: Text(
                    _currentDate,
                    style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 20),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Department',
                    labelStyle: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w700),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                  ),
                  dropdownColor: UtilsColors.orange,
                  value: _selectedDepartment,
                  items: _departments
                      .map((dept) => DropdownMenuItem(
                            value: dept,
                            child: Text(dept,
                                style: const TextStyle(color: Colors.black)),
                          ))
                      .toList(),
                  onChanged: (value) =>
                      setState(() => _selectedDepartment = value),
                  validator: (value) =>
                      value == null ? 'Please select a department' : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _pagesScannedController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Pages Scanned',
                    labelStyle: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w700),
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.black)),
                  ),
                  style: const TextStyle(color: Colors.black),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Enter scanned pages'
                      : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _pendingPagesController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Pending Pages',
                    labelStyle: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w700),
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.black)),
                  ),
                  style: const TextStyle(color: Colors.black),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _notesController,
                  decoration: const InputDecoration(
                    labelText: 'Notes',
                    labelStyle: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w700),
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.black)),
                  ),
                  style: const TextStyle(color: Colors.black),
                  maxLines: 3,
                ),
                const SizedBox(height: 30),
                ElevatedButtonWidget(
                  onPressed: () {
                    _saveData();
                  },
                  text: 'Save',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
