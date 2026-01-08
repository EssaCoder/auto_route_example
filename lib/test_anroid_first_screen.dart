import 'package:auto_route/auto_route.dart';
import 'package:auto_route_example/app_router.gr.dart';
import 'package:flutter/material.dart';

@RoutePage()
class TestAnroidFirstScreen extends StatefulWidget {
  const TestAnroidFirstScreen({super.key});

  @override
  State<TestAnroidFirstScreen> createState() => _TestAnroidFirstScreenState();
}

class _TestAnroidFirstScreenState extends State<TestAnroidFirstScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          // PATHS-ONLY: Navigate to edit shell (relative to profile shell)
          // The 'edit' segment is defined under ProfileShellRoute
          // This goes to /main/profile/edit (which has 'image' as initial)
          onPressed: () {
            context.pushRoute(TestAnroidSecondRoute());
          },
          child: const Text('Navigate to Second'),
        ),
      ),
    );
  }
}
