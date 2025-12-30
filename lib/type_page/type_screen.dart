import 'package:flutter/material.dart';
import 'package:med2/medicinePage/medicine_list_screen.dart'; // import ให้ตรงกับ path ของคุณ

class TypeScreen extends StatelessWidget {
  // 1. เพิ่มตัวแปรรับ categoryId (หมวดหมู่ยา)
  final int categoryId;

  // 2. บังคับให้รับค่านี้ตอนสร้างหน้า (เพิ่ม required this.categoryId)
  const TypeScreen({
    super.key,
    required this.categoryId
  });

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
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Image.asset(
                      'assets/images/back.png',
                      height: 28,
                    ),
                  ),
                  Image.asset(
                    'assets/images/logo.jpeg',
                    height: 70,
                  ),
                  const SizedBox(width: 28),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ================= TITLE =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/type.png',
                    height: 30,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'type',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ================= GRID (MENU) =================
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1,
                  children: [
                    TypeCard(
                      title: 'Liquid medicine\n/Oral liquid',
                      image: 'assets/images/liquid.png',
                      bgColor: const Color(0xFFEFFFFB),
                      onTap: () => _navigateToMedicineList(context, 1, 'Liquid medicine / Oral liquid', 'assets/images/liquid.png'),
                    ),
                    TypeCard(
                      title: 'Tablet',
                      image: 'assets/images/tablet.png',
                      bgColor: const Color(0xFFF6EFFF),
                      onTap: () => _navigateToMedicineList(context, 2, 'Tablet', 'assets/images/tablet.png'),
                    ),
                    TypeCard(
                      title: 'Powder',
                      image: 'assets/images/powder.png',
                      bgColor: const Color(0xFFFFF6D8),
                      onTap: () => _navigateToMedicineList(context, 3, 'Powder', 'assets/images/powder.png'),
                    ),
                    TypeCard(
                      title: 'Lozenge',
                      image: 'assets/images/lozenge.png',
                      bgColor: const Color(0xFFFFEAEA),
                      onTap: () => _navigateToMedicineList(context, 4, 'Lozenge', 'assets/images/lozenge.png'),
                    ),
                    TypeCard(
                      title: 'Spray',
                      image: 'assets/images/spray.png',
                      bgColor: const Color(0xFFEFFFE9),
                      onTap: () => _navigateToMedicineList(context, 5, 'Spray', 'assets/images/spray.png'),
                    ),
                    TypeCard(
                      title: 'Injection',
                      image: 'assets/images/injection.png',
                      bgColor: const Color(0xFFF1EEFF),
                      onTap: () => _navigateToMedicineList(context, 6, 'Injection', 'assets/images/injection.png'),
                    ),
                    TypeCard(
                      title: 'Topical medication\n/Ointment /Cream',
                      image: 'assets/images/ointment.png',
                      bgColor: const Color(0xFFE0E0E0),
                      onTap: () => _navigateToMedicineList(context, 7, 'Topical medication', 'assets/images/ointment.png'),
                    ),
                    TypeCard(
                      title: 'Suppository',
                      image: 'assets/images/suppositories.png',
                      bgColor: const Color(0xFFFFEBD6),
                      onTap: () => _navigateToMedicineList(context, 8, 'Suppository', 'assets/images/suppositories.png'),
                    ),
                    TypeCard(
                      title: 'Capsule',
                      image: 'assets/images/capsules2.png',
                      bgColor: const Color(0xFFE7F6EF),
                      onTap: () => _navigateToMedicineList(context, 9, 'Capsule', 'assets/images/capsules2.png'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ฟังก์ชันช่วยเปลี่ยนหน้า
  void _navigateToMedicineList(BuildContext context, int typeId, String name, String imgPath) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MedicineListScreen(
          typeId: typeId,
          typeName: name,
          imagePath: imgPath,
          // 3. ส่ง categoryId ต่อไปให้หน้า List ใช้กรองข้อมูล
          categoryId: categoryId,
        ),
      ),
    );
  }
}

// ================= COMPONENTS =================
class TypeCard extends StatelessWidget {
  final String title;
  final String image;
  final Color bgColor;
  final VoidCallback onTap;

  const TypeCard({
    super.key,
    required this.title,
    required this.image,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              height: 60,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}