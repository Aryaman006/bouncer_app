import 'package:d360captain/feature/dashboard/widgets/advertisement_section.dart';
import 'package:d360captain/feature/dashboard/widgets/earning_statistics_widget.dart';
import 'package:d360captain/feature/nav/widgets/subscription_trail_end_widget.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';


class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});
  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}
class _DashBoardScreenState extends State<DashBoardScreen>{
  final toolTip = JustTheController();

  @override
  void initState() {
    super.initState();

    Get.find<DashboardController>().getEarningData();
    Get.find<BusinessSettingController>().getBookingSettingsDataFromServer();
    Get.find<BusinessSettingController>().getServiceAvailabilitySettingsFromServer();
  }

  @override
  Widget build(BuildContext context) {

    return GetBuilder<UserProfileController>(builder: (userProfileController){

      bool canShow = userProfileController.providerModel != null && userProfileController.providerModel!.content !=null && userProfileController.providerModel!.content!.subscriptionInfo !=null
          && userProfileController.providerModel!.content!.subscriptionInfo!.subscribedPackageDetails !=null && userProfileController.providerModel!.content!.subscriptionInfo!.subscribedPackageDetails!.trialDuration !=0
          && DateConverter.countDays(endDate: DateTime.parse(userProfileController.providerModel!.content!.subscriptionInfo!.subscribedPackageDetails!.packageEndDate!)) > 0;

      return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: MainAppBar(
          color: Theme.of(context).primaryColor,
          title: AppConstants.appName,
          titleFontSize: Dimensions.fontSizeExtraLarge + 4,
        ),
        body: RefreshIndicator(
          color: Theme.of(context).primaryColor,
          backgroundColor: Theme.of(context).cardColor,
          onRefresh: () async {
            await Get.find<DashboardController>().getDashboardData();
            Get.find<DashboardController>().changeRecentActivityView(status: true, shouldUpdate: true);
            Get.find<DashboardController>().changeTypeOfShowBookingStatus(status: true, shouldUpdate: true);
            await Get.find<DashboardController>().getEarningData();
            await Get.find<UserProfileController>().getProviderInfo(reload: true);
            Get.find<NotificationController>().getNotifications(1, saveNotificationCount: false);
            Get.find<SplashController>().getConfigData();
          },
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: Dimensions.paddingSizeDefault),
                TopCardSection(toolTip: toolTip),
                const SizedBox(height: Dimensions.paddingSizeDefault),
                const AdvertisementSection(),
                const SizedBox(height: Dimensions.paddingSizeDefault),
                const EarningStatisticsWidget(),
                const RecentActivitySection(),
                const MySubscriptionSection(),
                const ServiceManSection(),
                const SizedBox(height: Dimensions.paddingSizeLarge),
              ],
            ),
          ),
        ),
        //floatingActionButton: Container(height: 20, color: Colors.red,),
        floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
        floatingActionButton: canShow && !userProfileController.trialWidgetNotShow ? const SubscriptionTrailEndWidget() : const SizedBox(),
      );
    });
  }
}
