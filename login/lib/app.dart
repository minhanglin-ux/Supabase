import 'package:flutter/material.dart';
import 'style.dart';
import 'login.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Login',
      home: const PantallaLogin(),
      theme: appTheme,
    );
  }
}
