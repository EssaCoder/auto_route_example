// edit_image_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:auto_route_example/app.dart';
import 'package:auto_route_example/app_router.gr.dart';
import 'package:flutter/material.dart';

@RoutePage()
class EditImageScreen extends StatelessWidget {
  const EditImageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Edit Image'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.router.navigate(DashboardRoute()),
              child: const Text('Go to Dashboard'),
            ),
            ElevatedButton(
              onPressed: () {
                autoRouteNotifier.value = !autoRouteNotifier.value;
              },
              child: const Text('notify'),
            ),
          ],
        ),
      ),
    );
  }
}
