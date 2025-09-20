import 'package:flutter/material.dart';

import 'custom_widgets/audio_page.dart';

class SavePage extends StatelessWidget {
  const SavePage({super.key});

  static const _primaryColor = Color(0xFFC13B20);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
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
            'Save',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(50.0),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: TabBar(
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                labelColor: _primaryColor,
                unselectedLabelColor: Colors.white,
                tabs: const [
                  Tab(text: 'Audios'),
                  Tab(text: 'Quotes'),
                  Tab(text: 'Wallpapers'),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            ListView.builder(
              itemCount: 2,
              itemBuilder: (context, index) {
                final imagePath = index == 0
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
            const Center(child: Text('Quotes Tab', style: TextStyle(color: Colors.white))),
            const Center(child: Text('Wallpapers Tab', style: TextStyle(color: Colors.white))),
          ],
        ),
      ),
    );
  }
}