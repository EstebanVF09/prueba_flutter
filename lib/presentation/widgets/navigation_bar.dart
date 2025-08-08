import 'package:flutter/material.dart';

class NavigationBarApp extends StatefulWidget {
  final ValueChanged<int> onPageSelected;
  final int selectedIndex;

  const NavigationBarApp({
    super.key,
    required this.onPageSelected,
    required this.selectedIndex,
  });

  @override
  State<NavigationBarApp> createState() => _NavigationBarApp();
}

class _NavigationBarApp extends State<NavigationBarApp> {
  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      onDestinationSelected: widget.onPageSelected,
      selectedIndex: widget.selectedIndex,
      destinations: const <Widget>[
        NavigationDestination(
          selectedIcon: Icon(Icons.home),
          icon: Icon(Icons.home_outlined),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Badge(child: Icon(Icons.notifications_sharp)),
          label: 'Favoritos',
        ),
      ],
    );
  }
}
