
import 'package:flutter/material.dart';

class QuoteCard extends StatelessWidget {
  final String quote;
  final String? author;
  final String? imagePath;
  final String views;
  final String tags;
  final bool isLargeIcon;

  const QuoteCard({
    super.key,
    required this.quote,
    this.author,
    this.imagePath,
    required this.views,
    required this.tags,
    this.isLargeIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (imagePath != null && imagePath!.isNotEmpty)
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                ),
                Container(
                  padding: const EdgeInsets.all(16.0),
                  margin:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        quote,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      if (author != null && author!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            author!,
                            style: TextStyle(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            )
          else
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF0D6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                children: [
                  if (isLargeIcon)
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Icon(
                        Icons.format_quote,
                        size: 60,
                        color: Color(0xFFC13B20),
                      ),
                    ),
                  Padding(
                    padding: EdgeInsets.only(left: isLargeIcon ? 60 : 0),
                    child: Text(
                      quote,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[800],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 10),
          Text(
            tags,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.visibility, color: Colors.white70, size: 20),
                  const SizedBox(width: 5),
                  Text(
                    views,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
              _buildActionButton(Icons.share, 'Share'),
              _buildActionButton(Icons.download, 'Download'),
              _buildActionButton(Icons.bookmark_border, 'Save'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(height: 5),
        Text(
          text,
          style: const TextStyle(color: Colors.white70),
        ),
      ],
    );
  }
}