import 'package:dashly/screens/auth/authscreen_style.dart';
import 'package:dashly/screens/screen_color.dart';
import 'package:dashly/screens/screen_sizes.dart';
import 'package:flutter/material.dart';

TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();

class LogInContainer extends StatefulWidget {
  const LogInContainer({super.key});

  @override
  State<LogInContainer> createState() => _LogInContainerState();
}

class _LogInContainerState extends State<LogInContainer> {
  bool hasUppercase = false;
  bool hasNumber = false;
  bool hasMinLength = false;
  bool hasSpecialChar = false;

  @override
  void initState() {
    super.initState();
    passwordController.addListener(_validatePassword);
  }

  void _validatePassword() {
    String password = passwordController.text;
    setState(() {
      hasUppercase = password.contains(RegExp(r'[A-Z]'));
      hasNumber = password.contains(RegExp(r'\d'));
      hasMinLength = password.length >= 8;
      hasSpecialChar = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    });
  }

  @override
  void dispose() {
    passwordController.removeListener(_validatePassword);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenSize.getScreenHeight(context) * 0.75,
      width: screenSize.getScreenWidth(context),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 40.0, left: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text("Welcome back", style: primaryFont(context)),
            Text(
              "Sign in to continue on Dashly",
              style: secondaryFont(context),
            ),
            SizedBox(height: 40.0),
            textFields("Email Address", context, emailController),
            SizedBox(height: 20.0),
            textFields("Password", context, passwordController),
            SizedBox(height: 10.0),

            // Password rules
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _passwordRule("At least 8 characters", hasMinLength),
                _passwordRule("Contains uppercase letter", hasUppercase),
                _passwordRule("Contains number", hasNumber),
                _passwordRule("Contains special character", hasSpecialChar),
              ],
            ),

            SizedBox(height: 20.0),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, 'Dashboard');
              },
              child: loginButton(context),
            ),
            SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account? ",
                  textAlign: TextAlign.center,
                  style: secondaryFont(
                    context,
                  ).copyWith(fontSize: 16, color: Colors.grey),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    "Sign up",
                    textAlign: TextAlign.center,
                    style: secondaryFont(
                      context,
                    ).copyWith(fontSize: 16, color: ringOneColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _passwordRule(String text, bool valid) {
    return Row(
      children: [
        Icon(
          valid ? Icons.check : Icons.close,
          color: valid ? Colors.green : Colors.red,
          size: 18,
        ),
        SizedBox(width: 5),
        Text(text, style: secondaryFont(context).copyWith(fontSize: 14)),
      ],
    );
  }
}

Widget textFields(
  String labelText,
  BuildContext context,
  TextEditingController controller,
) {
  return SizedBox(
    width: screenSize.getScreenWidth(context) * 0.9,
    child: TextFormField(
      keyboardType: TextInputType.text,
      textAlign: TextAlign.start,
      controller: controller,
      decoration: InputDecoration(
        hint: Text(
          labelText,
          style: secondaryFont(context).copyWith(fontSize: 18),
        ),
      ),
    ),
  );
}

Widget loginButton(BuildContext context) {
  return Container(
    width: screenSize.getScreenWidth(context) * 0.9,
    height: screenSize.getScreenHeight(context) * 0.06,
    decoration: BoxDecoration(
      color: ringOneColor,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Padding(
      padding: const EdgeInsets.only(top: 13.0),
      child: Text(
        "Sign in",
        textAlign: TextAlign.center,
        style: secondaryFont(
          context,
        ).copyWith(fontSize: 16, color: white, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
