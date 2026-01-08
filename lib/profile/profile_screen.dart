// profile_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../app_router.gr.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Profile Screen'),
            const SizedBox(height: 12),
            ElevatedButton(
              // PATHS-ONLY: Navigate to edit shell (relative to profile shell)
              // The 'edit' segment is defined under ProfileShellRoute
              // This goes to /main/profile/edit (which has 'image' as initial)
              onPressed:
                  () => context.router.root.navigate(
                    ProfileEditShellRoute(children: [EditImageRoute()]),
                  ),
              child: const Text('Edit Profile'),
            ),
          ],
        ),
      ),
    );
  }
}
