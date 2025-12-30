import 'dart:io'; // สำหรับจัดการไฟล์
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // ✅ อย่าลืม import อันนี้
import '../categories_page/categories_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ตัวแปรสำหรับจัดการรูปภาพ
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage; // เก็บไฟล์รูปที่เลือกไว้ (เผื่อจะเอาไปโชว์)

  // 1. ฟังก์ชันเลือกรูป (จากกล้อง หรือ แกลเลอรี)
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 1000,
        maxHeight: 1000,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
        });
        print("ได้รูปภาพแล้วที่: ${pickedFile.path}");
        // TODO: ตรงนี้คุณสามารถเขียนโค้ดเพื่อส่งรูปไปหน้าถัดไป หรือสแกนได้เลย
      }
    } catch (e) {
      print("Error picking image: $e");
    }
  }

  // 2. ฟังก์ชันแสดงเมนูเลือก (Bottom Sheet)
  void _showSelectPhotoOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.blue),
              title: const Text('Take a photo (Camera)'),
              onTap: () {
                Navigator.of(context).pop(); // ปิดเมนู
                _pickImage(ImageSource.camera); // เรียกกล้อง
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: Colors.green),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.of(context).pop(); // ปิดเมนู
                _pickImage(ImageSource.gallery); // เรียกแกลเลอรี
              },
            ),
          ],
        ),
      ),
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

            // ---------------- LOGO ----------------
            Container(
              width: double.infinity,
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/logo.jpeg',
                height: 70,
              ),
            ),

            const SizedBox(height: 20),

            // ---------------- SCAN IMAGE + BUTTON ----------------
            Image.asset(
              'assets/images/scan.png',
              height: 170,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                // ✅ เรียกใช้เมนูเลือกรูปเมื่อกดปุ่ม
                _showSelectPhotoOptions(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E8142),
                padding: const EdgeInsets.symmetric(
                  horizontal: 60,
                  vertical: 18,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Text(
                "SCAN NOW",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // ---------------- PHOTO TIPS HEADER & BOX ----------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: Row(
                      children: [
                        Image.asset('assets/images/emergency.png', height: 28),
                        const SizedBox(width: 8),
                        const Text(
                          "Photo Tips for Scanning Medicine",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TipItem(text: "Make sure the image is clear, not blurry."),
                        TipItem(text: "Focus on the medicine or packaging."),
                        TipItem(text: "Use good lighting (avoid shadowed areas)."),
                        TipItem(text: "Hold the camera steady while capturing."),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // ---------------- BOTTOM NAV ----------------
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              color: const Color(0xFFD5F2D8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset('assets/images/home.png', height: 35),
                      const Text(
                        "home",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CategoriesScreen()),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset('assets/images/grid.png', height: 35),
                        const Text("categories", style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TipItem extends StatelessWidget {
  final String text;
  const TipItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/images/checkmark.png', height: 20, width: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 14, height: 1.3)),
          ),
        ],
      ),
    );
  }
}