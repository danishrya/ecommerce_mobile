import 'package:ecommerce_mobile/features/onboarding/on_boarding2.dart';
import 'package:ecommerce_mobile/preferences/color.dart';
import 'package:flutter/material.dart';

class FirstOnBoarding extends StatelessWidget {
  const FirstOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Flexible(
            flex: 65,
            child: Container(
              decoration: BoxDecoration(
                color: MainColor.primaryColor[600],
                image: DecorationImage(
                  image: AssetImage('assets/images/logo.png'),
                  alignment: Alignment(0, 0.5),
                  scale: 1,
                ),
              ),
            ),
          ),
          Flexible(
            flex: 35,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 50),
              decoration: BoxDecoration(color: Color(0xffffffff)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Koleksi Terbaru untuk Gaya Lo',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Temukan celana dan pakaian terbaik untuk mengekspresikan gaya autentikmu. Kualitas terbaik, desain orisinal, dan potongan yang nyaman untuk keseharianmu',
                  ),
                  SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SecOnBoarding(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MainColor.primaryColor,
                      fixedSize: Size(0, 48),
                    ),
                    child: Text('Lihat Semua Koleksi'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
