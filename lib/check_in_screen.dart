import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CheckInScreen extends StatefulWidget {
  const CheckInScreen({super.key});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  String locationData = "ยังไม่ได้ดึงตำแหน่ง";
  final TextEditingController qrController = TextEditingController();
  final TextEditingController prevTopicController = TextEditingController();
  final TextEditingController expectTopicController = TextEditingController();
  double moodScore = 3;

  Future<void> _getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => locationData = "กรุณาเปิด GPS");
      return;
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() => locationData = "ไม่ได้รับอนุญาตให้ใช้ GPS");
        return;
      }
    }
    Position position = await Geolocator.getCurrentPosition();
    setState(() {
      locationData = "Lat: ${position.latitude.toStringAsFixed(4)}, Lng: ${position.longitude.toStringAsFixed(4)}";
    });
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    String time = DateTime.now().toString();
    String today = time.substring(0, 10);
    
    await prefs.setString('checkin_date', today);
    await prefs.setString('checkin_time', time);
    await prefs.setString('checkin_location', locationData);
    await prefs.setString('checkin_qr', qrController.text);
    await prefs.setString('checkin_mood', moodScore.toString());
    await prefs.setString('checkin_prev_topic', prevTopicController.text);
    await prefs.setString('checkin_expect_topic', expectTopicController.text);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('บันทึกข้อมูล Check-in สำเร็จ!')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(title: const Text('Check-in'), backgroundColor: Colors.white, elevation: 0),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionTitle('1. ยืนยันสถานที่ (GPS)'),
          Row(
            children: [
              Expanded(child: Text(locationData, style: const TextStyle(color: Colors.blueGrey))),
              TextButton.icon(
                onPressed: _getLocation,
                icon: const Icon(Icons.location_on),
                label: const Text('ดึงพิกัด'),
              )
            ],
          ),
          const Divider(),
          
          _buildSectionTitle('2. สแกนคิวอาร์โค้ดประจำวิชา'),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: qrController,
                  decoration: const InputDecoration(hintText: 'ข้อมูล QR Code', border: OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: const Icon(Icons.qr_code_scanner, size: 40),
                onPressed: () {
                  setState(() {
                    qrController.text = "CLASS_QR_001"; 
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 20),

          _buildSectionTitle('3. แบบฟอร์มสะท้อนความคิด'),
          TextField(
            controller: prevTopicController,
            decoration: const InputDecoration(labelText: 'หัวข้อที่เรียนคลาสที่แล้ว?', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: expectTopicController,
            decoration: const InputDecoration(labelText: 'สิ่งที่คาดหวังในวันนี้?', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 20),
          
          const Text('อารมณ์ก่อนเรียน (1 แย่มาก - 5 ดีมาก)'),
          Slider(
            value: moodScore,
            min: 1,
            max: 5,
            divisions: 4,
            label: moodScore.round().toString(),
            activeColor: Colors.black,
            onChanged: (val) => setState(() => moodScore = val),
          ),
          
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
            onPressed: _saveData,
            child: const Text('บันทึก Check-in'),
          )
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}