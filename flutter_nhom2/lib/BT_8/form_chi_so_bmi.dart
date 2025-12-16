import 'package:flutter/material.dart';

class FormBMI extends StatefulWidget {
  const FormBMI({super.key});
  @override
  State<FormBMI> createState() => _FormBMIState();
}

class _FormBMIState extends State<FormBMI> {
  final _key = GlobalKey<FormState>();
  final _h = TextEditingController(), _w = TextEditingController();
  double? _bmi;
  String _result = "";

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text("Tính chỉ số BMI", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.green,
          foregroundColor: Colors.white, // ✅ Giúp nút Back & icon trắng
          centerTitle: true,
        ),
        body: Form(
          key: _key,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _field(_h, "Chiều cao (m)", Icons.height),
              const SizedBox(height: 16),
              _field(_w, "Cân nặng (kg)", Icons.monitor_weight),
              const SizedBox(height: 16),
              _btn(),
              const SizedBox(height: 20),
              if (_bmi != null) _resultBlock(),
            ],
          ),
        ),
      );

  Widget _field(TextEditingController c, String label, IconData icon) => TextFormField(
        controller: c,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
        validator: (v) => v == null || v.isEmpty || double.tryParse(v) == null
            ? "Vui lòng nhập giá trị hợp lệ"
            : null,
      );

  Widget _btn() => Center(
        child: ElevatedButton.icon(
          onPressed: () {
            if (_key.currentState!.validate()) _calc();
          },
          icon: const Icon(Icons.calculate, color: Colors.white),
          label: const Text("Tính BMI", style: TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            shape: const StadiumBorder(),
          ),
        ),
      );

  Widget _resultBlock() => Column(
        children: [
          Text("BMI: $_bmi",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text("Phân loại: $_result"),
        ],
      );

  void _calc() {
    final h = double.parse(_h.text), w = double.parse(_w.text);
    final bmi = w / (h * h);
    setState(() {
      _bmi = double.parse(bmi.toStringAsFixed(2));
      _result = bmi < 18.5
          ? "Thiếu cân"
          : bmi < 25
              ? "Bình thường"
              : bmi < 30
                  ? "Thừa cân"
                  : "Béo phì";
    });
  }
}
