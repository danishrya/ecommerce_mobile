import 'package:flutter/material.dart';

class MainColor{
  MainColor._();

  static const primaryColor = MaterialColor(0xff7E99A3, {
  200: Color(0xB47E99A3),
  400: Color(0xFF637A82), // Lebih gelap dari 7E99A3
  600: Color(0xFF4C5E65), // Lebih gelap dari 637A82
  800: Color(0xFF354248), // Lebih gelap dari 4C5E65
  });

  static const buttoncolor = MaterialColor(0xff4C585B, {
  // Ini adalah shade yang lebih terang dari warna utama
  200: Color(0xff7A898D), 
  400: Color(0xff636E73),

  // Ini adalah shade yang lebih gelap dari warna utama (0xff4C585B)
  600: Color(0xff3D474A), 
  800: Color(0xff2F3538),
});

 static const blackColor = MaterialColor(0xff27214D, {
    200: Color(0xFF222222),
    400: Color(0xFF444444),
    600: Color(0xFF666666),
    800: Color(0xFF999999),
  });


  static const whiteColor = MaterialColor(0xffFAFAFA, {
    400: Color(0xffF5F5F5),
    500: Color(0xffE0E0E0),
    600: Color(0xffCCCCCC),
    800: Color(0xffB8B8B8),
  });

  static const greenColor = MaterialColor(0xFF4CD964, {
    200: Color(0xFF7CDB94),
    400: Color(0xFF60D47D),
    600: Color(0xFF44C35A),
    800: Color(0xFF329645),
  });
}