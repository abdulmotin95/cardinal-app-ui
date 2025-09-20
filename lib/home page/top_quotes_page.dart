import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'custom_widgets/quote_card_page.dart';

class TopQuotesPage extends StatelessWidget {
  const TopQuotesPage({super.key});

  static const _backgroundColor = Color(0xFFC13B20);

  final List<Map<String, String>> quoteItems = const [
    {
      'type': 'image',
      'quote': 'Just one small positive thought in the morning can change your whole day.',
      'author': 'Dalai Lama',
      'image': '',
      'views': '567.57k',
      'tags': '#Ambition #Inspiration #Motivitioanal',
    },
    {
      'type': 'text',
      'quote':
      'You cannot let a fear of failure or a fear of comparison or a fear of judgment stop you from doing the things that will make you great.',
      'image': 'assets/images/one.png',
      'views': '567.57k',
      'tags': '#Ambition #Inspiration #Motivitioanal',
    },
    {
      'type': 'text_large_icon',
      'quote':
      'either we heal as a team or we\'re gonna crumble nch by inch, play by play, till we\'re finished. We\'re in hell right now, gentlemen, believe me. And we',
      'image': 'assets/images/one.png',
      'views': '567.57k',
      'tags': '#Ambition #Inspiration #Motivitioanal',
    },
    {
      'type': 'text_large_icon',
      'quote':
      'Success is not final, failure is not fatal: it is the courage to continue that counts.',
      'image': 'assets/images/two.png',
      'views': '342.12k',
      'tags': '#Success #Courage #Motivational',
    },
    {
      'type': 'text_large_icon',
      'quote':
      'Believe in yourself and all that you are. Know that there is something inside you that is greater than any obstacle.',
      'image': 'assets/images/three.png',
      'views': '459.88k',
      'tags': '#Believe #Inspiration #Strength',
    },
    {
      'type': 'text_large_icon',
      'quote':
      'Do not wait for the perfect moment. Take the moment and make it perfect.',
      'image': 'assets/images/four.png',
      'views': '512.04k',
      'tags': '#Action #Focus #Life',
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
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
          'Top Quotes',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: quoteItems.length,
        itemBuilder: (context, index) {
          final item = quoteItems[index];
          if (item['type'] == 'image') {
            return QuoteCard(
              quote: item['quote']!,
              author: item['author']!,
              views: item['views']!,
              tags: item['tags']!,
            );
          } else if (item['type'] == 'text_large_icon') {
            return QuoteCard(
              quote: item['quote']!,
              views: item['views']!,
              tags: item['tags']!,
              isLargeIcon: true,
            );
          } else {
            return QuoteCard(
              quote: item['quote']!,
              views: item['views']!,
              tags: item['tags']!,
            );
          }
        },
      ),
    );
  }
}

