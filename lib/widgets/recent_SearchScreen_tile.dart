import 'package:flutter/material.dart';

class RecentSearchItem {
  final String title;
  final String subtitle;
  final String imagePath;
  final String? logoPath;
  final bool isRestaurant;

  const RecentSearchItem({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    this.logoPath,
    required this.isRestaurant,
  });
}

class RecentSearchTile extends StatelessWidget {
  final RecentSearchItem item;
  final VoidCallback? onTap;

  const RecentSearchTile({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          if (item.isRestaurant)
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: item.title == 'KFC'
                    ? Colors.white
                    : const Color(0xffE5483F),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(6),
              child: Image.asset(item.imagePath, fit: BoxFit.contain),
            )
          else
            Image.asset(
              item.imagePath,
              width: 96,
              height: 62,
              fit: BoxFit.contain,
            ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff2D3139),
                  ),
                ),
                const SizedBox(height: 5),
                if (item.isRestaurant || item.logoPath == null)
                  Text(
                    item.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xff7C828D),
                    ),
                  )
                else
                  Row(
                    children: [
                      Image.asset(
                        item.logoPath!,
                        width: 20,
                        height: 20,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          item.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xff6B7280),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right, color: Color(0xff2D3139), size: 24),
        ],
      ),
    );
  }
}
