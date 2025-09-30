import 'package:event_management/router/app_router.dart';
import 'package:flutter/material.dart';
import 'di/service_locator.dart' as di;

void main() async {
  await di.setupDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Event App',
      theme: ThemeData(primarySwatch: Colors.blue),
      routerConfig: appRouter,
    );
  }
}