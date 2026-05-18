import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../ui/primitives.dart';

class TabShell extends StatelessWidget {
  final Widget child;
  final String location;
  const TabShell({super.key, required this.child, required this.location});
  @override
  Widget build(BuildContext context) {
    String active = 'home';
    if (location.startsWith('/plans')) {
      active = 'plans';
    } else if (location.startsWith('/publish')) {
      active = 'publish';
    } else if (location.startsWith('/account')) {
      active = 'account';
    }
    return Scaffold(
      backgroundColor: PColors.cream,
      body: child,
      bottomNavigationBar: PTabBar(
        active: active,
        showPublish: true,
        onTab: (id) => context.go('/$id'),
      ),
    );
  }
}
