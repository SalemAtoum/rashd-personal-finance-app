// lib/presentation/widgets/common/add_transaction_sheet.dart
import 'package:flutter/material.dart';
import 'package:rashd1/core/constants/app_colors.dart';
import 'package:rashd1/core/constants/app_text_styles.dart';
import 'package:rashd1/presentation/widgets/common/rashd_button.dart';
import 'package:rashd1/presentation/widgets/common/rashd_text_field.dart';

class AddTransactionSheet extends StatefulWidget {
  const AddTransactionSheet({super.key});

  @override
  State<AddTransactionSheet> createState() => _AddTransactionSheetState();
}

class _AddTransactionSheetState extends State<AddTransactionSheet> {
  final _amountController = TextEditingController();
  final _titleController = TextEditingController();
  String _selectedCategory = 'food';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        top: 20, left: 20, right: 20,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
  borderRadius: BorderRadius.vertical(top: Radius.circular(24)), // توحيد المقاس لـ 24
),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 20),
          const Text('إضافة عملية جديدة', style: AppTextStyles.headlineMedium),
          const SizedBox(height: 25),
          
          RashdTextField(
            controller: _amountController,
            label: 'المبلغ (د.أ)',
            prefixIcon: Icons.money_rounded,
          ),
          const SizedBox(height: 15),
          RashdTextField(
            controller: _titleController,
            label: 'عنوان العملية (مثلاً: غذاء، بنزين)',
            prefixIcon: Icons.edit_note_rounded,
          ),
          const SizedBox(height: 20),
          
          // اختيار التصنيف بشكل مبسط
          const Align(alignment: Alignment.centerRight, child: Text('التصنيف', style: AppTextStyles.labelSmall)),
          const SizedBox(height: 10),
          _buildCategoryPicker(),
          
          const SizedBox(height: 30),
          RashdButton(
            label: 'حفظ العملية',
            onPressed: () {
              // هنا سنضيف منطق الحفظ لاحقاً
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryPicker() {
    final categories = [
      {'id': 'food', 'name': 'طعام', 'icon': '🍽️'},
      {'id': 'transport', 'name': 'نقل', 'icon': '🚗'},
      {'id': 'shopping', 'name': 'تسوق', 'icon': '🛍️'},
      {'id': 'health', 'name': 'صحة', 'icon': '🏥'},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: categories.map((cat) => GestureDetector(
        onTap: () => setState(() => _selectedCategory = cat['id']!),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _selectedCategory == cat['id'] ? AppColors.primary : Colors.grey[100],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(cat['icon']!, style: const TextStyle(fontSize: 24)),
            ),
            const SizedBox(height: 5),
            Text(cat['name']!, style: AppTextStyles.labelSmall),
          ],
        ),
      )).toList(),
    );
  }
}