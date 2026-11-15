// ignore_for_file: unnecessary_nullable_for_final_variable_declarations

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:app/ui/utils/web_navigation/web_navigation.dart';

export 'package:app/config_slim.dart' show DEFAULT_ORIENTATIONS;

const String _debugServerUrlAndroid = "http://10.0.2.2:3000"; // Android emulator host
const String _debugServerUrlIosAndWeb =
    "http://localhost:3000"; // This address is for iOS simulator and web browsers
const String _webDevServerOrigin = "http://localhost:51758";

const _debugServerUrlOverride = String.fromEnvironment("DEBUG_SERVER_URL");

const String _serverUrl = "https://localhost:3000";
const String? _alternativeDemoAccountServerUrl = null;

const String? HELP_CENTER_URL = null;
const bool APP_AVAILABLE_FROM_GOOGLE_PLAY_STORE = false;
const int? APPLE_APP_STORE_APP_ID = null;

String? getAlternativeDemoAccountServerUrl() {
  if (kReleaseMode) {
    return _alternativeDemoAccountServerUrl;
  } else {
    return null;
  }
}

String serverAddressForSignIn(String currentServerAddress) {
  if (getAlternativeDemoAccountServerUrl() == null) {
    return currentServerAddress;
  } else {
    return _serverUrl;
  }
}

String serverAddressForDemoAccountLogin(String currentServerAddress) {
  final alternativeServerUrl = getAlternativeDemoAccountServerUrl();
  if (alternativeServerUrl == null) {
    return currentServerAddress;
  } else {
    return alternativeServerUrl;
  }
}

String defaultServerUrl() {
  if (kReleaseMode) {
    return _serverUrl;
  }

  if (_debugServerUrlOverride.isNotEmpty) {
    return _debugServerUrlOverride;
  }

  if (kIsWeb) {
    final pageOrigin = getServerAddressFromBrowserAddressBar();
    return pageOrigin == _webDevServerOrigin ? _debugServerUrlIosAndWeb : pageOrigin;
  } else if (Platform.isIOS) {
    return _debugServerUrlIosAndWeb;
  } else if (Platform.isAndroid) {
    return _debugServerUrlAndroid;
  } else {
    throw UnimplementedError();
  }
}

const String? GIT_COMMIT_ID = bool.hasEnvironment("GIT_COMMIT_ID")
    ? String.fromEnvironment("GIT_COMMIT_ID")
    : null;
