import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scode_test_app/commons/widgets/k_text.dart';
import 'package:scode_test_app/core/constants/app_assets_constants.dart';
import 'package:scode_test_app/core/constants/app_color_constants.dart';
import 'package:scode_test_app/core/utils/food_items.dart';
import 'package:scode_test_app/features/details/presentation/screens/food_details_screen.dart';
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

              // Featured Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 12,
                children: [
                  // Featured
                  KText(
                    text: "Featured",
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColorConstants.titleColor,
                    textAlign: TextAlign.start,
                  ),

                  SizedBox(
                    height: 160,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Container(
                          height: 180,
                          width: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: AppColorConstants.primaryColor,
                          ),
                          child: Stack(
                            children: [
                              // Image
                              Positioned(
                                top: -4,
                                right: -10,
                                child: SvgPicture.asset(
                                  AppAssetsConstants.noodles,
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              Positioned(
                                bottom: 10,
                                left: 10,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    KText(
                                      text: "Asian White Noodles",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColorConstants.titleColor,
                                      maxLines: 2,
                                      textOverflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.start,
                                    ),
                                    const SizedBox(height: 8),

                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 12,
                                          backgroundImage: NetworkImage(
                                            "https://plus.unsplash.com/premium_photo-1678197937465-bdbc4ed95815?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=687",
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        KText(
                                          text: "Imran B",
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColorConstants
                                              .secondaryColor
                                              .withOpacity(0.8),
                                          maxLines: 1,
                                          textOverflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.start,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              Positioned(
                                bottom: 10,
                                right: 10,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.timer_outlined,
                                      color: AppColorConstants.secondaryColor,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 6),
                                    KText(
                                      text: "15 Mins",
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: AppColorConstants.secondaryColor,
                                      textAlign: TextAlign.start,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(width: 20);
                      },
                      itemCount: 11,
                    ),
                  ),
                ],
              ),

              Column(
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Category Label
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      KText(
                        text: "Category",
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColorConstants.titleColor,
                        textAlign: TextAlign.start,
                      ),

                      // View All Btn
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "See All",
                          style: GoogleFonts.montserrat(
                            color: AppColorConstants.primaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      KText(
                        text: "Popular Recipes",
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColorConstants.titleColor,
                        textAlign: TextAlign.start,
                      ),

                      // View All Btn
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "See All",
                          style: GoogleFonts.montserrat(
                            color: AppColorConstants.primaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) {
                                  return FoodDetailsScreen();
                                },
                              ),
                            );
                          },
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
