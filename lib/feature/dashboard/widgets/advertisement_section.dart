import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/d360_gradients.dart';

class AdvertisementSection extends StatelessWidget {
  const AdvertisementSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserProfileController>(builder: (userProfileController) {
      final isDark = Get.isDarkMode;
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [const Color(0xFF1E1A0E), const Color(0xFF2A2210)]
                : [const Color(0xFFFDF8EC), const Color(0xFFF5ECC8)],
          ),
          border: Border.all(
            color: D360Colors.goldDark.withValues(alpha: isDark ? 0.25 : 0.35),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: D360Colors.goldDark.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
          child: Row(
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: D360Colors.goldDark.withValues(alpha: 0.12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Image.asset(Images.dashboardAdsIcon, fit: BoxFit.contain),
                ),
              ),

              const SizedBox(width: 12),

              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'want_to_get_highlighted'.tr,
                      style: robotoBold.copyWith(
                        fontSize: Dimensions.fontSizeDefault,
                        color: isDark
                            ? D360Colors.textPrimaryDark
                            : D360Colors.textPrimaryLight,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'create_ads_to_reach_more_customers'.tr,
                      style: robotoRegular.copyWith(
                        fontSize: Dimensions.fontSizeSmall,
                        color: isDark
                            ? D360Colors.textSecondaryDark
                            : D360Colors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              // CTA button
              GestureDetector(
                onTap: () {
                  Get.find<BusinessSubscriptionController>()
                      .openTrialEndBottomSheet()
                      .then((isTrial) {
                    if (isTrial) {
                      if (Get.find<UserProfileController>()
                          .checkAvailableFeatureInSubscriptionPlan(
                              featureType: 'advertisement')) {
                        Get.find<AdvertisementController>().resetAllValues();
                        Get.to(() => const CreateAdvertisementScreen(
                            isEditScreen: false));
                      }
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeSmall + 2,
                    vertical: Dimensions.paddingSizeSmall,
                  ),
                  decoration: BoxDecoration(
                    gradient: D360Gradients.gold,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(
                        color: D360Colors.goldGlow,
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    'create_ads'.tr,
                    style: robotoBold.copyWith(
                      fontSize: Dimensions.fontSizeSmall,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
