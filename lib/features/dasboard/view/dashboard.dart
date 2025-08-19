import 'package:app/app/palette.dart';
import 'package:app/features/bookings/view/bookings.dart';
import 'package:app/features/home/view/home_page.dart';
import 'package:app/features/map/view/map_view.dart';
import 'package:app/features/notifications/view/notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Dashboard extends ConsumerStatefulWidget {
  const Dashboard({super.key});

  @override
  ConsumerState<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends ConsumerState<Dashboard> {
  static const List<Widget> _widgetOptions = <Widget>[
    HomePage(),
    Bookings(),
    MapView(),
    Notifications(),
  ];

  int tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(tabIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: 'Map'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: 'Notifications',
          ),
        ],
        currentIndex: tabIndex,
        // selectedItemColor: Palette.primary,
        // unselectedItemColor: Palette.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  void _onItemTapped(int value) {
    tabIndex = value;
    setState(() {});
  }
}
