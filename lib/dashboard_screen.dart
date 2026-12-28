import 'package:finepay/common/my_navigation_bar.dart';
import 'package:finepay/constante.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;
  void onBottomNavigation(int index) {
    currentIndex = index;
    setState(() {
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MyNavigationBar(
        currentIndex: currentIndex,
        onNavTap: onBottomNavigation,
      ),
      floatingActionButton: _fab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _fab() {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: AppColors.primaryBrown,
      child: Icon(Icons.fingerprint, color: AppColors.background),
    );
  }
}
