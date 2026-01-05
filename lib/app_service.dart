import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_device_apps/flutter_device_apps.dart';
import 'package:palette_generator/palette_generator.dart';
import 'app_model.dart';

class AppService {
  static Future<List<InstalledApp>> getInstalledApps() async {
    final apps = await FlutterDeviceApps.listApps(
      includeSystem: false, // Skip system apps (Settings, Phone, etc.)
      onlyLaunchable: true, // Only apps with launcher icons
      includeIcons: true, // Don't load icon bytes (better performance)
    );

    final List<InstalledApp> result = [];

    for (final app in apps) {
      final Uint8List icon = app.iconBytes!;

      final color = await _dominantColor(icon);

      result.add(
        InstalledApp(
          name: app.appName!,
          packageName: app.packageName!,
          icon: icon,
          color: color,
        ),
      );
    }

    return result;
  }

  static Future<Color> _dominantColor(Uint8List icon) async {
    final palette = await PaletteGenerator.fromImageProvider(MemoryImage(icon));
    return palette.dominantColor?.color ?? Colors.blue;
  }
}
