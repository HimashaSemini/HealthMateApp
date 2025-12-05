import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App logo
            Image.asset(
              'assets/images/logo.png', 
              width: 250,
              height: 250,
            ),
            const SizedBox(height: 20),
            const Text(
              'Welcome to HealthMate',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // Navigate to Dashboard
                Navigator.pushReplacementNamed(context, '/dashboard');
              },
              child: const Text('Get Started'),
            ),
          ],
        ),
      ),
    );
  }
}

