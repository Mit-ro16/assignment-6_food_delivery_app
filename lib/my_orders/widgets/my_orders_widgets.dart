import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget billRow(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        const SizedBox(
          width: 20,
        ), 
        Expanded(
          child: Text(
            title,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: Color.fromRGBO(31, 25, 112, 1),
            ),
          ),
        ),

        SizedBox(
          width: 30,
          child: Text(
            value,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Color.from(
                alpha: 1,
                red: 0.122,
                green: 0.098,
                blue: 0.439,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
