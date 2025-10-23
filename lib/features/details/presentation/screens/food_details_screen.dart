import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scode_test_app/commons/widgets/k_text.dart';
import 'package:scode_test_app/core/constants/app_assets_constants.dart';
import 'package:scode_test_app/core/constants/app_color_constants.dart';
import 'package:scode_test_app/core/utils/food_items.dart';
import 'package:scode_test_app/features/search/presentation/widgets/popular_recipes_food_card.dart';

class FoodDetailsScreen extends StatefulWidget {
  const FoodDetailsScreen({super.key});

  @override
  State<FoodDetailsScreen> createState() => _FoodDetailsScreenState();
}

class _FoodDetailsScreenState extends State<FoodDetailsScreen> {
  // Categories
  final List<String> categories = ["Breakfast", "Lunch", "Snacks", "Dinner"];

  // Track the selected chip
  String? selectedCategory = "Breakfast";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorConstants.secondaryColor,
      body: CustomScrollView(
        slivers: [
          // Image Header with buttons
          SliverAppBar(
            expandedHeight: MediaQuery.of(context).size.height * 0.35,
            pinned: false,
            backgroundColor: Colors.transparent,
            leading: Padding(
              padding: const EdgeInsets.only(left: 20, top: 10),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: AppColorConstants.secondaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.clear, color: AppColorConstants.titleColor),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 20, top: 10),
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: AppColorConstants.secondaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.favorite_border,
                    color: AppColorConstants.titleColor,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl:
                    "https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=781",
                fit: BoxFit.cover,
                placeholder: (context, url) => Image.asset(
                  AppAssetsConstants.imgPlaceHolder,
                  fit: BoxFit.cover,
                ),
                errorWidget: (context, url, error) => const Center(
                  child: Icon(Icons.error, color: Colors.redAccent, size: 40),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                color: AppColorConstants.secondaryColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Handle bar
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      height: 5,
                      width: 62,
                      margin: const EdgeInsets.only(top: 12, bottom: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColorConstants.foodCardIconColor.withOpacity(
                          0.2,
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title and Time
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Food Name
                            Expanded(
                              child: KText(
                                text: "Healthy Taco Salad",
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColorConstants.titleColor,
                                textAlign: TextAlign.start,
                              ),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.timer_outlined,
                                  color: AppColorConstants.primaryColor,
                                ),
                                const SizedBox(width: 6),
                                KText(
                                  text: "15 Mins",
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColorConstants.primaryColor,
                                  textAlign: TextAlign.start,
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // Description
                        Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore",
                          style: GoogleFonts.montserrat(
                            fontSize: 12,
                            color: AppColorConstants.foodCardIconColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Nutrition Info
                        Column(
                          spacing: 20,
                          children: [
                            Row(
                              spacing: 40,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                _buildNutritionInfo(
                                  icon: Icons.local_fire_department,
                                  value: "150 Kcal",
                                ),
                                _buildNutritionInfo(
                                  icon: Icons.fitness_center,
                                  value: "27g proteins",
                                ),
                              ],
                            ),

                            Row(
                              spacing: 40,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                _buildNutritionInfo(
                                  icon: Icons.water_drop,
                                  value: "120 Kcal",
                                ),
                                _buildNutritionInfo(
                                  icon: Icons.grain,
                                  value: "91g fats",
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColorConstants.primaryColor,
                            minimumSize: const Size(double.maxFinite, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            // Your onTap action
                          },
                          child: Text(
                            "Add To Cart",
                            style: GoogleFonts.montserrat(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColorConstants.secondaryColor,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Food Name
                            Expanded(
                              child: KText(
                                text: "Related Recipes",
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColorConstants.titleColor,
                                textAlign: TextAlign.start,
                              ),
                            ),

                            //
                            KText(
                              text: "See All",
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColorConstants.primaryColor,
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        SizedBox(
                          height: 150,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final foodItems = foodCardModelList[index];

                              return PopularRecipesFoodCard(
                                foodImageUrl: foodItems.foodImage,
                                foodName: foodItems.foodName,
                              );
                            },
                            separatorBuilder: (context, index) {
                              return const SizedBox(width: 20);
                            },
                            itemCount: foodCardModelList.length,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionInfo({required IconData icon, required String value}) {
    return Row(
      spacing: 10,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColorConstants.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColorConstants.primaryColor, size: 24),
        ),
        Text(
          value,
          style: GoogleFonts.montserrat(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColorConstants.titleColor,
          ),
        ),
      ],
    );
  }
}
