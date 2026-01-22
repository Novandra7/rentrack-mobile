import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rentrack/providers/api/avg_duration_provider.dart';
import 'package:rentrack/providers/api/detail_rental_provider.dart';
import 'package:rentrack/providers/api/notification_provider.dart';
import 'package:rentrack/providers/api/vehicle_active_provider.dart';
import 'package:rentrack/providers/api/vehicle_rent_provider.dart';
import 'package:rentrack/providers/user_provider.dart';
import 'package:rentrack/screens/account/account_new.dart';
import 'package:rentrack/screens/history/history_screen.dart';
import 'package:rentrack/screens/home/home_screen.dart';

class IndexScreen extends StatefulWidget {
  const IndexScreen({super.key});

  @override
  State<IndexScreen> createState() => _IndexScreenState();
}

class _IndexScreenState extends State<IndexScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    HistoryScreen(),
    AccountScreenNew(),
  ];

  final List<Map<String, dynamic>> _menuItems = [
    {'icon': Icons.home, 'label': 'Home'},
    {'icon': Icons.history, 'label': 'History'},
    {'icon': Icons.account_circle, 'label': 'Account'},
  ];

  void _onSelectPage(int index) {
    setState(() => _selectedIndex = index);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _getAppBarForPage(_selectedIndex),
      drawerEdgeDragWidth: MediaQuery.of(context).size.width * 0.4,
      drawer: Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Consumer<UserProvider>(
              builder: (context, user, child) => Container(
                color: Theme.of(context).colorScheme.primary,
                padding: EdgeInsets.only(left: 20, top: 10),
                height: 130,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    spacing: 15,
                    children: [
                      CircleAvatar(
                        radius: 25,
                        child: Icon(Icons.person, color: Colors.black),
                        backgroundColor: Colors.white,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.user!.username,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            user.user!.email,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            ..._menuItems.asMap().entries.map((entry) {
              int index = entry.key;
              var item = entry.value;
              bool isSelected = index == _selectedIndex;

              return ListTile(
                leading: Icon(
                  item['icon'],
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey,
                ),
                title: Text(
                  item['label'],
                  style: TextStyle(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Colors.black,
                  ),
                ),
                selected: isSelected,
                onTap: () => _onSelectPage(index),
              );
            }),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red)),
              onTap: () {
                // Tambahkan aksi logout di sini
              },
            ),
          ],
        ),
      ),

      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: _selectedIndex == 2
              ? _pages[_selectedIndex]
              : Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 35,
                    vertical: 20,
                  ),
                  child: _pages[_selectedIndex],
                ),
        ),
      ),
    );
  }

  Future<void> _refreshData() async {
    switch (_selectedIndex) {
      case 0:
        await Future.wait([
          context.read<NotificationProvider>().fetchData(),
          context.read<VehicleActiveProvider>().fetchData(),
          context.read<VehicleRentProvider>().fetchData(),
          context.read<DetailRentalProvider>().fetchData(),
          context.read<AvgDurationProvider>().fetchData(),
        ]);
        break;
      case 1:
        break;
      case 2:
        break;
    }
  }

  PreferredSizeWidget? _getAppBarForPage(int index) {
    final page = _pages[index];
    if (page is HomeScreen) return page.appBar;
    // if (page is HistoryScreen) return page.appBar;
    if (page is AccountScreenNew) return page.appBar;
    return null;
  }
}
