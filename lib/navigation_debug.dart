// navigation_debug.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';

/// Debug utilities for auto_route navigation
class NavigationDebug {
  static bool _enabled = kDebugMode;
  
  /// Enable/disable debug logging
  static void setEnabled(bool enabled) {
    _enabled = enabled;
  }
  
  /// Log current route stack for debugging
  static void logCurrentStack(StackRouter router, {String? context}) {
    if (!_enabled) return;
    
    final prefix = context != null ? '[$context] ' : '';
    debugPrint('${prefix}Current route stack:');
    
    _logRouterStack(router, 0);
  }
  
  static void _logRouterStack(StackRouter router, int depth) {
    final indent = '  ' * depth;
    final currentPath = router.currentPath;
    final name = router.runtimeType.toString();
    
    debugPrint('$indent$name: $currentPath');
    
    // Log children if any
    for (final child in router.stack) {
      if (child is StackRouter) {
        // _logRouterStack(child, depth + 1);
      }
    }
  }
  
  /// Log navigation attempt with result
  static void logNavigation(
    String path, {
    required StackRouter router,
    required bool success,
    String? context,
  }) {
    if (!_enabled) return;
    
    final prefix = context != null ? '[$context] ' : '';
    final status = success ? 'SUCCESS' : 'FAILED';
    final routerName = router.runtimeType.toString();
    
    debugPrint('${prefix}Navigation $status: $path via $routerName');
  }
  
  /// Safe navigation with logging
  static Future<void> navigatePath(
    StackRouter router,
    String path, {
    bool includePrefixMatches = false,
    String? context,
  }) async {
    if (!_enabled) {
      return router.navigatePath(path, includePrefixMatches: includePrefixMatches);
    }
    
    final prefix = context != null ? '[$context] ' : '';
    debugPrint('${prefix}Attempting navigation: $path (includePrefixMatches: $includePrefixMatches)');
    
    try {
      final result = await router.navigatePath(path, includePrefixMatches: includePrefixMatches);
      logNavigation(path, router: router, success: true, context: context);
    } catch (e) {
      debugPrint('${prefix}Navigation ERROR: $e');
      logNavigation(path, router: router, success: false, context: context);
    }
  }
}
