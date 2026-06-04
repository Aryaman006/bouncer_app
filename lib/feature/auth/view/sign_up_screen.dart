import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';



class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  final GlobalKey<FormState> step1FormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> step2FormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> step3FormKey = GlobalKey<FormState>();

  final GlobalKey _step1Key = GlobalKey();
  final GlobalKey _step2Key = GlobalKey();
  final GlobalKey _step3Key = GlobalKey();
  final GlobalKey _step4Key = GlobalKey();


  @override
  void initState() {
    super.initState();

    _loadData();

    Get.find<LocationController>().setPickedLocation(shouldUpdate: false);
    Get.find<SignUpController>().checkOthersFieldValidity(shouldUpdate: false, isInitial: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _autoSelectBusinessPlan();
    });
  }

  void _loadData(){
    Get.find<SplashController>().getConfigData();
    Get.find<BusinessSubscriptionController>().getSubscriptionPackageList();
  }

  void _autoSelectBusinessPlan() {
    var config = Get.find<SplashController>().configModel.content;
    bool hasCommission = config?.commissionBasePlan == 1;
    bool hasSubscription = config?.subscriptionBasePlan == 1;
    var signUpController = Get.find<SignUpController>();

    if (hasCommission && !hasSubscription) {
      signUpController.updateBusinessPlanType(BusinessPlanType.commissionBase, shouldUpdate: false);
    } else if (!hasCommission && hasSubscription) {
      signUpController.updateBusinessPlanType(BusinessPlanType.subscriptionBase, shouldUpdate: false);
    }
    signUpController.update();
  }

  @override
  Widget build(BuildContext context)  {

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: const SignUpAppbar(),
      body: SafeArea(
        bottom: GetPlatform.isIOS ? true : false,
        child: GetBuilder<SplashController>(builder: (splashController){
          var config = splashController.configModel.content;
          return GetBuilder<SignUpController>(
            builder: (signUpController){
              return Column(
                children: [

                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          Container(key: _step1Key, child: SignUpStep1(formKey: step1FormKey)),
                          Container(key: _step2Key, child: SignUpStep2(formKey: step2FormKey)),
                          Container(key: _step3Key, child: SignUpStep3(formKey: step3FormKey)),
                          Container(key: _step4Key, child: const SignUpStep4()),
                          signUpController.selectedBusinessPlan == BusinessPlanType.subscriptionBase
                              ? const SignUpStep5()
                              : const SizedBox(),

                          const SizedBox(height: Dimensions.paddingSizeSmall),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Dimensions.paddingSizeDefault,
                      vertical: Dimensions.paddingSizeSmall,
                    ),
                    child: CustomButton(
                      btnTxt: 'register'.tr,
                      isLoading: signUpController.isLoading!,
                      onPressed: (signUpController.selectedBusinessPlan == BusinessPlanType.subscriptionBase
                          && config?.digitalPayment == 0
                          && config?.subscriptionFreeTrail == 0)
                          ? null
                          : () => _validateAndRegister(signUpController, config),
                    ),
                  ),

                  SizedBox(height: GetPlatform.isIOS ? 0 : Dimensions.paddingSizeSmall),
                ],
              );
            },
          );
        }),
      ),
    );
  }

  void _scrollToWidget(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    }
  }

  void _validateAndRegister(SignUpController signUpController, dynamic config) {
    bool step1Valid = step1FormKey.currentState!.validate();
    signUpController.checkOthersFieldValidity(step1: true);

    bool step2Valid = step2FormKey.currentState!.validate();
    signUpController.checkOthersFieldValidity(step2: true);

    bool step3Valid = step3FormKey.currentState!.validate();

    if (!step1Valid || !signUpController.isLogoValid || !signUpController.isCoverImageValidity) {
      _scrollToWidget(_step1Key);
      return;
    }
    if (!step2Valid || !signUpController.isZoneValid || !signUpController.isIdentityTypeValid || !signUpController.isIdentityImageValid) {
      _scrollToWidget(_step2Key);
      return;
    }
    if (!step3Valid) {
      _scrollToWidget(_step3Key);
      return;
    }

    if (signUpController.selectedBusinessPlan == null) {
      _scrollToWidget(_step4Key);
      showCustomSnackBar("choose_business_plan".tr, type: ToasterMessageType.info);
      return;
    }

    if (signUpController.selectedBusinessPlan == BusinessPlanType.commissionBase) {
      signUpController.registration(_getSignUpBody(signUpController));
      return;
    }

    if (signUpController.selectedSubscriptionPackage == null) {
      showCustomSnackBar("no_subscription_plan_available_at_this_moment".tr, type: ToasterMessageType.info);
      return;
    }

    if (signUpController.selectedSubscriptionPaymentType == null) {
      showCustomSnackBar("free_trail_hint_text".tr, type: ToasterMessageType.info);
      return;
    }

    if (signUpController.selectedSubscriptionPaymentType == SubscriptionPaymentType.digital
        && signUpController.selectedDigitalPaymentMethodIndex == -1) {
      showCustomSnackBar("select_payment_method".tr, type: ToasterMessageType.info);
      return;
    }

    signUpController.registration(_getSignUpBody(signUpController));
  }


  SignUpBody _getSignUpBody(SignUpController signUpController){
    String companyNumberWithCountryCode = signUpController
        .countryDialCode + ValidationHelper.getValidPhone("${signUpController
        .countryDialCode}${signUpController.companyPhoneController.value.text}");

    String contactNumberWithCountryCode = signUpController
        .countryDialCode + ValidationHelper.getValidPhone("${signUpController
        .countryDialCode}${signUpController.contactPersonPhoneController.value.text}");

    DigitalPaymentMethod? paymentMethod;

    if(signUpController.selectedDigitalPaymentMethodIndex != -1 && signUpController.selectedBusinessPlan == BusinessPlanType.subscriptionBase){
      List<DigitalPaymentMethod> paymentMethodList = Get.find<SplashController>().configModel.content?.paymentMethodList ?? [];
      paymentMethod = paymentMethodList[signUpController.selectedDigitalPaymentMethodIndex];
    }


    SignUpBody signUpBody = SignUpBody(
      contactPersonEmail: signUpController.contactPersonEmailController.text,
      contactPersonName: signUpController.contactPersonNameController.text,
      contactPersonPhone: contactNumberWithCountryCode,
      password: signUpController.accountPasswordController.text,
      confirmedPassword: signUpController.accountConfirmPasswordController.text,
      companyName: signUpController.companyNameController.text,
      companyAddress: signUpController.companyAddressController.text,
      companyEmail: signUpController.companyEmailController.text,
      companyPhone: companyNumberWithCountryCode,
      accountEmail: signUpController.companyEmailController.text,
      accountPhone: companyNumberWithCountryCode,
      identityType: AppConstants.identityTypeList.firstWhere(
        (type) => type == signUpController.selectedIdentityType ||
            type.tr.toLowerCase() == signUpController.selectedIdentityType.toLowerCase(),
        orElse: () => signUpController.selectedIdentityType,
      ),
      identityNumber: signUpController.identityNumberController.text,
      zoneId: signUpController.selectedZoneId,
      lat: "${Get.find<LocationController>().pickPosition.latitude}",
      lon: "${Get.find<LocationController>().pickPosition.longitude}",
      chooseBusinessPlan: signUpController.selectedBusinessPlan == BusinessPlanType.commissionBase ? "commission_base" : "subscription_base",
      subscriptionPackageId: signUpController.selectedSubscriptionPackage?.id,
      paymentMethod: paymentMethod?.gateway,
      freeTrialOrPayment: signUpController.selectedSubscriptionPaymentType == SubscriptionPaymentType.freeTrail ? "free_trial" : "payment",
      paymentPlatform: "app",

    );
    return signUpBody;
  }
}
