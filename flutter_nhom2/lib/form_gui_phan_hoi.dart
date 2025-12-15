import 'package:flutter/material.dart';

class FormGuiPhanHoi extends StatefulWidget {
  const FormGuiPhanHoi({super.key});
  @override
  State<FormGuiPhanHoi> createState() => _FormGuiPhanHoiState();
}

class _FormGuiPhanHoiState extends State<FormGuiPhanHoi> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController(), _content = TextEditingController();
  int _rating = 5;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text("Gửi phản hồi", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white, // ✅ Nút back & icon trắng
          centerTitle: true,
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _field(_name, "Họ tên", Icons.person),
              const SizedBox(height: 16),
              _ratingField(),
              const SizedBox(height: 16),
              _field(_content, "Nội dung góp ý", Icons.message, maxLines: 3),
              const SizedBox(height: 20),
              _submitBtn(),
            ],
          ),
        ),
      );

  Widget _field(TextEditingController c, String label, IconData icon,
          {int maxLines = 1}) =>
      TextFormField(
        controller: c,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
        validator: (v) => v!.isEmpty ? "Vui lòng nhập $label" : null,
      );

  Widget _ratingField() => DropdownButtonFormField<int>(
        value: _rating,
        decoration: const InputDecoration(
          labelText: "Đánh giá",
          prefixIcon: Icon(Icons.star),
          border: OutlineInputBorder(),
        ),
        items: List.generate(5,
            (i) => DropdownMenuItem(value: i + 1, child: Text("${i + 1} sao"))),
        onChanged: (v) => setState(() => _rating = v!),
      );

  Widget _submitBtn() => Center(
        child: ElevatedButton.icon(
          onPressed: _submit,
          icon: const Icon(Icons.send),
          label: const Text("Gửi phản hồi"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
        ),
      );

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Gửi phản hồi thành công ($_rating sao)"),
        backgroundColor: Colors.green,
      ));
    }
  }
}
