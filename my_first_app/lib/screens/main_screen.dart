import 'package:flutter/material.dart';

import '../main.dart';
import 'form_screen.dart';
import 'travel_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: ProfileCard(),
      ),
    ),
    TravelScreen(),
    Center(child: Icon(Icons.camera_alt, size: 150, color: Colors.indigo)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(studentName), centerTitle: true),
      drawer: const AppDrawer(),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tìm kiếm'),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Chụp ảnh',
          ),
        ],
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  Widget _item(BuildContext context, IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () => Navigator.pop(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text(studentName),
            accountEmail: Text('0024415538@student.dthu.edu.vn'),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage(avatarPath),
            ),
          ),
          _item(context, Icons.inbox, 'Hộp thư'),
          _item(context, Icons.mail, 'Chính'),
          _item(context, Icons.people, 'Mạng xã hội'),
          _item(context, Icons.local_offer, 'Khuyến mãi'),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.arrow_back),
            title: const Text('Về Thực hành 3'),
            onTap: () =>
                Navigator.popUntil(context, (route) => route.isFirst),
          ),
          ListTile(
            leading: const Icon(Icons.edit_note),
            title: const Text('Nhập thông tin'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FormScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}