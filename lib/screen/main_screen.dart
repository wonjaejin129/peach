import 'package:flutter/material.dart';
import 'realtime_screen.dart';
import 'settlement_result_screen.dart';
import 'friends_screen.dart';
import 'product_search_screen.dart';
import 'settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    RealtimeMarketScreen(),
    SettlementResultScreen(),
    FriendsScreen(),
    ProductSearchScreen(),
    SettingsScreen(),
  ];

  void _onTap(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF7AA500),
        unselectedItemColor: Colors.grey,
        onTap: _onTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time_outlined),
            label: "실시간",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assessment_outlined),
            label: "정산결과",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            label: "친구관리",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: "품목검색",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: "설정",
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
        backgroundColor: const Color(0xFFB5CA70),
        onPressed: () {},
        child: const Icon(Icons.refresh, color: Colors.white),
      )
          : null,
    );
  }
}
