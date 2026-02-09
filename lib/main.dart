import 'package:dashly/dashly.dart';
import 'package:dashly/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserProvider())],
      child: const Dashly(),
    ),
  );
}
