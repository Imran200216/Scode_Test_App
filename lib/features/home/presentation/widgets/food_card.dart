import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:scode_test_app/commons/widgets/k_text.dart';
import 'package:scode_test_app/core/constants/app_assets_constants.dart';
import 'package:scode_test_app/core/constants/app_color_constants.dart';

class FoodCard extends StatelessWidget {
  final String foodName;
  final String calories;
  final String time;
  final String imageUrl;
  final VoidCallback onTap;

  const FoodCard({
    super.key,
    required this.foodName,
    required this.calories,
    required this.time,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Haptics
        HapticFeedback.heavyImpact();

        // OnTap
        onTap();
      },
      child: Container(
        height: 280,
        width: 260,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: AppColorConstants.secondaryColor,
          border: Border.all(color: AppColorConstants.foodCardBorderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                children: [
                  // Food Image
                  Container(
                    width: double.maxFinite,
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Image.asset(
                        AppAssetsConstants.imgPlaceHolder,
                        fit: BoxFit.cover,
                      ),
                      errorWidget: (context, url, error) => const Center(
                        child: Icon(
                          Icons.error,
                          color: Colors.redAccent,
                          size: 40,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      height: 34,
                      width: 34,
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
              ),

              const SizedBox(height: 10),

              // Food Name
              KText(
                text: foodName,
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: AppColorConstants.titleColor,
                textAlign: TextAlign.start,
              ),

              const SizedBox(height: 8),

              Row(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    spacing: 6,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Icon
                      SvgPicture.asset(
                        AppAssetsConstants.calories,
                        height: 20,
                        fit: BoxFit.cover,
                        color: AppColorConstants.foodCardIconColor,
                      ),

                      // Calories
                      KText(
                        text: calories,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColorConstants.foodCardIconColor,
                        textAlign: TextAlign.start,
                      ),
                    ],
                  ),

                  CircleAvatar(
                    backgroundColor: AppColorConstants.primaryColor,
                    radius: 2.8,
                  ),

                  Row(
                    spacing: 6,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Icon
                      SvgPicture.asset(
                        AppAssetsConstants.time,
                        height: 20,
                        fit: BoxFit.cover,
                        color: AppColorConstants.foodCardIconColor,
                      ),

                      // Calories
                      KText(
                        text: time,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColorConstants.foodCardIconColor,
                        textAlign: TextAlign.start,
                      ),
                    ],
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
