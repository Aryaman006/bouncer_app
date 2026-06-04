import 'package:d360captain/helper/help_me.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Color color;
  final bool fromBookingRequest;
  final double? titleFontSize;
  const MainAppBar({
    super.key,
    this.title,
    required this.color,
    this.fromBookingRequest = false,
    this.titleFontSize,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationController>(builder: (notificationController) {
      return GetBuilder<SplashController>(builder: (splashController) {
        List<String> bookingFilterList = ['all_booking', "regular_booking", "repeat_booking"];

        return AppBar(
          elevation: 0,
          titleSpacing: 0,
          surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shadowColor: Colors.transparent,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(height: 1, color: D360Colors.goldTint10),
          ),
          leading: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSizeSmall + 3,
              vertical: Dimensions.paddingSizeExtraSmall,
            ),
            child: Image.asset(Images.appbarLogo, fit: BoxFit.fitWidth),
          ),
          title: title != null
              ? Text(
                  title!.tr,
                  style: robotoBold.copyWith(
                    color: Theme.of(context).primaryColor,
                    fontSize: titleFontSize ?? Dimensions.fontSizeExtraLarge,
                  ),
                )
              : Image.asset(Images.logo, width: 110),
          actions: [
            (fromBookingRequest &&
                    Get.find<SplashController>().configModel.content?.biddingStatus == 1)
                ? Row(children: [
                    GetBuilder<BookingRequestController>(
                        builder: (bookingRequestController) {
                      return PopupMenuButton<String>(
                        shape: RoundedRectangleBorder(
                          borderRadius: const BorderRadius.all(
                              Radius.circular(Dimensions.radiusSmall)),
                          side: BorderSide(
                              color: Theme.of(context)
                                  .hintColor
                                  .withValues(alpha: 0.1)),
                        ),
                        surfaceTintColor: Theme.of(context).cardColor,
                        position: PopupMenuPosition.under,
                        elevation: 8,
                        shadowColor:
                            Theme.of(context).hintColor.withValues(alpha: 0.3),
                        padding: EdgeInsets.zero,
                        menuPadding: EdgeInsets.zero,
                        itemBuilder: (BuildContext context) {
                          return bookingFilterList.map((String option) {
                            ServiceType type = option == "regular_booking"
                                ? ServiceType.regular
                                : option == "repeat_booking"
                                    ? ServiceType.repeat
                                    : ServiceType.all;
                            return PopupMenuItem<String>(
                              value: option,
                              padding: EdgeInsets.zero,
                              height: 45,
                              child: bookingRequestController
                                          .selectedServiceType ==
                                      type
                                  ? Container(
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(5),
                                        color: Theme.of(context)
                                            .primaryColor
                                            .withValues(
                                                alpha: Get.isDarkMode
                                                    ? 0.2
                                                    : 0.08),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal:
                                              Dimensions.paddingSizeDefault,
                                          vertical: 12),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(option.tr,
                                              style: robotoRegular.copyWith(
                                                  color: Theme.of(context)
                                                      .primaryColor)),
                                        ],
                                      ),
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal:
                                              Dimensions.paddingSizeDefault),
                                      child: Text(option.tr,
                                          style: robotoRegular),
                                    ),
                              onTap: () {
                                bookingRequestController
                                    .updateSelectedServiceType(
                                        type: option == "regular_booking"
                                            ? ServiceType.regular
                                            : option == "repeat_booking"
                                                ? ServiceType.repeat
                                                : ServiceType.all);
                              },
                            );
                          }).toList();
                        },
                        child: Stack(
                          alignment: AlignmentDirectional.center,
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Theme.of(context)
                                    .primaryColor
                                    .withValues(alpha: 0.1),
                                border: Border.all(
                                    color: Theme.of(context)
                                        .primaryColor
                                        .withValues(alpha: 0.2)),
                              ),
                              padding: const EdgeInsets.all(5),
                              child: Icon(Icons.filter_list,
                                  size: 22,
                                  color: Theme.of(context).primaryColor),
                            ),
                            if (bookingRequestController.selectedServiceType !=
                                ServiceType.all)
                              Positioned(
                                right: 5,
                                top: 5,
                                child: Icon(Icons.circle,
                                    size: 10,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .error),
                              )
                          ],
                        ),
                      );
                    }),
                    GestureDetector(
                      onTap: () => Get.find<BusinessSubscriptionController>()
                          .openTrialEndBottomSheet()
                          .then((isTrial) {
                        if (isTrial) {
                          if (Get.find<UserProfileController>()
                              .checkAvailableFeatureInSubscriptionPlan(
                                  featureType: 'bidding')) {
                            Get.to(() => const CustomerRequestListScreen());
                          }
                        }
                      }),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: Dimensions.paddingSizeSmall),
                        child: Image.asset(
                          splashController.showRedDotIconForCustomBooking
                              ? Images.createPostIconWithRedDot
                              : Images.createPostIconWithoutDot,
                          height: 35,
                          width: 35,
                        ),
                      ),
                    ),
                  ])
                : Row(children: [
                    // Message / chat icon — SVG
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: IconButton(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        onPressed: () {
                          if (isRedundentClick(DateTime.now())) return;
                          Get.toNamed(RouteHelper.getInboxScreenRoute());
                        },
                        icon: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).primaryColor.withValues(alpha: 0.10),
                            border: Border.all(
                              color: Theme.of(context).primaryColor.withValues(alpha: 0.20),
                            ),
                          ),
                          padding: const EdgeInsets.all(6),
                          child: SvgPicture.asset(
                            'assets/icons/actions/chat.svg',
                            width: 18, height: 18,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ),
                    // Notification icon — SVG with badge
                    Padding(
                      padding: const EdgeInsets.only(top: 4, right: 4),
                      child: Stack(children: [
                        IconButton(
                          hoverColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          onPressed: () {
                            if (isRedundentClick(DateTime.now())) return;
                            Get.toNamed(RouteHelper.getNotificationRoute());
                            notificationController.resetNotificationCount();
                          },
                          icon: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Theme.of(context).primaryColor.withValues(alpha: 0.10),
                              border: Border.all(
                                color: Theme.of(context).primaryColor.withValues(alpha: 0.20),
                              ),
                            ),
                            padding: const EdgeInsets.all(6),
                            child: SvgPicture.asset(
                              'assets/icons/actions/notification.svg',
                              width: 18, height: 18,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ),
                        if (notificationController.unseenNotificationCount > 0)
                          Positioned(
                            right: 6,
                            top: 6,
                            child: Container(
                              height: 16,
                              width: 16,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: D360Colors.goldDark,
                              ),
                              child: FittedBox(
                                child: Padding(
                                  padding: const EdgeInsets.all(2),
                                  child: Text(
                                    notificationController.unseenNotificationCount.toString(),
                                    style: robotoRegular.copyWith(color: Colors.black),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ]),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                  ]),
          ],
        );
      });
    });
  }

  @override
  Size get preferredSize => const Size(double.maxFinite, 56);
}
