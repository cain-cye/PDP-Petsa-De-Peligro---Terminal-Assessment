import 'package:flutter/material.dart';
import '../models/baon_entry.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  // Week 15: GlobalKey<FormState> tracks form state and triggers all TextFormField validators.
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String _selectedCategory = 'Meal';

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  /// Week 15: Validates inputs before creating a BaonEntry and returning it via Navigator.pop().
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final entry = BaonEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        amount: double.parse(_amountController.text.trim()),
        category: _selectedCategory,
      );
      Navigator.pop(context, entry);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Log Dorm Expense')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Select Category',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                items: const [
                  DropdownMenuItem(value: 'Meal', child: Text('Dorm Meal / Carinderia')),
                  DropdownMenuItem(value: 'Project', child: Text('School Project / Printing')),
                  DropdownMenuItem(value: 'Commute', child: Text('Commute (Jeep / LRT / Bus)')),
                  DropdownMenuItem(value: 'Others', child: Text('Other Expenses / Personal Expenses')),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value!;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Week 15: TextFormField with validator preventing empty descriptions.
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Item or Expense Name',
                  hintText: 'e.g., Pastil Rice, Folder & Print, or Jeep Fare',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a meal, project, or commute name.';
                  }
                  if (value.trim().length < 3) {
                    return 'Name must be at least 3 characters.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Week 15 & 17: Validator ensures numeric input greater than zero (graceful error handling).
              TextFormField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Cost (₱)',
                  hintText: 'e.g., 55.00',
                  prefixText: '₱ ',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter an amount in pesos.';
                  }
                  final parsed = double.tryParse(value.trim());
                  if (parsed == null || parsed <= 0) {
                    return 'Enter a valid amount greater than ₱0.';
                  }
                  if (_selectedCategory == 'Meal' && parsed > 150) {
                    return 'Petsa de Peligro dorm meals must be ₱150 or less!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Save Entry', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

