import 'package:flutter/material.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  // Private constructor to prevent instantiation
  NavigationService._();

  // Singleton instance
  static final NavigationService instance = NavigationService._();

  // Navigate to a new page
  Future<T?> pushReplacement<T>(Widget page) {
    return navigatorKey.currentState!.pushReplacement(
      MaterialPageRoute(builder: (context) => page),
    );
  }
}
