import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'check_in_screen.dart';
import 'check_out_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isCheckedIn = false;
  bool isCheckedOut = false;

  @override
  void initState() {
    super.initState();
    _loadStatus(); // โหลดข้อมูลตอนเปิดหน้าแอป
  }

  // ฟังก์ชันเช็คว่าวันนี้เคยกดไปหรือยัง
  Future<void> _loadStatus() async {
    final prefs = await SharedPreferences.getInstance();
    String today = DateTime.now().toString().substring(0, 10); // เอาแค่วันที่ YYYY-MM-DD
    setState(() {
      isCheckedIn = prefs.getString('checkin_date') == today;
      isCheckedOut = prefs.getString('checkout_date') == today;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Smart Class', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.school_outlined, size: 80, color: Colors.black87),
            const SizedBox(height: 32),
            
            // ปุ่ม Check-in
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isCheckedIn ? Colors.grey[400] : Colors.black, // ถ้ากดแล้วเปลี่ยนเป็นสีเทา
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () async {
                if (isCheckedIn) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('วันนี้คุณได้ Check-in ไปแล้ว!')));
                } else {
                  await Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckInScreen()));
                  _loadStatus(); // พอกลับมาหน้านี้ให้อัปเดตสีปุ่ม
                }
              },
              child: Text(isCheckedIn ? 'Check-in (เช็คอินแล้ว)' : 'Check-in (ก่อนเรียน)', style: const TextStyle(fontSize: 18)),
            ),
            
            const SizedBox(height: 16),
            
            // ปุ่ม Finish Class
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isCheckedOut ? Colors.grey[400] : Colors.black, // ใช้ปุ่มสีดำเหมือนกันตอนแรก
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () async {
                if (isCheckedOut) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('วันนี้คุณได้ Finish Class ไปแล้ว!')));
                } else {
                  await Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckOutScreen()));
                  _loadStatus(); // พอกลับมาหน้านี้ให้อัปเดตสีปุ่ม
                }
              },
              child: Text(isCheckedOut ? 'Finish Class (บันทึกแล้ว)' : 'Finish Class (หลังเรียน)', style: const TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}