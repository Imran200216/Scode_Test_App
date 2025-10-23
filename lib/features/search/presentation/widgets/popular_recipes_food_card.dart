import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:scode_test_app/commons/widgets/k_text.dart';
import 'package:scode_test_app/core/constants/app_assets_constants.dart';
import 'package:scode_test_app/core/constants/app_color_constants.dart';

class PopularRecipesFoodCard extends StatelessWidget {
  final String foodImageUrl;
  final String foodName;

  const PopularRecipesFoodCard({
    super.key,
    required this.foodImageUrl,
    required this.foodName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: 160,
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
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          spacing: 6,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Food Image
            Container(
              width: double.maxFinite,
              height: 90,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
              ),
              clipBehavior: Clip.hardEdge,
              child: CachedNetworkImage(
                imageUrl: foodImageUrl,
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

            // Food Name
            KText(
              text: foodName,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColorConstants.titleColor,
              textAlign: TextAlign.start,
              maxLines: 1,
              textOverflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
