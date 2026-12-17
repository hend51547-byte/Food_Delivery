import 'package:flutter/material.dart';
import 'package:food_delivery/home_screen.dart';

class AllCategoriesScreen extends StatefulWidget {
  const AllCategoriesScreen({super.key});

  @override
  State<AllCategoriesScreen> createState() => _AllCategoriesScreenState();
}

class _AllCategoriesScreenState extends State<AllCategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<_CategoryModel> _allCategories = const [
    _CategoryModel(
      title: 'Burgers',
      imagePath: 'assets/Burgers.png',
    ),
    _CategoryModel(
      title: 'Grocery',
      imagePath: 'assets/Grocery.png',
    ),
    _CategoryModel(
      title: 'Salads',
      imagePath: 'assets/Salads.png',
    ),
    _CategoryModel(
      title: 'Sweets',
      imagePath: 'assets/Sweets.png',
    ),
    _CategoryModel(
      title: 'Utensils',
      imagePath: 'assets/Utensils.png',
      badgeText: 'NEW',
      badgeColor: Color(0xFFE5A46B),
    ),
    _CategoryModel(
      title: 'Indian',
      imagePath: 'assets/Indian.png',
    ),
    _CategoryModel(
      title: 'Pizza',
      imagePath: 'assets/Pizza.png',
    ),
    _CategoryModel(
      title: 'Chicken',
      imagePath: 'assets/Chicken.png',
    ),
    _CategoryModel(
      title: 'Diet',
      imagePath: 'assets/Diet.png',
      badgeText: 'FAVS',
      badgeColor: Color(0xFF4BA3E3),
    ),
    _CategoryModel(
      title: 'Chinese',
      imagePath: 'assets/Chinese.png',
      badgeText: 'NEW',
      badgeColor: Color(0xFFE5A46B),
    ),
    _CategoryModel(
      title: 'Burritos',
      imagePath: 'assets/Burritos.png',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredCategories = _allCategories.where((category) {
      return category.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              GestureDetector(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                    (route) => false,
                  );
                },
                behavior: HitTestBehavior.opaque,
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: Color(0xFF2D3139),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Back',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2D3139),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              const Text(
                'All Categories',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF2D3139),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 18),

              Container(
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAEEF2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFF53B1D6),
                      size: 28,
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close, color: Color(0xFF9EA5B1)),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                    hintText: 'Search by Category',
                    hintStyle: const TextStyle(
                      color: Color(0xFF9EA5B1),
                      fontSize: 16,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 26),

              if (filteredCategories.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: Center(
                    child: Text(
                      'No categories found',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF8C939E),
                      ),
                    ),
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredCategories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 18,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (context, index) {
                    return _buildCategoryCircle(filteredCategories[index]);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCircle(_CategoryModel category) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Selected: ${category.title}'),
            duration: const Duration(milliseconds: 800),
          ),
        );
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFF3EBF0),
              shape: BoxShape.circle,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Image.asset(
                  category.imagePath,
                  width: 44,
                  height: 44,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 6),
                Text(
                  category.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D3139),
                  ),
                ),
              ],
            ),
          ),
          if (category.badgeText != null)
            Positioned(
              top: 2,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: category.badgeColor ?? const Color(0xFFE5A46B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  category.badgeText!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryModel {
  final String title;
  final String imagePath;
  final String? badgeText;
  final Color? badgeColor;

  const _CategoryModel({
    required this.title,
    required this.imagePath,
    this.badgeText,
    this.badgeColor,
  });
}