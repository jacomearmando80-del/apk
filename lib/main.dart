import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'intro_screen.dart';
import 'webview_screen.dart';
import 'test_screen.dart';

void main() {
  runApp(const MyApp());
}

final GoRouter _router = GoRouter(
  routes: <GoRoute>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const IntroScreen();
      },
    ),
    GoRoute(
      path: '/webview',
      builder: (BuildContext context, GoRouterState state) {
        return const WebViewScreen();
      },
    ),
    GoRoute(
      path: '/test',
      builder: (BuildContext context, GoRouterState state) {
        return const TestScreen();
      },
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      title: 'Corporacion JF',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
    );
  }
}
