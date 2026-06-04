import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EarningStatisticsWidget extends StatelessWidget {
  const EarningStatisticsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (dashboardController) {
        final earningData = dashboardController.earningDataModel;

        return Skeletonizer(
          enabled: earningData == null,
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: Dimensions.paddingSizeDefault),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section header
                Row(
                  children: [
                    Text(
                      'earning_statistics'.tr,
                      style: robotoBold.copyWith(
                        fontSize: Dimensions.fontSizeDefault,
                        color: Theme.of(context).textTheme.bodyLarge!.color,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(width: 20, height: 2,
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor,
                          borderRadius: BorderRadius.circular(2),
                        )),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Get.find<BusinessReportController>()
                            .businessReportTabController
                            ?.index = 1;
                        Get.to(() => const BusinessReport());
                      },
                      child: Text(
                        'view_all'.tr,
                        style: robotoRegular.copyWith(
                          fontSize: Dimensions.fontSizeSmall,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: Dimensions.paddingSizeDefault),

                // Cards row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _EarningCard(
                        period: 'this_week'.tr,
                        amount: earningData?.thisWeek?.total ?? 0.0,
                        change: earningData?.thisWeek?.change ?? 0.0,
                        periodLabel: 'from_last_week'.tr,
                      ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),
                      _EarningCard(
                        period: 'this_month'.tr,
                        amount: earningData?.thisMonth?.total ?? 0.0,
                        change: earningData?.thisMonth?.change ?? 0.0,
                        periodLabel: 'from_last_month'.tr,
                      ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),
                      _EarningCard(
                        period: 'this_year'.tr,
                        amount: earningData?.thisYear?.total ?? 0.0,
                        change: earningData?.thisYear?.change ?? 0.0,
                        periodLabel: 'from_last_year'.tr,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: Dimensions.paddingSizeDefault),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EarningCard extends StatelessWidget {
  final String period;
  final double amount;
  final double change;
  final String periodLabel;

  const _EarningCard({
    required this.period,
    required this.amount,
    required this.change,
    required this.periodLabel,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;
    final isPositive = change >= 0;
    final changeColor = isPositive ? D360Colors.success : D360Colors.error;

    return Container(
      width: 155,
      padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: D360Colors.goldDark.withValues(alpha: isDark ? 0.18 : 0.12),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: D360Colors.goldGlow.withValues(alpha: isDark ? 0.25 : 0.12),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Period label with dot
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                period,
                style: robotoRegular.copyWith(
                  fontSize: Dimensions.fontSizeSmall,
                  color: Theme.of(context)
                      .textTheme
                      .bodyLarge!
                      .color!
                      .withValues(alpha: 0.6),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Amount in gold
          Text(
            PriceConverter.convertPrice(amount, isShowLongPrice: true),
            style: robotoBold.copyWith(
              fontSize: Dimensions.fontSizeLarge,
              color: Theme.of(context).primaryColor,
            ),
          ),

          const SizedBox(height: 8),

          // Change indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: changeColor.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isPositive ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                  size: 10,
                  color: changeColor,
                ),
                const SizedBox(width: 3),
                Flexible(
                  child: Text(
                    '${isPositive ? '+' : ''}$change% $periodLabel',
                    style: robotoRegular.copyWith(
                      fontSize: 10,
                      color: changeColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
