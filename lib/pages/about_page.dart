import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Me'),
        backgroundColor: Colors.purple[300],
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Personal Journal App\n\n'
            'Dibuat oleh: Suci Oktavia\n'
            'NIM: STI202303683\n'
            'Mata Kuliah: Mobile Programming (UTS)\n\n'
            'Aplikasi ini digunakan untuk mencatat kegiatan pribadi harian.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
