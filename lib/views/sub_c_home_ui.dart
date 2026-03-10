
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubCHomeUI extends StatefulWidget {
  const SubCHomeUI({Key? key}) : super(key: key);

  @override
  State<SubCHomeUI> createState() => _SubCHomeUIState();
}

class _SubCHomeUIState extends State<SubCHomeUI> {
  /// รายการสายด่วนธนาคารหลักของประเทศไทย
  final List<Map<String, String>> hotlines = [
    {
      'name': 'ธนาคารกรุงไทย',
      'number': '02-111-1111',
      'description': 'Krungthai Bank Call Center',
      'image': 'assets/images/krungthai.png',
    },
    {
      'name': 'ธนาคารกรุงเทพ',
      'number': '1333',
      'description': 'Bangkok Bank Call Center',
      'image': 'assets/images/bangkokbank.jpg',
    },
    {
      'name': 'ธนาคารกรุงศรีอยุธยา',
      'number': '1572',
      'description': 'Krungsri Bank Call Center',
      'image': 'assets/images/krungsri.png',
    },
    {
      'name': 'ธนาคารกสิกรไทย',
      'number': '02-888-8888',
      'description': 'Kasikorn Bank Call Center',
      'image': 'assets/images/kbank.png',
    },
    {
      'name': 'ธนาคารไทยพาณิชย์',
      'number': '02-777-7777',
      'description': 'SCB Bank Call Center',
      'image': 'assets/images/scb.jpg',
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
        backgroundColor: const Color(0xFF8B5CF6),
        title: const Text(
          'สายด่วน ธนาคาร',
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
                color: const Color(0xFF8B5CF6).withOpacity(0.15),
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
                  color: const Color(0xFF8B5CF6),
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
