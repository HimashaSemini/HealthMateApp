import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/health_record_provider.dart';
import '../../data/health_record_model.dart';

class AddRecordScreen extends StatefulWidget {
  const AddRecordScreen({super.key});

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _stepsCtrl = TextEditingController();
  final _caloriesCtrl = TextEditingController();
  final _waterCtrl = TextEditingController();
  HealthRecord? _editing; 
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg != null && arg is HealthRecord && _editing == null) {
      _editing = arg;
      _stepsCtrl.text = _editing!.steps.toString();
      _caloriesCtrl.text = _editing!.calories.toString();
      _waterCtrl.text = _editing!.water.toString();
    }
  }

  @override
  void dispose() {
    _stepsCtrl.dispose();
    _caloriesCtrl.dispose();
    _waterCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = Provider.of<HealthRecordProvider>(context, listen: false);
    final nowIso = DateTime.now().toIso8601String();

    final record = HealthRecord(
      id: _editing?.id,
      date: nowIso,
      steps: int.parse(_stepsCtrl.text),
      calories: int.parse(_caloriesCtrl.text),
      water: int.parse(_waterCtrl.text),
    );

    try {
      if (_editing == null) {
        // Add new record
        await provider.addRecord(record);
      } else {
        // Update existing record
        await provider.updateRecord(record);
      }
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      // Show error if DB fails
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save record: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = _editing != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Health Record' : 'Add Health Record'),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background2.png'),
            fit: BoxFit.cover,
          ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _stepsCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Steps',
                  prefixIcon: Icon(Icons.directions_walk),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter steps';
                  final n = int.tryParse(v);
                  if (n == null || n < 0) return 'Enter a valid number';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _caloriesCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Calories',
                  prefixIcon: Icon(Icons.local_fire_department),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter calories';
                  final n = int.tryParse(v);
                  if (n == null || n < 0) return 'Enter a valid number';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _waterCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Water (ml)',
                  prefixIcon: Icon(Icons.water_drop),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter water intake';
                  final n = int.tryParse(v);
                  if (n == null || n < 0) return 'Enter a valid number';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: Text(isEditing ? 'Update Record' : 'Save Record'),
                onPressed: _save,
              ),
            ],
          ),
        ),    
      ),  
      ),
    );
  }
}

