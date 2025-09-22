import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'config/theme.dart';
// Ensure AppTheme is defined and exported in config/theme.dart
import 'routes/app_pages.dart';
import 'routes/app_bindings.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Official Website - Name Of Department',
    
  
      theme: ThemeData(
        primaryColor: const Color(0xFF0D6EFD),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF212529),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Color(0xFF212529)),
          bodyMedium: TextStyle(color: Color(0xFF212529)),
        ),
        fontFamily: 'Roboto',
      ),
      darkTheme: ThemeData(
        primaryColor: const Color(0xFF0D6EFD),
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          foregroundColor: Color(0xFFE9ECEF),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Color(0xFFE9ECEF)),
          bodyMedium: TextStyle(color: Color(0xFFE9ECEF)),
        ),
        fontFamily: 'Roboto',
      ),
   
      initialBinding: AppBindings(),
      getPages: AppPages.pages,
    );
  }
}
