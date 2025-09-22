import 'dart:io';

import 'package:flutter/material.dart';


import 'package:url_strategy/url_strategy.dart';

import 'app.dart';

void main() {
  // WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  setPathUrlStrategy();
  HttpOverrides.global = MyHttpOverrides();
  // // Put your GetX controllers here



  runApp(const MyApp());

  // Future.delayed(
  //   const Duration(seconds: 2),
  // ).whenComplete(() => FlutterNativeSplash.remove());
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
