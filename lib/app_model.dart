import 'dart:typed_data';
import 'package:flutter/material.dart';

class InstalledApp {
  final String name;
  final String packageName;
  final Uint8List icon;
  final Color color;

  InstalledApp({
    required this.name,
    required this.packageName,
    required this.icon,
    required this.color,
  });
}
