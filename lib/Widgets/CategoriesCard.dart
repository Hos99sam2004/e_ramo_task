import 'package:flutter/material.dart';

class CategoriesCard extends StatelessWidget {
  const CategoriesCard({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> categories = [
      {
        'name': 'Games',
        'icon': Icons.sports_esports,
        'color': Colors.orange[100],
      },
      {'name': 'Arts', 'icon': Icons.palette, 'color': Colors.blue[100]},
      {'name': 'Music', 'icon': Icons.music_note, 'color': Colors.pink[100]},
      {'name': 'Games', 'icon': Icons.sports_esports, 'color': Colors.orange},
      {'name': 'Arts', 'icon': Icons.palette, 'color': Colors.blue},
      {'name': 'Music', 'icon': Icons.music_note, 'color': Colors.pink},
    ];

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: categories[index]['color'],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  categories[index]['icon'],
                  size: 18,
                  color: Colors.black87,
                ),
                const SizedBox(width: 6),
                Text(
                  categories[index]['name'],
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
