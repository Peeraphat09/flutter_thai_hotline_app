import 'package:flutter/material.dart';
import 'about_ui.dart';
import 'sub_a_home_ui.dart';
import 'sub_b_home_ui.dart';
import 'sub_c_home_ui.dart';
import 'sub_d_home_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({Key? key}) : super(key: key);

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  late PageController _pageController;
  int _currentIndex = 0;

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'การเดินทาง',
      'icon': Icons.local_taxi,
      'color': Color(0xFF2563EB),
      'page': const SubAHomeUI(),
    },
    {
      'name': 'อุบัติเหตุ-เหตุฉุกเฉิน',
      'icon': Icons.emergency,
      'color': Color(0xFF10B981),
      'page': const SubBHomeUI(),
    },
    {
      'name': 'ธนาคาร',
      'icon': Icons.account_balance,
      'color': Color(0xFF8B5CF6),
      'page': const SubCHomeUI(),
    },
    {
      'name': 'สาธารณูปโภค',
      'icon': Icons.electrical_services,
      'color': Color(0xFFEC4899),
      'page': const SubDHomeUI(),
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(() {
      setState(() {
        _currentIndex = _pageController.page?.toInt() ?? 0;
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
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        elevation: 0,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'สายด่วน THAILAND',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            iconSize: 28,
            color: Colors.white,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AboutUI()),
            ),
          ),
        ],
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return categories[index]['page'];
        },
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Colors.grey[300]!,
              width: 1,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            categories.length,
            (index) => GestureDetector(
              onTap: () => _pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      categories[index]['icon'],
                      size: 28,
                      color: _currentIndex == index
                          ? categories[index]['color']
                          : Colors.grey[400],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      categories[index]['name'].replaceAll('\n', ' '),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10,
                        color: _currentIndex == index
                            ? categories[index]['color']
                            : Colors.grey[400],
                        fontWeight: _currentIndex == index
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: null,
    );
  }
}
