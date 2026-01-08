// breadcrumbs_bar_widget.dart

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class BreadcrumbsBar extends StatelessWidget {
  const BreadcrumbsBar({super.key});

  @override
  Widget build(BuildContext context) {
    // Example: /main/profile/edit => ['','main','profile','edit']
    final raw = context.router.currentPath; // includes leading '/'
    final parts = raw.split('/'); // first is '' because path starts with '/'

    // Build cumulative paths: '/main', '/main/profile', '/main/profile/edit'
    final segments = <({String label, String path})>[];
    final buffer = StringBuffer();
    for (var i = 1; i < parts.length; i++) {
      final p = parts[i];
      if (p.isEmpty) continue;
      buffer.write('/');
      buffer.write(p);
      segments.add((label: _titleize(p), path: buffer.toString()));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (var i = 0; i < segments.length; i++) ...[
            InkWell(
              onTap: () => context.router.navigatePath(segments[i].path),
              child: Text(
                segments[i].label,
                style: TextStyle(
                  fontWeight:
                      i == segments.length - 1
                          ? FontWeight.w600
                          : FontWeight.w400,
                  decoration:
                      i == segments.length - 1
                          ? TextDecoration.none
                          : TextDecoration.underline,
                ),
              ),
            ),
            if (i != segments.length - 1)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text('›'),
              ),
          ],
        ],
      ),
    );
  }

  String _titleize(String slug) {
    // turn 'edit-profile' or 'dashboard' into 'Edit Profile'/'Dashboard'
    return slug
        .split('-')
        .where((s) => s.isNotEmpty)
        .map((s) => s[0].toUpperCase() + s.substring(1))
        .join(' ');
  }
}
