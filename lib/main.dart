import 'package:flutter/material.dart';
import 'app_service.dart';
import 'app_model.dart';
import 'app_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AppLauncherScreen(),
    );
  }
}

class AppLauncherScreen extends StatefulWidget {
  const AppLauncherScreen({super.key});

  @override
  State<AppLauncherScreen> createState() => _AppLauncherScreenState();
}

class _AppLauncherScreenState extends State<AppLauncherScreen> {
  late Future<List<InstalledApp>> appsFuture;

  @override
  void initState() {
    super.initState();
    appsFuture = AppService.getInstalledApps();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: FutureBuilder<List<InstalledApp>>(
        future: appsFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final apps = snapshot.data!;
          return OrientationBuilder(
            builder: (context, Orientation orientation) {
              return GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                children: List.generate(apps.length, (index) {
                  final app = apps[index];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: AppButton(
                      name: app.name,
                      packageName: app.packageName,
                      icon: app.icon,
                      color: app.color,
                    ),
                  );
                }),
              );
            },
          );
        },
      ),
    );
  }
}
