import 'package:flutter/material.dart';
import 'package:govtemplate/config/allassets.dart';
import 'package:govtemplate/config/constants.dart';

class TopBarWidget extends StatelessWidget {
  const TopBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: darkbluecolor,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Flag + Text
          Row(
            children: [
              Image.asset(Allassets.indiaflag, height: 40),
              const SizedBox(width: 6),
              const Text(
                "Government of India",
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),

          // Right Side
          Row(
            children: [
              const Text(
                "Skip to Main Content",
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
              const VerticalDivider(color: Colors.grey, width: 24),
              Row(
                children: const [
                  Text("A-", style: TextStyle(color: Colors.white)),
                  SizedBox(width: 6),
                  Text("A", style: TextStyle(color: Colors.white)),
                  SizedBox(width: 6),
                  Text("A+", style: TextStyle(color: Colors.white)),
                ],
              ),
              const VerticalDivider(color: Colors.grey, width: 24),
              Row(
                children: const [
                  Icon(Icons.language, color: Colors.white, size: 16),
                  SizedBox(width: 4),
                  Text(
                    "Language",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  Icon(Icons.arrow_drop_down, color: Colors.white, size: 16),
                ],
              ),
              const VerticalDivider(color: Colors.grey, width: 24),
              Row(
                children: const [
                  Icon(Icons.accessibility_new, color: Colors.white, size: 16),
                  SizedBox(width: 4),
                  Text(
                    "More",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
