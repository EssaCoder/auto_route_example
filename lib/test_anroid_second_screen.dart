import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class TestAnroidSecondScreen extends StatefulWidget {
  const TestAnroidSecondScreen({super.key});

  @override
  State<TestAnroidSecondScreen> createState() => _TestAnroidSecondScreenState();
}

class _TestAnroidSecondScreenState extends State<TestAnroidSecondScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          // PATHS-ONLY: Navigate to edit shell (relative to profile shell)
          // The 'edit' segment is defined under ProfileShellRoute
          // This goes to /main/profile/edit (which has 'image' as initial)
          onPressed: () {
            context.pop();
          },
          child: const Text('Back'),
        ),
      ),
    );
  }
}
