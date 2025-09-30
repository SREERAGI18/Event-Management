import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../router/app_routes.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Intermediate Screen")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            context.push(AppRoutes.eventSessions);
          },
          child: const Text("Go to Event Sessions"),
        ),
      ),
    );
  }
}