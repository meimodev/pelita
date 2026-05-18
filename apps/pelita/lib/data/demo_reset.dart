import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pelita_shared/pelita_shared.dart';

/// Devtool — wipes session state so each dry run starts clean.
/// Wired to a 3-finger long-press in Account chrome (see `ThreeFingerLongPress`).
void resetDemoState(WidgetRef ref) {
  ref.read(authProvider.notifier).signOut();
  ref.read(currentPlanProvider.notifier).clear();
  ref.read(publishedPlansProvider.notifier).clear();
  ref.read(planElementsProvider.notifier).clear();
  ref.read(aiThinkingProvider.notifier).reset();
}

/// 3-finger long-press detector. Fires [onTrigger] once when three fingers
/// rest on the child for [hold]. Cancels if any pointer lifts early or pointer
/// count drops below three.
class ThreeFingerLongPress extends StatefulWidget {
  final Widget child;
  final VoidCallback onTrigger;
  final Duration hold;
  const ThreeFingerLongPress({
    super.key,
    required this.child,
    required this.onTrigger,
    this.hold = const Duration(milliseconds: 1200),
  });

  @override
  State<ThreeFingerLongPress> createState() => _ThreeFingerLongPressState();
}

class _ThreeFingerLongPressState extends State<ThreeFingerLongPress> {
  final Set<int> _active = {};
  Timer? _timer;

  void _cancel() {
    _timer?.cancel();
    _timer = null;
  }

  void _maybeStart() {
    if (_active.length >= 3 && _timer == null) {
      _timer = Timer(widget.hold, () {
        if (_active.length >= 3) widget.onTrigger();
        _timer = null;
      });
    }
  }

  @override
  void dispose() {
    _cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (e) {
        _active.add(e.pointer);
        _maybeStart();
      },
      onPointerUp: (e) {
        _active.remove(e.pointer);
        if (_active.length < 3) _cancel();
      },
      onPointerCancel: (e) {
        _active.remove(e.pointer);
        if (_active.length < 3) _cancel();
      },
      child: widget.child,
    );
  }
}
