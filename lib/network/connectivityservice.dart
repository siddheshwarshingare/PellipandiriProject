// Import required packages
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as getx;
import 'package:pellipandiri/connectionerror/connectionerrorscreen.dart';

/// ConnectivityService
/// Handles network connectivity state and shows/hides error screen accordingly
class ConnectivityService {
  // Stream subscription to listen to connectivity changes
  late StreamSubscription<List<ConnectivityResult>> subscription;

  // Flag to track if error screen is currently showing
  bool _isShowingErrorScreen = false;

  // Timer to debounce rapid connectivity changes
  Timer? _debounceTimer;

  // Flag to prevent multiple initializations
  bool _isInitialized = false;

  /// Constructor
  /// Initializes connectivity checks if not already initialized
  ConnectivityService(BuildContext context) {
    if (!_isInitialized) {
      _isInitialized = true;
      _checkInitialConnectivity(context);
      _initializeConnectivityListener(context);
    }
  }

  /// Checks initial connectivity state when service starts
  Future<void> _checkInitialConnectivity(BuildContext context) async {
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult == ConnectivityResult.none) {
        _handleNoConnectivity(context);
      }
    } catch (e) {
      debugPrint('Error checking initial connectivity: $e');
    }
  }

  /// Sets up listener for connectivity changes
  /// Uses debounce to prevent rapid screen changes
  void _initializeConnectivityListener(BuildContext context) {
    subscription = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      debugPrint('Raw connectivity changed: $result');

      // Cancel existing timer if any
      _debounceTimer?.cancel();

      // Debounce connectivity changes with 500ms delay
      _debounceTimer = Timer(const Duration(milliseconds: 500), () {
        if (!context.mounted) return;

        if (result.contains(ConnectivityResult.none)) {
          _handleNoConnectivity(context);
        } else {
          _handleConnectionRestored();
        }
      });
    });
  }

  /// Handles case when no connectivity is detected
  /// Shows error screen if not already showing
  void _handleNoConnectivity(BuildContext context) {
    if (!_isShowingErrorScreen && context.mounted) {
      debugPrint('No connectivity detected - showing error screen');
      _isShowingErrorScreen = true;
      _navigateToOfflineScreen(context);
    }
  }

  /// Handles case when connectivity is restored
  /// Closes error screen if it was showing
  void _handleConnectionRestored() {
    if (_isShowingErrorScreen) {
      debugPrint('Connectivity restored - closing error screen');
      _isShowingErrorScreen = false;
      try {
        getx.Get.back();
      } catch (e) {
        debugPrint('Error closing connection error screen: $e');
      }
    }
  }

  /// Shows the offline error screen
  /// Uses PopScope to prevent back navigation
  Future<void> _navigateToOfflineScreen(BuildContext context) async {
    if (!context.mounted) return;

    try {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PopScope(
            canPop: false,
            child: const ConnectionErrorScreen(),
          ),
          fullscreenDialog: true,
        ),
      );
      _isShowingErrorScreen = false;
    } catch (e) {
      debugPrint('Error navigating to offline screen: $e');
    }
  }

  /// Cleanup method
  /// Cancels timer and subscription, resets flags
  void dispose() {
    _debounceTimer?.cancel();
    subscription.cancel();
    _isShowingErrorScreen = false;
    _isInitialized = false;
  }
}
