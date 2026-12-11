import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wonderwall/core/theme/app_theme.dart';

void main() {
  test('Wonderwall supports light and dark themes', () {
    expect(AppTheme.light.brightness, Brightness.light);
    expect(AppTheme.dark.brightness, Brightness.dark);
  });

  test('Wonderwall uses its brand colors', () {
    expect(AppTheme.light.colorScheme.primary, AppTheme.forest);
    expect(AppTheme.dark.colorScheme.primary, AppTheme.sand);
  });
}
