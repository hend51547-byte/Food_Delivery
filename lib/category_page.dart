import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  final String categoryName;

  const CategoryPage({
    super.key,
    this.categoryName = 'Burgers',
  });

  @override
  Widget build(BuildContext context) {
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
                    Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: Color(0xff2D3139),
                    ),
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

              Text(
                categoryName,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff2D3139),
                ),
              ),

              const SizedBox(height: 20),

              _buildFoodItem(
                title: '',
                subtitle: 'KFC',
                foodImage: 'assets/Rectangle.png',
                logoImage: 'assets/kfc_logo.png',
                isLogoCircle: false,
              ),
              const Divider(height: 24, color: Color(0xffE5E7EB)),
              _buildFoodItem(
                title: '',
                subtitle: 'KFC',
                foodImage: 'assets/Rectangle.png',
                logoImage: 'assets/kfc_logo.png',
                isLogoCircle: false,
              ),
              const Divider(height: 24, color: Color(0xffE5E7EB)),
              _buildRestaurantItem(
                name: "McDonald's",
                address: '18915 Queens Road, Brampton, ON',
                logoImage: 'assets/M_logo2.png',
              ),
              const Divider(height: 24, color: Color(0xffE5E7EB)),
              _buildRestaurantItem(
                name: "McDonald's",
                address: '18915 Queens Road, Brampton, ON',
                logoImage: 'assets/M_logo2.png',
              ),
              const Divider(height: 24, color: Color(0xffE5E7EB)),
              _buildRestaurantItem(
                name: "McDonald's",
                address: '18915 Queens Road, Brampton, ON',
                logoImage: 'assets/M_logo2.png',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFoodItem({
    required String title,
    required String subtitle,
    required String foodImage,
    required String logoImage,
    required bool isLogoCircle,
  }) {
    return Row(
      children: [
        Image.asset(
          foodImage,
          width: 95,
          height: 62,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff2D3139),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Image.asset(
                    logoImage,
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xff6B7280),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Icon(
          Icons.chevron_right,
          color: Color(0xff2D3139),
          size: 24,
        ),
      ],
    );
  }

  Widget _buildRestaurantItem({
    required String name,
    required String address,
    required String logoImage,
  }) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            color: Color(0xffE5483F),
            shape: BoxShape.circle,
          ),
          padding: const EdgeInsets.all(8),
          child: Image.asset(
            logoImage,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff2D3139),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                address,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xff7C828D),
                ),
              ),
            ],
          ),
        ),
        const Icon(
          Icons.chevron_right,
          color: Color(0xff2D3139),
          size: 24,
        ),
      ],
    );
  }
}