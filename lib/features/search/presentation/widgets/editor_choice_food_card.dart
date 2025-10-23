import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scode_test_app/commons/widgets/k_text.dart';
import 'package:scode_test_app/core/constants/app_assets_constants.dart';
import 'package:scode_test_app/core/constants/app_color_constants.dart';

class EditorChoiceFoodCard extends StatelessWidget {
  final String foodName;
  final String foodImage;
  final String personName;
  final String personImageUrl;
  final VoidCallback onTap;

  const EditorChoiceFoodCard({
    super.key,
    required this.foodName,
    required this.foodImage,
    required this.personName,
    required this.personImageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.heavyImpact();
        onTap();
      },
      child: Container(
        height: 120,
        width: double.infinity,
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
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Food Image
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: CachedNetworkImage(
                  imageUrl: foodImage,
                  width: 100,
                  height: double.infinity,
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

              const SizedBox(width: 12),

              // Food & Person Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    KText(
                      text: foodName,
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
                          backgroundImage: NetworkImage(personImageUrl),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: KText(
                            text: personName,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColorConstants.primaryColor.withOpacity(
                              0.8,
                            ),
                            maxLines: 1,
                            textOverflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Arrow Button
              Container(
                height: 26,
                width: 36,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColorConstants.titleColor,
                ),
                child: Icon(
                  Icons.arrow_forward,
                  size: 20,
                  color: AppColorConstants.secondaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
