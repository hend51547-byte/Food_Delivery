import 'package:flutter/material.dart';
import 'package:food_delivery/utensils_product.dart';
import 'package:food_delivery/model/product_card.dart';
import 'package:food_delivery/widgets/fields.dart';

class UtensilsScreen extends StatelessWidget {
  const UtensilsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 1100),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          InkWell(onTap: () => Navigator.pop(context), child: Icon(Icons.arrow_back)),
                          SizedBox(width: 8),
                          Text("Back", style: TextStyle(fontWeight: .w500)),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Text("Utensils", style: TextStyle(fontSize: 36)),
                          SizedBox(width: 3),
                          Text(
                            "New",
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xffF5814F),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Fields(
                        hinttext: "Search Utensils",
                        obscuretext: false,
                        prefixicon: Icons.search,
                        prefixiconcolor: Color(0xff45B8E9),
                      ),
                      SizedBox(height: 8),

                      Expanded(
                        child: GridView.builder(
                          itemCount: products.length,

                          gridDelegate:
                              SliverGridDelegateWithMaxCrossAxisExtent(
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                mainAxisExtent:
                                    260 +
                                    (MediaQuery.textScalerOf(
                                                  context,
                                                ).scale(17) -
                                                17)
                                            .clamp(0.0, 100.0) *
                                        5,
                                maxCrossAxisExtent: 200,
                              ),
                          itemBuilder: (context, index) => GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(

                                  builder: (context) => const  UtensilsProduct(),
                                ),
                              );
                            },
                            child: ProductCard(
                              image: products[index].image,
                              oldprice: products[index].oldprice,
                              text: products[index].text,
                              newprice: products[index].newprice,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
