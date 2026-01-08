import 'package:flutter/material.dart';

import 'app_router.dart';

final autoRouteNotifier = ValueNotifier<bool>(true);

// app.dart (or main.dart)
final appRouter = AppRouter(); // one instance for the whole app

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter.config(reevaluateListenable: autoRouteNotifier),
      builder: (context, widget) => widget ?? const SizedBox(),
    );
  }
}
