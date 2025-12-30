import 'package:flutter/material.dart';
import '../type_page/type_screen.dart'; // ตรวจสอบ path ให้ตรงกับเครื่องคุณนะครับ

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),

            // ================= TOP BAR =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Image.asset('assets/images/back.png', height: 28),
                  ),
                  Image.asset('assets/images/logo.jpeg', height: 70),
                  const SizedBox(width: 28),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ================= TITLE =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Image.asset('assets/images/menu.png', height: 28),
                  const SizedBox(width: 10),
                  const Text(
                    'categories',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // ================= BUTTONS (Database Linked) =================

            // 1. Household Medicine (ยาสามัญ) -> ส่ง ID 1
            CategoryButton(
              text: 'household medicine',
              color: const Color(0xFF7ED957),
              onTap: () {
                _navigateToTypeScreen(context, 1);
              },
            ),
            const SizedBox(height: 16),

            // 2. Dangerous Drug (ยาอันตราย) -> ส่ง ID 2
            CategoryButton(
              text: 'dangerous drug',
              color: const Color(0xFFFF4B4B),
              onTap: () {
                _navigateToTypeScreen(context, 2);
              },
            ),
            const SizedBox(height: 16),

            // 3. Special Controlled Drug (ยาควบคุมพิเศษ) -> ส่ง ID 3
            CategoryButton(
              text: 'special-controlled drug',
              color: const Color(0xFFFFC83D),
              onTap: () {
                _navigateToTypeScreen(context, 3);
              },
            ),
          ],
        ),
      ),
    );
  }

  // ฟังก์ชันช่วยเปลี่ยนหน้าพร้อมส่ง ID
  void _navigateToTypeScreen(BuildContext context, int categoryId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        // ส่ง categoryId ไปให้หน้า TypeScreen
        builder: (_) => TypeScreen(categoryId: categoryId),
      ),
    );
  }
}

// ... (ส่วน Class CategoryButton เหมือนเดิม ไม่ต้องแก้ครับ)
class CategoryButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onTap;

  const CategoryButton({super.key, required this.text, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 24),
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}