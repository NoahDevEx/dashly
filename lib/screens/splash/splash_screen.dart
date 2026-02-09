import 'package:dashly/screens/screen_color.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushNamed(context, 'AuthScreen');
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Stack(
        children: <Widget>[
          Center(child: SizedBox(child: Image.asset("assets/Logo_.png"))),

          Padding(
            padding: const EdgeInsets.only(top: 230.0),
            child: Center(
              child: LoadingAnimationWidget.discreteCircle(
                color: ringOneColor,
                size: 20.0,
                secondRingColor: ringTwoColor,
                thirdRingColor: ringThreeColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
