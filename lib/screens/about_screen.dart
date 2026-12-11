import 'package:flutter/material.dart';

// Shows who made the app.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Round profile photo from the assets folder.
            const CircleAvatar(
              radius: 60.0,
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
            const SizedBox(height: 16.0),
            Text('CHAPAGAIN SHANKAR', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8.0),
            const Text('Student ID: 2024591075'),
            const SizedBox(height: 8.0),
            const Text('Recipe Explorer'),
          ],
        ),
      ),
    );
  }
}
