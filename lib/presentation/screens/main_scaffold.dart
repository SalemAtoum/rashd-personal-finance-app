import 'package:flutter/material.dart';
import 'package:rashd1/presentation/screens/dashboard_screen.dart';
import 'package:rashd1/presentation/screens/loans/loans_screen.dart';
import 'package:rashd1/presentation/screens/support/government_support_screen.dart';
import 'package:rashd1/core/constants/app_colors.dart';
import 'package:rashd1/core/constants/app_text_styles.dart';
import 'package:rashd1/presentation/screens/tax/tax_assistant_screen.dart';
// تأكد من المسار الصحيح ✨

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;
  bool _showLabel = false;

  final List<Widget> _screens = [
    const DashboardScreen(),
  const LoansScreen(),
  const GovernmentSupportScreen(),
  const FinancialAssistantScreen(), // استبدال "حسابي" بالضريبة ✨
  ];

  void _showAddTransactionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildTransactionSheet(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      // 1. زر الزائد المطور بتصميم "رَشْد" الجديد ✨
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: _showLabel ? 1.0 : 0.0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 8)],
              ),
              child: const Text('إضافة عملية', 
                style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 10), 
          
          MouseRegion(
            onEnter: (_) => setState(() => _showLabel = true),
            onExit: (_) => setState(() => _showLabel = false),
            child: GestureDetector(
              onTapDown: (_) => setState(() => _showLabel = true),
              onTapUp: (_) => setState(() => _showLabel = false),
              child: Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient, // استخدام التدرج الفخم ✨
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    )
                  ],
                ),
                child: FloatingActionButton(
                  onPressed: () => _showAddTransactionSheet(context),
                  backgroundColor: Colors.transparent, // شفاف ليظهر التدرج ✨
                  elevation: 0,
                  shape: const CircleBorder(),
                  child: const Icon(Icons.add_rounded, color: Colors.white, size: 38),
                ),
              ),
            ),
          ),
        ],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // 2. شريط سفلي بظلال ناعمة وتنسيق فخم ✨
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            )
          ],
        ),
        child: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 10.0,
          color: Colors.white,
          height: 75,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_filled, 'الرئيسية', 0),
              _buildNavItem(Icons.account_balance_wallet_rounded, 'القروض', 1),
              const SizedBox(width: 50), // مساحة للزر المركزي
              _buildNavItem(Icons.auto_stories_rounded, 'المعرفة', 2),
              _buildNavItem(Icons.smart_toy_rounded, 'المساعد الذكي', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = _currentIndex == index;
    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? AppColors.primary : Colors.grey, size: 26),
          Text(label, style: TextStyle(
            color: isSelected ? AppColors.primary : Colors.grey, 
            fontSize: 10,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          )),
        ],
      ),
    );
  }

  Widget _buildTransactionSheet(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20, right: 20, top: 20,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(child: SizedBox(width: 40, child: Divider(thickness: 4))),
          const SizedBox(height: 20),
          const Text('إضافة عملية جديدة', style: AppTextStyles.labelLarge),
          const SizedBox(height: 20),
          
          TextField(
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary),
            decoration: InputDecoration(
              hintText: '0.00 د.أ',
              filled: true,
              fillColor: AppColors.background,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 15),
          
          TextField(
            decoration: InputDecoration(
              hintText: 'وصف العملية (مثلاً: فاتورة كهرباء)',
              prefixIcon: const Icon(Icons.description_outlined),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
            ),
          ),
          const SizedBox(height: 25),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text('حفظ العملية', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}