
import 'package:ecommerce_mobile/features/home/screen/main_screen/main_screen.dart';
import 'package:ecommerce_mobile/preferences/color.dart';
import 'package:flutter/material.dart';

class SecOnBoarding extends StatefulWidget {
  const SecOnBoarding({super.key});

  @override
  State<SecOnBoarding> createState() => _SecOnBoardingState();
}

final _nameController = TextEditingController();

class _SecOnBoardingState extends State<SecOnBoarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Flexible(
            flex: 60,
            child: Container(
              decoration: BoxDecoration(
                color: MainColor.primaryColor[600],
                image: DecorationImage(
                  image: AssetImage('assets/images/logo.png'),
                  alignment: Alignment(0, 0.6),
                  scale: 1.0,
                ),
              ),
            ),
          ),
          Flexible(
            flex: 40,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 50),
              decoration: BoxDecoration(color: const Color(0xFFFFFFFF)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'What is your name?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF27214D),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          hintText: 'Enter your name',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 42),
                  ElevatedButton(
                    onPressed: () {
                      
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => MainScreen()),
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MainColor.primaryColor,
                      fixedSize: Size(0, 48),
                    ),
                    child: Text('Start Ordering'),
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
