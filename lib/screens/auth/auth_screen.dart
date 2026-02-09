import 'package:dashly/screens/screen_color.dart';
import 'package:dashly/screens/screen_sizes.dart';
import 'package:dashly/widgets/auth_login_widget/login_widget.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SingleChildScrollView(
        child: Stack(
          children: <Widget>[
            Container(
              height: screenSize.getScreenHeight(context),
              width: screenSize.getScreenWidth(context),
              decoration: BoxDecoration(gradient: loginGradient),
            ),

            Positioned(bottom: 0.0, child: LogInContainer()),
          ],
        ),
      ),
    );
  }
}
