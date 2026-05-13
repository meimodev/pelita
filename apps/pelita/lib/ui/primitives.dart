import 'package:flutter/material.dart';
import 'package:pelita_shared/pelita_shared.dart';

export 'package:pelita_shared/pelita_shared.dart';

// Mobile frame: shared base + SafeArea for iOS/Android device chrome.
class PFrame extends StatelessWidget {
  final Widget child;
  final bool dark;
  const PFrame({super.key, required this.child, this.dark = false});
  @override
  Widget build(BuildContext context) {
    return PFrameBase(
      dark: dark,
      child: SafeArea(bottom: false, child: child),
    );
  }
}
