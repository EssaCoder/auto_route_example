// app_router.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'app_router.gr.dart';

@AutoRouterConfig()
final class AppRouter extends RootStackRouter {
  AppRouter() : super(navigatorKey: Routers.navigatorKey);

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: TestAnroidFirstRoute.page),
    AutoRoute(page: TestAnroidSecondRoute.page),
    AutoRoute(
      page: HomeRoute.page,
      initial: true,
      path: '/main',
      children: [
        AutoRoute(path: 'dashboard', page: DashboardRoute.page, initial: true),
        AutoRoute(path: 'settings', page: SettingsRoute.page),
        AutoRoute(
          path: 'profile',
          page: ProfileShellRoute.page,
          children: [
            AutoRoute(path: '', page: ProfileRoute.page, initial: true),

            // TURN EDIT INTO A SHELL WITH ITS OWN OUTLET:
            AutoRoute(
              path: 'edit',
              page: ProfileEditShellRoute.page, // /main/profile/edit/*
              children: [
                AutoRoute(
                  path: 'image',
                  page: EditImageRoute.page,
                  initial: true,
                ),
                AutoRoute(path: 'data', page: EditDataRoute.page),
                AutoRoute(
                  path: 'delete',
                  page: DeleteAccountRoute.page,
                  children: [
                    AutoRoute(
                      path: '',
                      page: DeleteAccountPrivateRoute.page,
                      initial: true,
                    ),
                    AutoRoute(
                      path: 'confirmation',
                      page: DeleteAccountConfirmationRoute.page,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ];
}

final class Routers {
  Routers._();
  static final navigatorKey = GlobalKey<NavigatorState>();
}
// profile_shell_page.dart

@RoutePage()
class ProfileShellPage extends StatelessWidget {
  const ProfileShellPage({super.key});
  @override
  Widget build(BuildContext context) => const AutoRouter(); // outlet
}

@RoutePage()
class ProfileEditShellPage extends StatelessWidget {
  const ProfileEditShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: Row(
        children: [
          SizedBox(
            width: 220,
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                ListTile(
                  title: const Text('Edit Image'),
                  // PATHS-ONLY: Relative path within edit shell
                  onTap: () => context.navigateTo(EditImageRoute()),
                ),
                ListTile(
                  title: const Text('Edit Data'),
                  onTap: () => context.navigateTo(EditDataRoute()),
                ),
                ListTile(
                  title: const Text('Delete Account'),
                  onTap:
                      () => context.navigateTo(
                        DeleteAccountRoute(
                          children: [DeleteAccountPrivateRoute()],
                        ),
                      ),
                ),
              ],
            ),
          ),
          const VerticalDivider(width: 1),
          const Expanded(child: AutoRouter()),
        ],
      ),
    );
  }
}
