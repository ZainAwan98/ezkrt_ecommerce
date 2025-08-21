import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class PersistentTabControllerSingleton {
  static final PersistentTabControllerSingleton _instance =
      PersistentTabControllerSingleton._internal();

  factory PersistentTabControllerSingleton() => _instance;

  PersistentTabController? _controller;

  PersistentTabControllerSingleton._internal() {
    _initializeController();
  }

  // Getter for the controller
  PersistentTabController get controller => _controller!;

  // Initialize the controller
  void _initializeController() {
    _controller = PersistentTabController(initialIndex: 0);
  }

  // Method to reset the controller (reinitialize)
  void resetController() {
    // _controller?.dispose(); // Dispose the current instance
    // _initializeController(); // Reinitialize
      _controller = PersistentTabController(initialIndex: 0);
  }

  // Dispose the controller manually if needed
  void disposeController() {
    _controller?.dispose();
    _controller = null;
  }
}

final persistentTabControllerSingleton = PersistentTabControllerSingleton();
