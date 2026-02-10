import 'package:dashly/models/user_profile%20.dart' show UserProfile;
import 'package:dashly/screens/auth/authscreen_style.dart';
import 'package:dashly/screens/screen_color.dart';
import 'package:dashly/screens/screen_sizes.dart';
import 'package:dashly/widgets/dashboard_widget/fulldetail_widget.dart';
import 'package:flutter/material.dart';

class FullDetail extends StatelessWidget {
  final UserProfile user;
  const FullDetail({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 10.0, left: 10.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back_rounded, size: 25.0, color: white),
              ),
            ),
            SizedBox(
              height: screenSize.getScreenHeight(context) * 0.33,
              width: double.infinity,
              child: user.image.startsWith('assets/')
                  ? Image.asset(user.image, fit: BoxFit.cover)
                  : Image.network(
                      user.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Container(color: Colors.grey),
                    ),
            ),

            // Back button
            Positioned(
              top: 10,
              left: 10,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back, size: 26),
              ),
            ),

            Positioned(
              top: screenSize.getScreenHeight(context) * 0.22,
              left: 0,
              right: 0,
              child: profilePicture(context, user),
            ),

            // Details
            Padding(
              padding: const EdgeInsets.only(top: 350),
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 20,
                ),
                children: [
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 1,
                    color: Colors.grey[100],
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Profile Information",
                            style: secondaryFont(context).copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: black,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Email: ${user.email}",
                            style: secondaryFont(context),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Phone: ${user.phone}",
                            style: secondaryFont(context),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Location: ${user.city}, ${user.country}",
                            style: secondaryFont(context),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 1,
                    color: Colors.grey[100],
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "About",
                            style: secondaryFont(context).copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: black,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "This section represents additional profile information "
                            "that would normally be provided by the backend. "
                            "The current API does not expose long-form biography data.",
                            style: secondaryFont(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
