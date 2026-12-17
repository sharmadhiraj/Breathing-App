import 'package:breathing_app/app.dart';
import 'package:breathing_app/core/di/service_locator.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const BreathingApp());
}
