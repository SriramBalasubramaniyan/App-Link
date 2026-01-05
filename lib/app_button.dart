import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_device_apps/flutter_device_apps.dart';

class AppButton extends StatelessWidget {
  final String name;
  final String packageName;
  final Uint8List icon;
  final Color color;

  const AppButton({
    super.key,
    required this.name,
    required this.packageName,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      enableFeedback: true,
      elevation: 7,
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      onPressed: () {
        FlutterDeviceApps.openApp(packageName);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.memory(
            icon,
            fit: BoxFit.cover,
            width: 50,
            height: 50,
            alignment: Alignment.center,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              name,
              softWrap: true,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold,color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
