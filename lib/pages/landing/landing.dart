import 'package:flutter/material.dart';
import 'package:govtemplate/pages/landing/herosection.dart';
import 'package:govtemplate/pages/landing/widget/menubarwidget.dart';
import 'package:govtemplate/pages/landing/widget/topbarwidget.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Column(
        children: [
          // Top Info Bar
          TopBarWidget(),
          Menubarwidget(),
          Herosection(),

          // Header

          // Main Content
        ],
      ),
    );
  }

  Widget _navItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        text,
        style: const TextStyle(color: Colors.black87, fontSize: 14),
      ),
    );
  }
}
