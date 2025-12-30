import 'package:flutter/material.dart';

class MedicineDetailScreen extends StatelessWidget {
  // รับข้อมูลยาทั้งก้อน (Map) มาจากหน้า List
  final Map<String, dynamic> medicineData;

  // รับชื่อประเภท (เช่น "Oral liquid medicine") มาจากหน้าก่อนหน้าเพื่อเอามาโชว์บรรทัดแรก
  final String typeName;

  const MedicineDetailScreen({
    super.key,
    required this.medicineData,
    required this.typeName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView( // ใช้ ScrollView เผื่อข้อมูลยาวล้นจอ
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= 1. ปุ่มย้อนกลับ (แก้ไขแล้ว) =================
              // ใช้รูป back.png เหมือนหน้าอื่นๆ
              InkWell(
                onTap: () => Navigator.pop(context),
                child: Image.asset(
                  'assets/images/back.png',
                  height: 28,
                ),
              ),

              const SizedBox(height: 20),

              // ================= 2. ชื่อยา (Title) =================
              Text(
                medicineData['med_name'] ?? 'Unknown Medicine',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  height: 1.3,
                ),
              ),

              const SizedBox(height: 30),

              // ================= 3. หัวข้อ Medication Info =================
              Row(
                children: [
                  Image.asset(
                    'assets/images/info.png',
                    height: 35,
                    width: 35,
                  ),

                  const SizedBox(width: 10),
                  const Text(
                    "Medication Info",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // ================= 4. การ์ดข้อมูล (สีครีม) =================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFDF8E4), // สีครีมตามรูป
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2), // ปรับให้จางลงเล็กน้อยเพื่อความสวยงาม
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // แสดงข้อมูลทีละบรรทัด
                    _buildInfoRow("type_med", typeName),
                    _buildInfoRow("information", medicineData['information']),
                    _buildInfoRow("symptom", medicineData['symptom']),
                    _buildInfoRow("category", _getCategoryName(medicineData['category'])),
                    _buildInfoRow("how_to_use", medicineData['how_to_use']),
                    _buildInfoRow("precautions", medicineData['precautions']),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ฟังก์ชันแปลงเลข Category เป็นชื่อ
  String _getCategoryName(dynamic categoryId) {
    if (categoryId.toString() == '1') return "Household medicine";
    if (categoryId.toString() == '2') return "Dangerous drug";
    if (categoryId.toString() == '3') return "Special-controlled drug";
    return categoryId.toString();
  }

  // Widget สร้างบรรทัดข้อความ (Key : Value)
  Widget _buildInfoRow(String label, String? value) {
    if (value == null || value.isEmpty || value == "null") return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
            height: 1.5,
            fontFamily: 'Arial',
          ),
          children: [
            TextSpan(
              text: "$label : ",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }
}