// lib/presentation/widgets/common/rashd_text_field.dart
import 'package:flutter/material.dart';

// lib/presentation/widgets/common/rashd_text_field.dart
class RashdTextField extends StatelessWidget { // تأكد من هذا الاسم بالضبط
  final TextEditingController controller;
  final String label;
  final IconData prefixIcon;
  final TextInputType keyboardType;

  const RashdTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.prefixIcon,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(prefixIcon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}