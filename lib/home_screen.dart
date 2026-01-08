// home_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:auto_route_example/app_router.gr.dart';
import 'package:auto_route_example/breadcrumbs_bar_widget.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(32),
          child: BreadcrumbsBar(),
        ),
      ),
      body: Row(
        children: [
          SizedBox(
            width: 220,
            child: ListTileTheme(
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Dashboard'),
                    onTap: () async {
                      final innerRouter = AutoRouter.innerRouterOf(
                        context,
                        HomeRoute.name,
                      );
                      innerRouter?.navigate(DashboardRoute());
                    },
                  ),
                  ListTile(
                    title: const Text('Settings'),
                    onTap: () async {
                      final innerRouter = AutoRouter.innerRouterOf(
                        context,
                        HomeRoute.name,
                      );
                      innerRouter?.navigate(SettingsRoute());
                    },
                  ),
                  ListTile(
                    title: const Text('Profile'),
                    onTap: () async {
                      final innerRouter = AutoRouter.innerRouterOf(
                        context,
                        HomeRoute.name,
                      );
                      innerRouter?.navigate(ProfileRoute());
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
  }
}
