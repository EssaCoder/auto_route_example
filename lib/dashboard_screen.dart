import 'package:auto_route/auto_route.dart';
import 'package:auto_route_example/app_router.gr.dart';
import 'package:flutter/material.dart';

@RoutePage()
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Dashboard Screen'),
            ElevatedButton(
              // PATHS-ONLY: Navigate to edit shell (relative to profile shell)
              // The 'edit' segment is defined under ProfileShellRoute
              // This goes to /main/profile/edit (which has 'image' as initial)
              onPressed: () {
                context.pushRoute(TestAnroidFirstRoute());
              },
              child: const Text('Navigate to First'),
            ),
          ],
        ),
      ),
    );
  }
}
