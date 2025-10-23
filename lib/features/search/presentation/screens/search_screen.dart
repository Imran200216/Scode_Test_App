import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scode_test_app/commons/widgets/k_text.dart';
import 'package:scode_test_app/core/constants/app_color_constants.dart';
import 'package:scode_test_app/core/utils/food_items.dart';
import 'package:scode_test_app/features/search/presentation/widgets/editor_choice_food_card.dart';
import 'package:scode_test_app/features/search/presentation/widgets/popular_recipes_food_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // Categories
  final List<String> categories = ["Breakfast", "Lunch", "Snacks", "Dinner"];

  // Track the selected chip
  String? selectedCategory = "Breakfast";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorConstants.secondaryColor,
      appBar: AppBar(
        backgroundColor: AppColorConstants.secondaryColor,
        title: Text("Search"),

        titleTextStyle: GoogleFonts.montserrat(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),

      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        physics: const BouncingScrollPhysics(),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Search Text Form Field
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Search...",
                  hintStyle: GoogleFonts.montserrat(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColorConstants.foodCardIconColor,
                  ),
                  prefixIcon: const Icon(Icons.search_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColorConstants.primaryColor.withOpacity(0.7),
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColorConstants.primaryColor,
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColorConstants.primaryColor,
                      width: 1.5,
                    ),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                style: GoogleFonts.montserrat(fontSize: 16),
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
                          "View All",
                          style: GoogleFonts.montserrat(
                            color: AppColorConstants.primaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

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

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  KText(
                    text: "Editor's Choice",
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColorConstants.titleColor,
                    textAlign: TextAlign.start,
                  ),

                  // View All Btn
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "View All",
                      style: GoogleFonts.montserrat(
                        color: AppColorConstants.primaryColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              // Editor Choice Cards
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: editorChoiceList.length,
                separatorBuilder: (context, index) {
                  return SizedBox(height: 20);
                },
                itemBuilder: (context, index) {
                  final item = editorChoiceList[index];
                  return EditorChoiceFoodCard(
                    foodName: item.foodName,
                    foodImage: item.foodImage,
                    personName: item.personName,
                    personImageUrl: item.personImageUrl,
                    onTap: () {},
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
