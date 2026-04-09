import 'package:flutter/material.dart';
import 'package:oura/core/constants/app_color_constants.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Image.asset(
              'assets/images/logo.png',
              width: 120,
              height: 120,
            ),

            // const Text(
            //   'Oura',
            //   style: TextStyle(
            //     fontSize: 48,
            //     fontWeight: FontWeight.bold,
            //     color: AppColorConstants.orange,
            //   ),
            // ),
            const SizedBox(height: 24),
            const CircularProgressIndicator(color: AppColorConstants.orange),
          ],
        ),
      ),
    );
  }
}
