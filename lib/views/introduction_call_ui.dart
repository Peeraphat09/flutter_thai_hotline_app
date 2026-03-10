import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class IntroductionCallUI extends StatefulWidget {
  const IntroductionCallUI({Key? key}) : super(key: key);

  @override
  State<IntroductionCallUI> createState() => _IntroductionCallUIState();
}

class _IntroductionCallUIState extends State<IntroductionCallUI> {
  late PageController _pageController;
  int _currentPage = 0;

  // ข้อมูลสายด่วนแต่ละหมวดหมู่
  final List<CategoryData> categories = [
    CategoryData(
      title: 'สายด่วน\nการเดินทาง',
      backgroundColor: const Color(0xFF3B82F6),
      iconData: Icons.local_shipping,
      hotlines: [
        {'name': 'สถาบันการขนส่ง', 'number': '1644'},
        {'name': 'ตำรวจจราจร', 'number': '191'},
        {'name': 'สายด่วนรถบัส', 'number': '1672'},
        {'name': 'การรถไฟแห่งประเทศไทย', 'number': '1690'},
        {'name': 'สนนามการบิน', 'number': '1130'},
      ],
    ),
    CategoryData(
      title: 'สายด่วน\nอุบัติเหตุ-เหตุฉุกเฉิน',
      backgroundColor: const Color(0xFF10B981),
      iconData: Icons.factory,
      hotlines: [
        {'name': 'สถาบันอุตสาหกรรม', 'number': '1369'},
        {'name': 'ศูนย์ความปลอดภัยอุตสาหกรรม', 'number': '1315'},
        {'name': 'หนวยงานออกใบอนุญาต', 'number': '1378'},
        {'name': 'สำนักงานสนับสนุนวิสาหกิจ', 'number': '1303'},
        {'name': 'กองทุนประกันสังคม', 'number': '1506'},
      ],
    ),
    CategoryData(
      title: 'สายด่วน\nธนาคาร',
      backgroundColor: const Color(0xFF8B5CF6),
      iconData: Icons.agriculture,
      hotlines: [
        {'name': 'สถาบันวิจัยเกษตร', 'number': '1344'},
        {'name': 'ศูนย์เรียนรู้การเกษตร', 'number': '1460'},
        {'name': 'กลุ่มจัดหาปุ๋ยและเมล็ดพันธุ์', 'number': '1404'},
        {'name': 'สำนักงานสมัชชาเกษตร', 'number': '1402'},
        {'name': 'เงินกู้การเกษตร', 'number': '1444'},
      ],
    ),
    CategoryData(
      title: 'สายด่วน\nสาธารญูปโภค',
      backgroundColor: const Color(0xFFEC4899),
      iconData: Icons.local_hospital,
      hotlines: [
        {'name': 'โรงพยาบาลส่วนกลาง', 'number': '1191'},
        {'name': 'ศูนย์ข้ามูลสุขภาพ', 'number': '1330'},
        {'name': 'สุขภาพจิตใจ ภูมิลำเนา', 'number': '1323'},
        {'name': 'ศูนย์อุบัติเหตุฉุกเฉิน', 'number': '1669'},
        {'name': 'สถาบันวัตถุเคมี', 'number': '1445'},
      ],
    ),
  ];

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
          SnackBar(content: Text('ไม่สามารถโทรออกได้: $e')),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page?.toInt() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      // Header
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: category.backgroundColor,
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(16),
                            bottomRight: Radius.circular(16),
                          ),
                        ),
                        child: Column(
                          children: [
                            const SizedBox(height: 8),
                            Text(
                              'สายด่วน THAILAND',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.2),
                              ),
                              child: Icon(
                                category.iconData,
                                size: 40,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              category.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Hotlines List
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: category.hotlines.length,
                          itemBuilder: (context, hotlineIndex) {
                            final hotline = category.hotlines[hotlineIndex];
                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                border: Border.all(
                                  color:
                                      category.backgroundColor.withOpacity(0.3),
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: category.backgroundColor
                                            .withOpacity(0.15),
                                      ),
                                      child: Icon(
                                        Icons.phone,
                                        size: 24,
                                        color: category.backgroundColor,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            hotline['name'] ?? '',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black87,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            hotline['number'] ?? '',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.phone_enabled,
                                        color: category.backgroundColor,
                                        size: 24,
                                      ),
                                      onPressed: () {
                                        _makePhoneCall(hotline['number'] ?? '');
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                );
              },
            ),
          ),

          // Bottom Navigation
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(
                  color: Colors.grey[300]!,
                  width: 1,
                ),
              ),
            ),
            child: Column(
              children: [
                // Dots Indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    categories.length,
                    (index) => Container(
                      width: _currentPage == index ? 30 : 10,
                      height: 10,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? Colors.grey[600]
                            : Colors.grey[300],
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        'ปิด',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.arrow_back,
                            color: _currentPage > 0
                                ? Colors.grey[600]
                                : Colors.grey[300],
                          ),
                          onPressed: _currentPage > 0
                              ? () => _pageController.previousPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  )
                              : null,
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.arrow_forward,
                            color: _currentPage < categories.length - 1
                                ? Colors.grey[600]
                                : Colors.grey[300],
                          ),
                          onPressed: _currentPage < categories.length - 1
                              ? () => _pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  )
                              : null,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryData {
  final String title;
  final Color backgroundColor;
  final IconData iconData;
  final List<Map<String, String>> hotlines;

  CategoryData({
    required this.title,
    required this.backgroundColor,
    required this.iconData,
    required this.hotlines,
  });
}
