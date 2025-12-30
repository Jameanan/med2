import 'package:flutter/material.dart';
import 'package:med2/database_helper.dart';
import 'package:med2/medicinePage/detail_screen.dart'; // เช็ค path ให้ตรงกับเครื่องคุณ

class MedicineListScreen extends StatefulWidget {
  final int typeId;
  final String typeName;
  final String imagePath;
  final int categoryId; // รับค่าหมวดหมู่มาด้วย

  const MedicineListScreen({
    super.key,
    required this.typeId,
    required this.typeName,
    required this.imagePath,
    required this.categoryId,
  });

  @override
  State<MedicineListScreen> createState() => _MedicineListScreenState();
}

class _MedicineListScreenState extends State<MedicineListScreen> {
  late Future<List<Map<String, dynamic>>> _medicineListFuture;

  @override
  void initState() {
    super.initState();
    // ดึงข้อมูลโดยใช้ทั้ง Type และ Category
    _medicineListFuture = DatabaseHelper.instance.getMedicinesByTypeAndCategory(
        widget.typeId,
        widget.categoryId
    );
  }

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

            // ================= HEADER =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(widget.imagePath, height: 40),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      widget.typeName,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ================= LIST =================
            Expanded(
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: _medicineListFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.search_off, size: 50, color: Colors.grey),
                          SizedBox(height: 10),
                          Text('No medications were found in this category.', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    );
                  }

                  final medicines = snapshot.data!;

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: medicines.length,
                    itemBuilder: (context, index) {
                      final med = medicines[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: Color(0xFF4CAF50)), // สีเขียว
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                            alignment: Alignment.centerLeft,
                          ),
                          onPressed: () {
                            // ✅ กดแล้วไปหน้า Detail พร้อมส่งข้อมูล
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MedicineDetailScreen(
                                  medicineData: med,           // ข้อมูลยาทั้งก้อน
                                  typeName: widget.typeName,   // ชื่อประเภท (เช่น Liquid...)
                                ),
                              ),
                            );
                          },
                          child: Text(
                            med['med_name'],
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}