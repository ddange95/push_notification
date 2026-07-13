import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';

class DeepLinkService {
  static final DeepLinkService _instance = DeepLinkService._internal();
  factory DeepLinkService() => _instance;
  DeepLinkService._internal();

  late AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<void> initialize() async {
    _appLinks = AppLinks();

    // Check for initial link when app is opened from a terminated state
    final initialUri = await _appLinks.getInitialLink();
    if (initialUri != null) {
      _handleLink(initialUri);
    }

    // Listen for links when app is in background or foreground
    _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
      _handleLink(uri);
    });
  }

  void _handleLink(Uri uri) {
    debugPrint('Deep Link Received: $uri');

    // जर Navigator अजून तयार नसेल, तर थोडा वेळ थांबून पुन्हा प्रयत्न करा
    if (navigatorKey.currentState == null) {
      Future.delayed(const Duration(milliseconds: 500), () => _handleLink(uri));
      return;
    }

    if (uri.scheme == 'pushnotification') {
      if (uri.path == '/home' || uri.host == 'home') {
        // Navigate to Home Page
        navigatorKey.currentState?.pushNamedAndRemoveUntil(
          '/home',
          (route) => false,
        );
      }
    }
  }

  void dispose() {
    _linkSubscription?.cancel();
  }
}
