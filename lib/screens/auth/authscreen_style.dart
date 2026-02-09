import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextStyle primaryFont(BuildContext context) => GoogleFonts.poppins(
  fontSize: 24,
  color: Theme.of(context).colorScheme.primary,
  fontWeight: FontWeight.bold,
);

TextStyle secondaryFont(BuildContext context) => GoogleFonts.inter(
  fontSize: 20,
  color: Theme.of(context).colorScheme.secondary,
  fontWeight: FontWeight.normal,
);
