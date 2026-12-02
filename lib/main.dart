import 'package:flutter/widgets.dart';
import 'package:posts_app/di/service_locator.dart';
import 'package:posts_app/presentation/app.dart';

void main() {
  setupDependencies();
  runApp(const MyApp());
}
