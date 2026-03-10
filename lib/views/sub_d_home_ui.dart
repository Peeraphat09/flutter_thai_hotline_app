

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubDHomeUI extends StatefulWidget {
  const SubDHomeUI({Key? key}) : super(key: key);

  @override
  State<SubDHomeUI> createState() => _SubDHomeUIState();
}

class _SubDHomeUIState extends State<SubDHomeUI> {
  /// รายการสายด่วนสาธารณูปโภคของประเทศไทย (ไฟฟ้า น้ำประปา)
  final List<Map<String, String>> hotlines = [
    {
      'name': 'การไฟฟ้านครหลวง',
      'number': '1130',
      'description': 'แจ้งไฟฟ้าขัดข้องในเขตกรุงเทพฯ',
      'image': 'assets/images/electricity.png',
    },
    {
      'name': 'การไฟฟ้าส่วนภูมิภาค',
      'number': '1129',
      'description': 'แจ้งไฟฟ้าขัดข้องในต่างจังหวัด',
      'image': 'assets/images/electricity2.png',
    },
    {
      'name': 'การไฟฟ้าฝ่ายผลิตแห่งประเทศไทย',
      'number': '1416',
      'description': 'ข้อมูลเกี่ยวกับการผลิตไฟฟ้า',
      'image': 'assets/images/powerplant.png',
    },
    {
      'name': 'การประปานครหลวง',
      'number': '1125',
      'description': 'แจ้งปัญหาน้ำประปาในกรุงเทพฯ',
      'image': 'assets/images/water.png',
    },
    {
      'name': 'การประปาส่วนภูมิภาค',
      'number': '1662',
      'description': 'แจ้งปัญหาน้ำประปาในต่างจังหวัด',
      'image': 'assets/images/water2.jpg',
    },
  ];

  /// ฟังก์ชันสำหรับโทรออกไปยังหมายเลขที่ต้องการ
  /// [phoneNumber] หมายเลขโทรศัพท์ที่ต้องการโทร
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    try {
      await launchUrl(launchUri);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('ไม่สามารถโทรออกได้: $e'),
            backgroundColor: Colors.red.shade600,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 2,
        backgroundColor: const Color(0xFFEC4899),
        title: const Text(
          'สายด่วน สาธารณูปโภค',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: hotlines.length,
        itemBuilder: (context, index) {
          final hotline = hotlines[index];
          return _buildHotlineCard(hotline);
        },
      ),
    );
  }

  /// สร้างการ์ด UI สำหรับแต่ละสายด่วน
  /// [hotline] ข้อมูลสายด่วน
  Widget _buildHotlineCard(Map<String, String> hotline) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFEC4899).withOpacity(0.15),
              ),
              child: Center(
                child: Image.asset(
                  hotline['image']!,
                  width: 30,
                  height: 30,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hotline['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    hotline['description'] ?? '',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => _makePhoneCall(hotline['number'] ?? ''),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFEC4899),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  hotline['number'] ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
