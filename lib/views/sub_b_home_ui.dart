
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubBHomeUI extends StatefulWidget {
  const SubBHomeUI({Key? key}) : super(key: key);

  @override
  State<SubBHomeUI> createState() => _SubBHomeUIState();
}

class _SubBHomeUIState extends State<SubBHomeUI> {
  /// รายการสายด่วนอุบัติเหตุและเหตุฉุกเฉินทั่วประเทศ
  final List<Map<String, String>> hotlines = [
    {
      'name': 'เหตุด่วนเหตุร้าย',
      'number': '191',
      'description': 'แจ้งเหตุอาชญากรรมและเหตุฉุกเฉิน',
      'image': 'assets/images/emergency.jpg',
    },
    {
      'name': 'ศูนย์ปลอดภัยคมนาคม',
      'number': '1356',
      'description': 'แจ้งเหตุและขอความช่วยเหลือด้านการเดินทาง',
      'image': 'assets/images/safety.png',
    },
    {
      'name': 'หน่วยแพทย์กู้ชีพ',
      'number': '1554',
      'description': 'บริการช่วยเหลือทางการแพทย์ฉุกเฉิน',
      'image': 'assets/images/medical.jpg',
    },
    {
      'name': 'ศูนย์เอราวัณ',
      'number': '1646',
      'description': 'ช่วยเหลือผู้ประสบเหตุและกู้ชีพฉุกเฉิน',
      'image': 'assets/images/rescue.png',
    },
    {
      'name': 'เจ็บป่วยฉุกเฉิน',
      'number': '1669',
      'description': 'บริการรถพยาบาลฉุกเฉินทั่วประเทศ',
      'image': 'assets/images/ambulance.jpg',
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
        backgroundColor: const Color(0xFF10B981),
        title: const Text(
          'สายด่วน อุบัติเหตุ-เหตุฉุกเฉิน',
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
                color: const Color(0xFF10B981).withOpacity(0.15),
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
                  color: const Color(0xFF10B981),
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
