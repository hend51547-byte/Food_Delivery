import 'package:flutter/material.dart';
import 'package:food_delivery/widgets/recent_SearchScreen_tile.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  final List<RecentSearchItem> _recentItems = [
    const RecentSearchItem(
      title: 'BBQ Chicken Burger',
      subtitle: 'KFC',
      imagePath: 'assets/Rectangle.png',
      logoPath: 'assets/kfc_logo.png',
      isRestaurant: false,
    ),
    const RecentSearchItem(
      title: 'KFC',
      subtitle: '10565 Bramlea Road, Brampton, ON',
      imagePath: 'assets/kfc_logo.png',
      isRestaurant: true,
    ),
    const RecentSearchItem(
      title: "McDonald's",
      subtitle: '18915 Queens Road, Brampton, ON',
      imagePath: 'assets/M_logo2.png',
      isRestaurant: true,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = _recentItems.where((item) {
      final q = _query.trim().toLowerCase();
      if (q.isEmpty) return true;
      return item.title.toLowerCase().contains(q) ||
          item.subtitle.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xffF6F7F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () => Navigator.pop(context),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.arrow_back, size: 20, color: Color(0xff2D3139)),
                    SizedBox(width: 8),
                    Text(
                      'Back',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff2D3139),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Search',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff2D3139),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xffFCE9EE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.tune, size: 18, color: Color(0xffE66A8C)),
                        SizedBox(width: 6),
                        Text(
                          'Filter',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Color(0xffE66A8C),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xffEAEEF2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xff4BB4E6),
                      size: 26,
                    ),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: const Icon(
                              Icons.close,
                              color: Color(0xff9EA5B1),
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                    hintText: 'Search Food, Restaurants etc.',
                    hintStyle: const TextStyle(
                      color: Color(0xff9EA5B1),
                      fontSize: 15,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Recently Searched',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff2D3139),
                    ),
                  ),
                  InkWell(
                    onTap: () => setState(() => _recentItems.clear()),
                    child: const Text(
                      'CLEAR ALL',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xffE66A8C),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              if (visibleItems.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Center(
                    child: Text(
                      'No recent searches',
                      style: TextStyle(fontSize: 15, color: Color(0xff8C939E)),
                    ),
                  ),
                )
              else
                Column(
                  children: List.generate(visibleItems.length, (index) {
                    return Column(
                      children: [
                        RecentSearchTile(item: visibleItems[index]),
                        if (index < visibleItems.length - 1)
                          const Divider(height: 26, color: Color(0xffE5E7EB)),
                      ],
                    );
                  }),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
