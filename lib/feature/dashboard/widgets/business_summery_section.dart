import 'package:d360captain/feature/dashboard/widgets/caash_in_hand_widget.dart';
import 'package:d360captain/feature/transaction/view/withdraw_request_screen.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';

class TopCardSection extends StatelessWidget {
  final JustTheController? toolTip;
  const TopCardSection({super.key, this.toolTip});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserProfileController>(builder: (userProfileController) {
      double receivableAmount = double.tryParse(
              userProfileController.providerModel?.content?.providerInfo
                      ?.owner?.account?.accountReceivable ??
                  "0") ??
          0;
      double payableAmount = double.tryParse(
              userProfileController.providerModel?.content?.providerInfo
                      ?.owner?.account?.accountPayable ??
                  "0") ??
          0;
      double netWithdrawable =
          (receivableAmount > payableAmount) ? (receivableAmount - payableAmount) : 0;

      TransactionType transactionType =
          userProfileController.getTransactionType(payableAmount, receivableAmount);

      return GetBuilder<DashboardController>(
        builder: (dashboardController) =>
            dashboardController.dashboardTopCards == null
                ? const DashboardShimmer()
                : Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: Dimensions.paddingSizeDefault),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section header
                        Row(
                          children: [
                            Text(
                              "business_summery".tr,
                              style: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeDefault,
                                color: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .color,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 20,
                              height: 2,
                              decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        Row(
                          spacing: Dimensions.paddingSizeSmall,
                          children: [
                            TopCardItem(
                              height: 100,
                              curveColor: D360Colors.success,
                              cardColor: D360Colors.success,
                              amount: PriceConverter.convertPrice(
                                dashboardController.dashboardTopCards
                                        ?.totalEarning ??
                                    0,
                                isShowLongPrice: false,
                              ),
                              title: "total_earning".tr,
                              iconData: Images.earning,
                            ),
                            TopCardItem(
                              height: 100,
                              curveColor: Theme.of(context).colorScheme.secondary,
                              cardColor: Theme.of(context).colorScheme.secondary,
                              amount: dashboardController.dashboardTopCards
                                          ?.totalSubscribedServices !=
                                      null
                                  ? dashboardController
                                      .dashboardTopCards!.totalSubscribedServices
                                      .toString()
                                  : "0",
                              title: "subscribed_services".tr,
                              iconData: Images.topCardService,
                            ),
                          ],
                        ),

                        const SizedBox(height: Dimensions.paddingSizeSmall),

                        Row(
                          spacing: Dimensions.paddingSizeSmall,
                          children: [
                            TopCardItem(
                              height: 100,
                              cardColor: Theme.of(context).colorScheme.tertiary,
                              amount: PriceConverter.convertPrice(
                                netWithdrawable,
                                isShowLongPrice: false,
                              ),
                              title: "withdrawable_amount".tr,
                              iconData: Images.walletSmall,
                              onTap: () {
                                Get.to(() => WithdrawRequestScreen(
                                    amount: netWithdrawable));
                              },
                            ),
                            TopCardItem(
                              height: 100,
                              cardColor: Theme.of(context).primaryColor,
                              amount: dashboardController.dashboardTopCards
                                          ?.totalBookingServed !=
                                      null
                                  ? dashboardController
                                      .dashboardTopCards!.totalBookingServed
                                      .toString()
                                  : "0",
                              title: "total_booking_served".tr,
                              iconData: Images.serviceMan,
                            ),
                          ],
                        ),

                        if (transactionType == TransactionType.payable ||
                            transactionType ==
                                TransactionType.adjustAndPayable) ...[
                          const SizedBox(height: Dimensions.paddingSizeSmall),
                          TotalCashInHandWidget(toolTip: toolTip),
                        ],
                      ],
                    ),
                  ),
      );
    });
  }
}
