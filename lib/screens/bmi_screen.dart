import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  String result = '';
  void calculateBMI() {
    final double? height = double.tryParse(heightController.text);
    final double? weight = double.tryParse(weightController.text);

    if (height == null || weight == null || height == 0) {
      setState(() => result = 'يرجى ادخال قيم صحيحة للطول والوزن');
      return;
    }
    final double bmi = weight / ((height / 100) * (height / 100));
    String status;
    if (bmi < 18.5) {
      status = 'نقص الوزن';
    } else if (bmi < 24.9) {
      status = 'وزن طبيعي';
    } else if (bmi < 29.9) {
      status = 'زيادة الوزن';
    } else {
      status = 'سمنة';
    }

    setState(() => result =
        "مؤشر كتلة الجسم (BMI): ${bmi.toStringAsFixed(2)}\nالحالة: $status");
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('حساب مؤشر كتلة الجسم (BMI)'),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: heightController,
                keyboardType: TextInputType.number,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: InputDecoration(
                  labelText: 'الطول (سم)',
                  labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black87),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: InputDecoration(
                  labelText: 'الوزن (كجم)',
                  labelStyle: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black87),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: calculateBMI,
                child: Text('احسب BMI'),
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  result,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
