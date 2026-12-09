import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About TastyTrail')),
      body: Center(child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(24),
        children: const [
          CircleAvatar(radius: 58, backgroundImage: AssetImage('assets/profile.png')),
          SizedBox(height: 20),
          Text('TastyTrail', textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          // Replace both placeholders and assets/profile.png before submission.
          Text('Student Name: YOUR NAME', textAlign: TextAlign.center),
          Text('Student ID: YOUR ID', textAlign: TextAlign.center),
          SizedBox(height: 20),
          Text('Mobile App Design • Flutter', textAlign: TextAlign.center),
          SizedBox(height: 12),
          Text('Explore recipes, search meals and save your favorites. Recipe data provided by TheMealDB.', textAlign: TextAlign.center),
        ],
      )),
    );
  }
}
