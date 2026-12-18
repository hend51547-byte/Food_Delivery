import 'package:flutter/material.dart';
import 'package:food_delivery/all_categories.dart';
import 'package:food_delivery/all_screens.dart/change_location.dart';
import 'package:food_delivery/category_page.dart';
import 'package:food_delivery/search_screen.dart';
import 'package:food_delivery/utensils_screen.dart';
import 'package:food_delivery/widgets/custom_bottom_nav_bar.dart';
import 'package:food_delivery/widgets/see_all_circle_HomeScreen.dart';
import 'package:food_delivery/widgets/trending_card_HomeScreen.dart';
import 'package:food_delivery/widgets/category_item_HomeScreen.dart';
import 'package:food_delivery/widgets/recent_SearchScreen_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedAddress = '32, Kingston Ln.';
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: InkWell(
                      onTap: () async {
                        final address = await showModalBottomSheet<String>(
                          context: context,
                          isScrollControlled: true,
                          builder: (context) =>
                              const ChangeLocation(asSheet: true),
                        );

                        if (address != null && mounted) {
                          setState(() {
                            selectedAddress = address;
                          });
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xffFFF1E8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.my_location,
                              size: 16,
                              color: Color(0xffE87A4D),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                selectedAddress,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xffE87A4D),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xffFFF1E8),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 16,
                          color: Color(0xffE87A4D),
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Order Now',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Color(0xffE87A4D),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              const Text(
                'Good Evening Luisa',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff181725),
                ),
              ),

              const SizedBox(height: 16),

              InkWell(
                child: TextField(
                  readOnly: true,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SearchScreen()),
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xffF5F6F7),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xff29B6F6),
                    ),
                    hintText: 'Search Food, Restaurants etc.',
                    hintStyle: const TextStyle(
                      color: Color(0xff9E9E9E),
                      fontSize: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Categories',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff181725),
                ),
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return CategoryPage();
                        },
                      ),
                    ),

                    child: CategoryItem(
                      title: 'Burgers',
                      image: 'assets/Burgers.png',
                      isNew: false,
                    ),
                  ),

                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return CategoryPage();
                        },
                      ),
                    ),

                    child: CategoryItem(
                      title: 'Grocery',
                      image: 'assets/Grocery.png',
                      isNew: false,
                    ),
                  ),
                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return CategoryPage();
                        },
                      ),
                    ),

                    child: CategoryItem(
                      title: 'Salads',
                      image: 'assets/Salads.png',
                      isNew: false,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CategoryPage()),
                    ),
                    child: CategoryItem(
                      title: 'Sweets',
                      image: 'assets/Sweets.png',
                      isNew: false,
                    ),
                  ),
                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const UtensilsScreen(),
                      ),
                    ),
                    child: CategoryItem(
                      title: 'Utensils',
                      image: 'assets/Utensils.png',
                      isNew: true,
                    ),
                  ),
                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AllCategoriesScreen(),
                      ),
                    ),
                    child: const SeeAllCircle(),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                'Offers Near you',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff181725),
                ),
              ),

              const SizedBox(height: 14),

              SizedBox(
                height: 195,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'assets/offer_burger_2.png',
                        width: 310,
                        height: 195,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'assets/offer_burger_2.png',
                        width: 310,
                        height: 195,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 26),

              // ظ‚ط³ظ… New & Trending
              const Text(
                'New & Trending',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff181725),
                ),
              ),

              const SizedBox(height: 14),

              SizedBox(
                height: 185,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    TrendingCard(
                      name: "Harvey's",
                      distance: '2.1 mi',
                      image: 'assets/harveys_banner.png',
                      logo: 'assets/harveys_logo.png',
                    ),
                    SizedBox(width: 14),
                    TrendingCard(
                      name: 'KFC',
                      distance: '1.3 mi',
                      image: 'assets/kfc_banner.png',
                      logo: 'assets/kfc_logo.png',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
