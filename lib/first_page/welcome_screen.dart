import 'package:flutter/material.dart';
import '../home_page/home_screen.dart'; // ตรวจสอบ path

const String _logoPath = 'assets/images/logo.jpeg';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // ✅ 1. ใช้ SizedBox(width: double.infinity) เพื่อบังคับให้พื้นที่ขยายเต็มความกว้างจอ
        // จะทำให้ Column รู้ว่าต้องจัดกึ่งกลางจากขอบจอจริงๆ ไม่ใช่แค่ขอบวัตถุ
        child: SizedBox(
          width: double.infinity,
          child: Column(
            // ✅ 2. สั่งให้ลูกๆ ใน Column จัดกึ่งกลางแนวนอน
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // ------- ส่วนโลโก้ -------
              Expanded(
                child: Center( // Center ตรงนี้จะช่วยจัดกึ่งกลางทั้งแนวตั้งและแนวนอนในพื้นที่ว่าง
                  child: Image.asset(
                    _logoPath,
                    height: 300,
                    width: 290,
                    fit: BoxFit.contain, // ใช้ contain เพื่อรักษาสัดส่วนรูป
                  ),
                ),
              ),

              // ------- ส่วนปุ่ม -------
              Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: SizedBox(
                  width: 150,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E8142),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "NEXT",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}