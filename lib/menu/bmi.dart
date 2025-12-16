import 'package:flutter/material.dart';

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BMIPageState();
}

class _BMIPageState extends State<BmiPage> {
  final _formKey = GlobalKey<FormState>();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  double? _bmi;
  String _result = '';
  Color _resultColor = Colors.black;

  void _calculateBMI() {
    if (_formKey.currentState!.validate()) {
      final heightCm = double.parse(_heightController.text);
      final weightKg = double.parse(_weightController.text);

      final heightM = heightCm / 100;
      final bmi = weightKg / (heightM * heightM);

      setState(() {
        _bmi = bmi;

        if (bmi < 18.5) {
          _result = 'Gầy';
          _resultColor = Colors.red;
        } else if (bmi < 25) {
          _result = 'Bình thường';
          _resultColor = Colors.green;
        } else if (bmi < 30) {
          _result = 'Thừa cân';
          _resultColor = Colors.red;
        } else {
          _result = 'Béo phì';
          _resultColor = Colors.red;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tính chỉ số BMI'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _heightController,
                decoration: const InputDecoration(
                  labelText: 'Chiều cao (cm)',
                  prefixIcon: Icon(Icons.height),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập chiều cao';
                  }
                  final h = double.tryParse(value);
                  if (h == null || h <= 0) {
                    return 'Chiều cao không hợp lệ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _weightController,
                decoration: const InputDecoration(
                  labelText: 'Cân nặng (kg)',
                  prefixIcon: Icon(Icons.monitor_weight),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập cân nặng';
                  }
                  final w = double.tryParse(value);
                  if (w == null || w <= 0) {
                    return 'Cân nặng không hợp lệ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: _calculateBMI,
                  child: const Text('TÍNH BMI', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(height: 24),
              if (_bmi != null)
                Column(
                  children: [
                    Text(
                      'BMI: ${_bmi!.toStringAsFixed(1)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Kết quả: $_result',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _resultColor,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
