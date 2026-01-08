import 'package:auto_route/auto_route.dart';
import 'package:auto_route_example/app_router.gr.dart';
import 'package:flutter/material.dart';


@RoutePage()
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Splash Screen'),
            ElevatedButton(
              onPressed: () {
                context.pushRoute(const HomeRoute());
              },
              child: const Text('notify'),
            ),
          ],
        ),
      ),
    );
  }
}
