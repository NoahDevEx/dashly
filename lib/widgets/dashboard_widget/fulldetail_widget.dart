import 'package:dashly/models/user_profile%20.dart';
import 'package:dashly/screens/auth/authscreen_style.dart';
import 'package:dashly/screens/screen_color.dart';
import 'package:flutter/material.dart';

Widget profilePicture(BuildContext context, UserProfile user) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      CircleAvatar(
        radius: 75,
        backgroundImage: NetworkImage(user.image),
        onBackgroundImageError: (_, __) {},
      ),
      const SizedBox(height: 5),
      Text(
        user.fullName,
        style: secondaryFont(context).copyWith(
          color: ringTwoColor,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    ],
  );
}
