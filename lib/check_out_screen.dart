import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CheckOutScreen extends StatefulWidget {
  const CheckOutScreen({super.key});

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  String locationData = "ยังไม่ได้ดึงตำแหน่ง";
  final TextEditingController qrController = TextEditingController();
  final TextEditingController learnedController = TextEditingController();
  final TextEditingController feedbackController = TextEditingController();

  Future<void> _getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) { setState(() => locationData = "กรุณาเปิด GPS"); return; }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }
    Position position = await Geolocator.getCurrentPosition();
    setState(() { locationData = "Lat: ${position.latitude.toStringAsFixed(4)}, Lng: ${position.longitude.toStringAsFixed(4)}"; });
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    String today = DateTime.now().toString().substring(0, 10);
    
    await prefs.setString('checkout_date', today);
    await prefs.setString('checkout_location', locationData);
    await prefs.setString('checkout_qr', qrController.text);
    await prefs.setString('checkout_learned', learnedController.text);
    await prefs.setString('checkout_feedback', feedbackController.text);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('บันทึกข้อมูล Check-out สำเร็จ!')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(title: const Text('Finish Class'), backgroundColor: Colors.white, elevation: 0),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('1. สแกน QR Code เพื่อยืนยันออกคลาส', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: qrController,
                  decoration: const InputDecoration(hintText: 'รหัส QR Code', border: OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: const Icon(Icons.qr_code_scanner, size: 40),
                onPressed: () {
                  setState(() { qrController.text = "CLASS_QR_001"; });
                },
              ),
            ],
          ),
          const SizedBox(height: 20),

          const Text('2. พิกัด GPS ยืนยันสถานที่', style: TextStyle(fontWeight: FontWeight.bold)),
          Row(
            children: [
              Expanded(child: Text(locationData)),
              TextButton(onPressed: _getLocation, child: const Text('ดึงพิกัด'))
            ],
          ),
          const Divider(),

          const Text('3. สิ่งที่ได้เรียนรู้และข้อเสนอแนะ', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          TextField(
            controller: learnedController,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'สิ่งที่ได้เรียนรู้ในวันนี้?', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: feedbackController,
            decoration: const InputDecoration(labelText: 'ข้อเสนอแนะถึงผู้สอน (ไม่บังคับ)', border: OutlineInputBorder()),
          ),
          
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
            onPressed: _saveData,
            child: const Text('บันทึก Finish Class'),
          )
        ],
      ),
    );
  }
}