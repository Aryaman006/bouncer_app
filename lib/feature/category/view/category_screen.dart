import 'package:d360captain/feature/tutorial/controller/tutorial_controller.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:showcaseview/showcaseview.dart';


class AllServicesScreen extends StatefulWidget {
  final bool isTutorialActive;
  final bool fromSetup;
  const AllServicesScreen({super.key, required this.isTutorialActive, this.fromSetup = false});

  @override
  State<AllServicesScreen> createState() => _AllServicesScreenState();
}

class _AllServicesScreenState extends State<AllServicesScreen> {
  AutoScrollController? menuScrollController;
  final GlobalKey subscribeKey = GlobalKey();

  @override
  void initState() {
    ServiceCategoryController controller = Get.find();

    menuScrollController = AutoScrollController(
      viewportBoundaryGetter: () =>
          Rect.fromLTRB(0, 0, 0, MediaQuery.of(context).padding.bottom),
      axis: Axis.vertical,
    );
    menuScrollController!.scrollToIndex(controller.selectedCategory,
        preferPosition: AutoScrollPosition.middle);
    menuScrollController!.highlight(controller.selectedCategory);

    controller.getCategoryList(shouldUpdate: false, reloadSubcategory: true);

    if (widget.isTutorialActive) {
      WidgetsBinding.instance.addPostFrameCallback(
          (_) => ShowCaseWidget.of(context).startShowCase([subscribeKey]));
      Get.find<TutorialController>()
          .updateTutorial(key: AppConstants.serviceSubscriptionTutorialKey);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;
    final Color gold = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: MainAppBar(
        title: 'available_services',
        color: gold,
      ),
      body: Column(
        children: [
          // ── Setup hint banner ───────────────────────────────────────────
          if (widget.fromSetup)
            Container(
              margin: const EdgeInsets.fromLTRB(
                Dimensions.paddingSizeDefault,
                Dimensions.paddingSizeDefault,
                Dimensions.paddingSizeDefault,
                0,
              ),
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall + 2),
              decoration: BoxDecoration(
                color: gold.withValues(alpha: isDark ? 0.12 : 0.07),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: gold.withValues(alpha: isDark ? 0.30 : 0.20)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline_rounded, color: gold, size: 18),
                  const SizedBox(width: Dimensions.paddingSizeSmall),
                  Flexible(
                    child: Text(
                      'subscribe_services_setup_hint'.tr,
                      style: robotoRegular.copyWith(
                        color: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.color
                            ?.withValues(alpha: 0.80),
                        fontSize: Dimensions.fontSizeSmall,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // ── Main two-column layout ─────────────────────────────────────
          Expanded(
            child: GetBuilder<ServiceCategoryController>(
              builder: (allServiceController) {
                if (allServiceController.serviceCategoryList == null) {
                  return const CategorySubcategoryShimmer();
                }

                if (allServiceController.serviceCategoryList!.isEmpty) {
                  return SizedBox(
                    height: Get.height * .8,
                    child: Center(
                      child: NoDataScreen(
                        showCaseKey: subscribeKey,
                        text: 'no_available_service'.tr,
                        type: NoDataType.service,
                      ),
                    ),
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Left sidebar ───────────────────────────────────
                    Container(
                      width: 108,
                      color: isDark
                          ? D360Colors.blackBase
                          : Colors.black.withValues(alpha: 0.03),
                      child: Column(
                        children: [
                          // "Categories" label
                          Padding(
                            padding: const EdgeInsets.fromLTRB(8, 12, 8, 8),
                            child: Text(
                              'categories'.tr,
                              style: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .color!
                                    .withValues(alpha: 0.45),
                                letterSpacing: 0.4,
                              ),
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          // Thin gold separator
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Divider(
                              height: 1,
                              thickness: 1,
                              color: gold.withValues(alpha: 0.18),
                            ),
                          ),
                          const SizedBox(height: 4),

                          // Category list
                          Expanded(
                            child: ListView.builder(
                              itemCount: allServiceController.serviceCategoryList?.length,
                              controller: menuScrollController,
                              physics: const ClampingScrollPhysics(),
                              padding: const EdgeInsets.only(bottom: 16),
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () async {
                                    allServiceController.changeCategory(index);
                                    allServiceController.getSubCategoryList(
                                        offset: 1, isFromPagination: false);
                                    await menuScrollController!.scrollToIndex(
                                      index,
                                      preferPosition: AutoScrollPosition.middle,
                                      duration: const Duration(milliseconds: 300),
                                    );
                                    await menuScrollController!.highlight(index);
                                  },
                                  child: AutoScrollTag(
                                    controller: menuScrollController!,
                                    key: ValueKey(index),
                                    index: index,
                                    child: CategoryItem(
                                      index: index,
                                      image: allServiceController
                                              .serviceCategoryList?[index]
                                              .imageFullPath
                                              .toString() ??
                                          '',
                                      title: allServiceController
                                              .serviceCategoryList?[index]
                                              .name
                                              .toString() ??
                                          '',
                                      selectedCategory: allServiceController
                                              .serviceCategoryList?[
                                                  allServiceController.selectedCategory]
                                              .name
                                              .toString() ??
                                          '',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Vertical divider between sidebar and content
                    Container(
                      width: 1,
                      color: gold.withValues(alpha: isDark ? 0.12 : 0.10),
                    ),

                    // ── Right content area ─────────────────────────────
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: SubCategoryView(
                          subCategoryList: allServiceController.serviceSubCategoryList,
                          subscribeKey: subscribeKey,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // ── Setup continue button ──────────────────────────────────────
          if (widget.fromSetup)
            Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              child: CustomButton(
                btnTxt: 'continue_to_dashboard'.tr,
                onPressed: () {
                  Get.find<SharedPreferences>().setBool('initial_setup_done', true);
                  Get.offAllNamed(RouteHelper.initial);
                },
                width: MediaQuery.of(context).size.width,
                isLoading: false,
              ),
            ),
        ],
      ),
    );
  }
}
