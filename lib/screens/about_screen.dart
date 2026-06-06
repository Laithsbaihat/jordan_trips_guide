import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const studentName = 'Laith Alsbaihat';

    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(80),
              child: Image.asset(
                'assets/images/logo.png',
                height: 130,
                width: 130,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Jordan Trips Guide',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Flutter Final Project',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Student: $studentName\n\n'
                'This project was customized for my Flutter final assignment.'
                'This application helps users explore tourism places in Jordan. '
                'It includes a home screen, places list, details screen, saved places, '
                'and about screen.',
                style: const TextStyle(height: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Features:\n'
                '• Bottom Navigation Bar\n'
                '• ListView.builder\n'
                '• Models and Controller\n'
                '• Search and Filter\n'
                '• Asset and Network Images\n'
                '• Google Fonts and URL Launcher packages\n'
                '• Saved Places unique feature',
                style: TextStyle(height: 1.6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
