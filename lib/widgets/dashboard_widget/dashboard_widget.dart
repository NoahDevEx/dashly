import 'dart:ui';
import 'package:dashly/models/user_profile%20.dart';
import 'package:dashly/screens/auth/authscreen_style.dart';
import 'package:dashly/screens/screen_color.dart';
import 'package:dashly/screens/screen_sizes.dart';
import 'package:flutter/material.dart';

Widget postCard(BuildContext context, UserProfile user) {
  ImageProvider imageProvider;

  if (user.thumbnail.startsWith('assets/')) {
    imageProvider = AssetImage(user.thumbnail);
  } else {
    imageProvider = NetworkImage(user.thumbnail);
  }

  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
      boxShadow: [
        BoxShadow(color: black.withOpacity(0.2), offset: Offset(0.5, 1.5)),
      ],
    ),
    child: Align(
      alignment: Alignment.bottomCenter,
      child: ClipRRect(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            height: screenSize.getScreenHeight(context) * 0.09,
            width: double.infinity,
            padding: const EdgeInsets.all(6),
            color: black.withOpacity(0.25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.fullName,
                  maxLines: 1,
                  softWrap: true,
                  style: secondaryFont(
                    context,
                  ).copyWith(color: ringTwoColor, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  user.shortDescription,
                  maxLines: 1,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: secondaryFont(
                    context,
                  ).copyWith(color: white, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
