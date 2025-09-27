import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:start_hub/features/auth/presentation/pages/login_page.dart';
import 'package:start_hub/features/auth/presentation/pages/signup_page.dart';
import 'package:start_hub/features/hub_feed/presentation/pages/hub_feed_page.dart';
import 'package:start_hub/features/profile/presentation/pages/profile_page.dart';

final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupPage(),
    ),
    GoRoute(
      path: '/feed',
      builder: (context, state) => const HubFeedPage(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfilePage(),
    ),
  ],
);