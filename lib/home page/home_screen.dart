import 'package:cardinal_app/home%20page/save_page.dart';
import 'package:cardinal_app/home%20page/sleeping_sound.dart';
import 'package:cardinal_app/home%20page/top_quotes_page.dart';
import 'package:flutter/material.dart';
import 'Journals_page.dart';
import 'meditation_page.dart';
import 'memorial_page.dart';
import 'wallpaper_page.dart';
import 'home_menu.dart';
import 'cardinal_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _primaryColor = Color(0xFFC13B20);
  static const _lightColor = Color(0xFFF5E6D3);

  static const _appBarCategories = [
    'Popular',
    'Latest',
    'Grief & Loss',
    'Poems & Poetry',
    'Remembering',
    'Heavenly',
    'Memories',
    'Faith & Hope',
    'Letters to Heaven',
    'People',
    'Positive Thinking',
    'Life',
    'Attitude',
    'Confidence',
    'Ambition',
    'Happy',
    'Wisdom',
    'Overthinking',
    'Love',
    'Encouraging',
    'Self Love',
    'Gratitude',
    'Hustling',
    'Stress',
    'Determination',
    'Depression',
    'Women',
    'Compassion',
    'Ability',
    'Worry',
    'Productivity',
    'Truth',
    'Healing',
    'Focus',
    'Fitness',
    'Growth',
    'Money',
    'Kindness',
    'Law of Attraction',
    'Stoicism',
    'Regret',
    'Sadness',
    'Self Development',
    'Leadership',
    'Opportunity',
    'Parents',
    'Accomplishment',
    'Friends',
  ];

  static const _categories = [
    {'text': 'Cardinal\nSounds', 'image': 'assets/icons/cardinal.png'},
    {'text': 'Wallpaper', 'image': 'assets/icons/wallpaper.png'},
    {'text': 'Meditation', 'image': 'assets/icons/meditation.png'},
    {'text': 'Memorial\nCards', 'image': 'assets/icons/card.png'},
    {'text': 'Sleeping\nSounds', 'image': 'assets/icons/sleeping.png'},
    {'text': 'Top\nQuotes', 'image': 'assets/icons/top.png'},
    {'text': 'Soul\nCheck-In', 'image': 'assets/icons/soul.png'},
    {'text': 'Sacred\nJournals', 'image': 'assets/icons/sacred.png'},
    {'text': 'Save', 'image': 'assets/icons/save.png'},
    {'text': 'Cardinal\nQuotes', 'image': 'assets/icons/quotes.png'},
    {'text': 'Medicine\nNotes', 'image': 'assets/icons/note.png'},
    {'text': 'Nature\nSounds', 'image': 'assets/icons/nature.png'},
    {'text': 'Breathing\nExercises', 'image': 'assets/icons/breathing.png'},
    {'text': 'Short\nMeditations', 'image': 'assets/icons/short.png'},
    {'text': 'Meditational\nAudios', 'image': 'assets/icons/audios.png'},





  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _primaryColor,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            _buildCategoryGrid(context),
            const SizedBox(height: 20),
            _buildSection('Featured Wallpaper', [
              'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=300&h=200&fit=crop',
              'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=300&h=200&fit=crop',
              'https://images.unsplash.com/photo-1426604966848-d7adac402bff?w=300&h=200&fit=crop',
            ]),
            const SizedBox(height: 20),
            _buildSection('Featured Quotes', [
              'https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=300&h=200&fit=crop',
              'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=300&h=200&fit=crop',
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&h=200&fit=crop',
            ]),
            const SizedBox(height: 20),
            _buildSection('Featured Memorial Cards', [
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=300&h=200&fit=crop',
              'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=300&h=200&fit=crop',
              'https://images.unsplash.com/photo-1483236408885-d3d97b4f6f98?w=300&h=200&fit=crop',
            ]),
            const SizedBox(height: 20),
            _buildSectionHeader('Announcement'),
            const SizedBox(height: 10),
            _buildNetworkImage(
              'https://images.unsplash.com/photo-1586281380349-632531db7ed4?w=400&h=200&fit=crop',
              width: double.infinity,
              height: 150,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  AppBar _buildAppBar(BuildContext context) => AppBar(
    backgroundColor: _primaryColor,
    elevation: 0,
    leading: IconButton(
      icon: const Icon(Icons.menu, color: Colors.white, size: 20),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const MenuScreen()),
        );
      },
    ),
    title: SizedBox(
      height: 35,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _appBarCategories.length,
        itemBuilder: (context, index) =>
            Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: _buildAppBarButton(_appBarCategories[index])),
      ),
    ),
    actions: [
      IconButton(
        icon: const Icon(Icons.search, color: Colors.white, size: 20),
        onPressed: () {},
      ),
    ],
  );

  Widget _buildAppBarButton(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: _lightColor,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: _primaryColor.withOpacity(0.3)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          text == 'Popular'
              ? Icons.local_fire_department
              : text == 'Latest'
              ? Icons.access_time
              : Icons.favorite,
          color: _primaryColor,
          size: 16,
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            color: _primaryColor,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ],
    ),
  );

  Widget _buildCategoryGrid(BuildContext context) => GridView.builder(
    physics: const NeverScrollableScrollPhysics(),
    shrinkWrap: true,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.1,
    ),
    itemCount: _categories.length,
    itemBuilder: (context, index) {
      final category = _categories[index];
      return InkWell(
        onTap: () {
          switch (index) {
            case 0:
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => const CardinalPage()));
              break;
            case 1:
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => const WallpaperPage()));
              break;
            case 2:

              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => const MeditationPage())
              );
              break;
            case 3:

              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => const MemorialFormPage())
              );
              break;
            case 4:
              Navigator.push(
                context,MaterialPageRoute(builder: (context)=> SleepingPage())
              );
              break;
            case 5:
              Navigator.push(
                  context,MaterialPageRoute(builder: (context)=> TopQuotesPage())
              );
              break;
            case 7:
              Navigator.push(
                  context,MaterialPageRoute(builder: (context)=> JournalsPage())
              );
              break;
            case 8:
              Navigator.push(
                  context,MaterialPageRoute(builder: (context)=> SavePage ())
              );
              break;
            default:
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${category['text']} clicked')),
              );
          }
        },
        child: Container(
          decoration: BoxDecoration(
            color: _lightColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 36,
                height: 36,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset(
                  category['image'] as String,
                  color: _primaryColor,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.category, color: _primaryColor, size: 20),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                category['text'] as String,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _primaryColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );

  Widget _buildSection(String title, List<String> imageUrls) => Column(
    children: [
      _buildSectionHeader(title),
      const SizedBox(height: 12),
      _buildImageRow(imageUrls),
    ],
  );

  Widget _buildSectionHeader(String title) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      Row(
        children: const [
          Text(
            'See All',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 4),
          Icon(Icons.arrow_forward_ios, color: Colors.white, size: 12),
        ],
      ),
    ],
  );

  Widget _buildImageRow(List<String> imageUrls) => SizedBox(
    height: 120,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: imageUrls.length,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(right: index == imageUrls.length - 1 ? 0 : 12),
        child: _buildNetworkImage(imageUrls[index], width: 100, height: 120),
      ),
    ),
  );

  Widget _buildNetworkImage(String url, {double width = 100, double height = 120}) =>
      Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                Container(
                  color: _lightColor,
                  child: Icon(Icons.image, color: _primaryColor, size: 30),
                ),
          ),
        ),
      );

  BottomNavigationBar _buildBottomNavBar() => BottomNavigationBar(
    backgroundColor: _lightColor,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: _primaryColor,
    unselectedItemColor: _primaryColor.withOpacity(0.6),
    elevation: 8,
    selectedFontSize: 11,
    unselectedFontSize: 11,
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home, size: 22), label: 'Home'),
      BottomNavigationBarItem(icon: Icon(Icons.music_note, size: 22), label: 'Sounds'),
      BottomNavigationBarItem(icon: Icon(Icons.favorite, size: 22), label: 'Soul'),
      BottomNavigationBarItem(icon: Icon(Icons.format_quote, size: 22), label: 'Top'),
      BottomNavigationBarItem(icon: Icon(Icons.more_horiz, size: 22), label: 'More'),
    ],
  );
}