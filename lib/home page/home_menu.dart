import 'package:flutter/material.dart';

import 'login_page.dart';
import 'sign_up_page.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  final List<Map<String, dynamic>> menuItems = const [
    {'title': 'login', 'icon': Icons.login},
    {'title': 'Explore', 'icon': Icons.explore},
    {'title': 'Popular', 'icon': Icons.local_fire_department},
    {'title': 'Latest', 'icon': Icons.new_releases},
    {'title': 'Cardinal Sound', 'icon': Icons.volume_up},
    {'title': 'Wallpaper', 'icon': Icons.wallpaper},
    {'title': 'Natural Sound', 'icon': Icons.forest},
    {'title': 'Sleeping', 'icon': Icons.nightlight_round},
    {'title': 'Meditation', 'icon': Icons.self_improvement},
    {'title': 'Breathing Exercise', 'icon': Icons.air},
    {'title': 'Meditational Audios', 'icon': Icons.headphones},
    {'title': 'Short Meditation', 'icon': Icons.access_time},
    {'title': 'Top Quotes', 'icon': Icons.format_quote},
    {'title': 'Soul Check-In', 'icon': Icons.favorite_border},
    {'title': 'Sacred Journals', 'icon': Icons.menu_book},
    {'title': 'Medicine Note', 'icon': Icons.medical_services},
    {'title': 'Memorial Card', 'icon': Icons.card_giftcard},
    {'title': 'Save', 'icon': Icons.download},
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFFFEF0D6),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        '"Peace comes from within.\nDo not seek it without."',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Buddha',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: menuItems.length,
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  return ListTile(
                    leading: Icon(item['icon'], color: Colors.black87),
                    title: Text(
                      item['title'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    onTap: () {
                      if (item['title'] == 'login') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const SignUpPage()),
                        );
                      }
                    },
                  );
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.black87),
              title: const Text(
                'Log Out',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}