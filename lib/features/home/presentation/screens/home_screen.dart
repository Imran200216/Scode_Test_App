import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scode_test_app/commons/widgets/k_text.dart';
import 'package:scode_test_app/core/constants/app_color_constants.dart';
import 'package:scode_test_app/core/utils/food_items.dart';
import 'package:scode_test_app/features/home/presentation/widgets/food_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Categories
  final List<String> categories = ["Breakfast", "Lunch", "Snacks", "Dinner"];

  // Track the selected chip
  String? selectedCategory = "Breakfast";

  @override
  Widget build(BuildContext context) {
    // Get top safe area padding dynamically
    final double topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: AppColorConstants.secondaryColor,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: topPadding + 20,
            bottom: 30,
          ),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    spacing: 4,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        spacing: 6,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // Good Morning Icon
                          Icon(
                            Icons.light_mode_outlined,
                            color: AppColorConstants.titleColor,
                          ),

                          // Good Morning Text
                          KText(
                            text: "Good Morning",
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColorConstants.titleColor,
                            textAlign: TextAlign.start,
                          ),
                        ],
                      ),

                      KText(
                        text: "Alena Sabyan",
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColorConstants.titleColor,
                        textAlign: TextAlign.start,
                      ),
                    ],
                  ),

                  // Good Morning Icon
                  Icon(
                    Icons.shopping_bag_outlined,
                    color: AppColorConstants.titleColor,
                    size: 30,
                  ),
                ],
              ),

              Column(
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Category Label
                  KText(
                    text: "Category",
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColorConstants.titleColor,
                    textAlign: TextAlign.start,
                  ),

                  // Category Chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: categories.map((category) {
                      final bool isSelected = selectedCategory == category;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategory = isSelected ? null : category;
                          });
                        },
                        child: Chip(
                          label: Text(
                            category,
                            style: GoogleFonts.montserrat(
                              color: isSelected
                                  ? AppColorConstants.secondaryColor
                                  : AppColorConstants.blackColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          backgroundColor: isSelected
                              ? AppColorConstants.primaryColor
                              : AppColorConstants.chipNotSelectedBgColor,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),

              Column(
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Popular Recipes
                  KText(
                    text: "Popular Recipes",
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColorConstants.titleColor,
                    textAlign: TextAlign.start,
                  ),

                  // Food Card
                  SizedBox(
                    height: 260,
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return const SizedBox(width: 20);
                      },
                      scrollDirection: Axis.horizontal,
                      itemCount: foodCardModelList.length,
                      itemBuilder: (context, index) {
                        final foodItems = foodCardModelList[index];

                        return FoodCard(
                          onTap: () {},
                          foodName: foodItems.foodName,
                          calories: foodItems.kcalAmount,
                          time: foodItems.time,
                          imageUrl: foodItems.foodImage,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
