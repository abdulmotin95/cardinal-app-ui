import 'package:flutter/material.dart';

import 'custom_widgets/audio_page.dart';

class CardinalPage extends StatelessWidget {
  const CardinalPage({super.key});

  static const _primaryColor = Color(0xFFC13B20);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _primaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Sleep Sounds',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          final imagePath = index == 0
              ? 'assets/images/one.png'
              : index == 1
              ? 'assets/images/one.png'
              : 'assets/images/one.png';
          return AudioCard(
            imagePath: imagePath,
            musicTitle: 'Music: Wiper',
            views: '567.57k',
            tags: '#Ambition #Inspiration #Motivitioanal',
          );
        },
      ),
    );
  }
}

