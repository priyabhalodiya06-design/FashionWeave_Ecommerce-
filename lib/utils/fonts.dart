import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
TextStyle myTextStyle({
  double fontsize = 15,
  FontWeight fontweight = FontWeight.normal,
  Color color = Colors.black,
}){
  return GoogleFonts.poppins(
      fontSize: fontsize,
  fontWeight: fontweight,
  color: color);
}