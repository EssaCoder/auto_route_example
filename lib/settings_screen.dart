import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:auto_route_example/app.dart';
import 'package:flutter/material.dart';

@RoutePage()
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Settings Screen'),
            ElevatedButton(
              onPressed: () {
                autoRouteNotifier.value = !autoRouteNotifier.value;
              },
              child: Text('Trigger Reevaluation'),
            ),
          ],
        ),
      ),
    );
  }
}
