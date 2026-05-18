import 'package:flutter/widgets.dart';

import 'plog.dart';

class NavigationLogger extends NavigatorObserver {
  String _nameOf(Route<dynamic>? route) {
    if (route == null) return '<none>';
    return route.settings.name ?? route.settings.toString();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    PLog.nav('push', from: _nameOf(previousRoute), to: _nameOf(route));
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    PLog.nav('pop', from: _nameOf(route), to: _nameOf(previousRoute));
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    PLog.nav('replace', from: _nameOf(oldRoute), to: _nameOf(newRoute));
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    PLog.nav('remove', from: _nameOf(route), to: _nameOf(previousRoute));
  }
}
