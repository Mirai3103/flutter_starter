import 'package:flutter/material.dart';
import 'package:flutter_starter/app/router/route_names.dart';
import 'package:flutter_starter/features/auth/screens/login_screen.dart';
import 'package:flutter_starter/features/cart/screens/cart_screen.dart';
import 'package:flutter_starter/features/home/screens/home_screen.dart';
import 'package:flutter_starter/features/quiz/screens/quiz.dart';
import 'package:flutter_starter/features/shared/widgets/MainScaffold.dart';
import 'package:go_router/go_router.dart';

final goRouter = GoRouter(
  initialLocation: RouteNames.login,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainNavigationScaffold(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: RouteNames.home, builder: (c, s) => HomeScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: RouteNames.quiz, builder: (c, s) => QuizPage()),
        ]),
      ],
    ),

    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) =>
          const Scaffold(body: Center(child: Text('Hello, Flutter Starter!'))),
    ),
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) =>
          const Scaffold(body: Center(child: Text('Register Page'))),
    ),

    GoRoute(
      path: RouteNames.cart,
      builder: (context, state) => const CartScreen(),
    ),
  ],
);
