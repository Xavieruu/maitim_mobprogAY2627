// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

// App name (change this one line to rename the app everywhere)
const String APP_NAME = 'Kwentuhan';

// Profile name (used in the AppBar and on the profile screen)
const String PROFILE_NAME = 'Ashton Xavier Maitim';

// Color palette (teal theme)
const Color FB_PRIMARY = Color(0xFF2A9D8F);
const Color FB_SECONDARY = Color(0xFF1F7A70);
const Color FB_DARK_PRIMARY = Color(0xFF264653);
const Color FB_LIGHT_PRIMARY = Color(0xFF8AD1C8);
const Color FB_TEXT_COLOR_WHITE = Color(0xFFF1FAF8);

// Used by PostCard, CustomInformation and the profile screen.
// Network image if the path starts with http, asset image otherwise,
// and null when the value is empty so the caller can show a fallback.
ImageProvider? imageProviderFor(String? path) {
  final value = path?.trim() ?? '';
  if (value.isEmpty) return null;
  if (value.startsWith('http://') || value.startsWith('https://')) {
    return NetworkImage(value);
  }
  return AssetImage(value);
}