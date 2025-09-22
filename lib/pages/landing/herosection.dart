import 'package:custom_sliding_segmented_control/custom_sliding_segmented_control.dart';
import 'package:flutter/material.dart';
import 'package:govtemplate/config/constants.dart';
import 'package:govtemplate/config/responsive.dart';

class Herosection extends StatefulWidget {
  const Herosection({super.key});

  @override
  State<Herosection> createState() => _HerosectionState();
}

class _HerosectionState extends State<Herosection> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final gutterpadding = Responsive.getHorizontalPadding(context);
    return Center(
      child: Container(
        color: Color(0xff1b1b1b),

        height: 554,

        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: gutterpadding,
            vertical: 50,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Brand Logo
                  Container(
                    width: 160,
                    height: 160,
                    color: Colors.white,
                    alignment: Alignment.center,
                    child: const Text(
                      "BRAND LOGO\n160 x 160",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Sub Headline
                  const Text(
                    "Sub- Headline- 1",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Brand Heading
                  const Text(
                    "BRAND HEADING-2",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Body Text
                  const Text(
                    "BODY TEXT - 3",
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),

              // Right Section (Card with Tabs)
              Container(
                width: 450,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    // Custom Sliding Segmented Control
                    Container(
                      padding: const EdgeInsets.all(20),
                      child: CustomSlidingSegmentedControl<int>(
                        isStretch: true,
                        fromMax: true,
                        initialValue: selectedTab,
                        children: const {
                          0: Text(
                            "What's new",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          1: Text(
                            "Important information",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        },
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 162, 161, 161),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        thumbDecoration: BoxDecoration(
                          color: darkbluecolor,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        onValueChanged: (value) {
                          setState(() => selectedTab = value);
                        },
                      ),
                    ),

                    // Tab Content (List)
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: selectedTab == 0
                            ? [
                                newsItem(
                                  "Description of what’s new 2 goes here.",
                                  "DD/MM/YYYY",
                                  true,
                                ),
                                newsItem(
                                  "Description of what’s new 2 goes here.",
                                  "DD/MM/YYYY",
                                  true,
                                ),
                                newsItem(
                                  "Description of what’s new 2 goes here.",
                                  "DD/MM/YYYY",
                                  true,
                                ),
                                newsItem(
                                  "Description of what’s new 2 goes here.",
                                  "12/09/2023",
                                  false,
                                ),
                              ]
                            : [
                                newsItem(
                                  "Important info goes here.",
                                  "10/09/2023",
                                  false,
                                ),
                                newsItem(
                                  "Another important update.",
                                  "05/09/2023",
                                  true,
                                ),
                              ],
                      ),
                    ),

                    // View All Button
                    Container(
                      padding: const EdgeInsets.all(16),
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(12),
                        ),
                      ),
                      child: Text(
                        selectedTab == 0
                            ? "View All What's New"
                            : "View All Important Info",
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget newsItem(String desc, String date, bool hasDoc) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    desc,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: darkbluecolor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: TextStyle(fontSize: 12, color: darkbluecolor),
                  ),
                ],
              ),
            ),
            if (hasDoc)
              Row(
                children: const [
                  Icon(Icons.attach_file, size: 16, color: Colors.black54),
                  SizedBox(width: 4),
                  Text(
                    "Document Type",
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
          ],
        ),
        const Divider(),
      ],
    );
  }
}


