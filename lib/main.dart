import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_persistence/components/state_app_demo_widget.dart';
import 'package:flutter_persistence/db/service/db_service.dart';
import 'package:path_provider/path_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DbService.instance();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SQL DEMO',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const StateAppDemoWidget(),
    );
  }
}
