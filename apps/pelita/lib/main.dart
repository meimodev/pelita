import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pelita_shared/pelita_shared.dart';
import 'router.dart';

void main() {
  PLog.init();
  runApp(const ProviderScope(child: PelitaApp()));
}

class PelitaApp extends ConsumerWidget {
  const PelitaApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    return MaterialApp.router(
      title: 'Pelita',
      debugShowCheckedModeBanner: false,
      theme: pelitaTheme(),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: appRouter,
    );
  }
}
