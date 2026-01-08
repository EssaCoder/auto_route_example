// delete_account_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:auto_route_example/app.dart';
import 'package:auto_route_example/app_router.gr.dart';
import 'package:flutter/material.dart';

@RoutePage()
class DeleteAccountScreen extends StatelessWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SizedBox(
            width: 220,
            child: ListTileTheme(
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Private'),
                    onTap: () async {
                      context.navigateTo(DeleteAccountPrivateRoute());
                    },
                  ),
                  ListTile(
                    title: const Text('DeleteAccountConfirmationRoute'),
                    onTap: () async {
                      context.navigateTo(DeleteAccountConfirmationRoute());
                    },
                  ),
                ],
              ),
            ),
          ),
          const VerticalDivider(width: 1),
          const Expanded(child: AutoRouter()),
        ],
      ),
    );
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('Delete Account'),
            ElevatedButton(
              onPressed: () {
                context.router.navigate(DeleteAccountConfirmationRoute());
              },
              child: Text('Go to Confirmation'),
            ),
            ElevatedButton(
              onPressed: () {
                context.router.navigate(DeleteAccountPrivateRoute());
              },
              child: Text('Go to Private'),
            ),
            Expanded(child: AutoRouter()),
          ],
        ),
      ),
    );
  }
}

@RoutePage()
class DeleteAccountPrivatePage extends StatelessWidget {
  const DeleteAccountPrivatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Column(children: [Text('Delete Account Private')])),
    );
  }
}

@RoutePage()
class DeleteAccountConfirmationPage extends StatelessWidget {
  const DeleteAccountConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Delete Account Confirmation'),
          ElevatedButton(
            onPressed: () {
              autoRouteNotifier.value = !autoRouteNotifier.value;
            },
            child: Text('Trigger Reevaluation'),
          ),
        ],
      ),
    );
  }
}
