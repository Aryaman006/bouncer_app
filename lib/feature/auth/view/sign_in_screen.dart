import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class SignInScreen extends StatefulWidget {
  final bool exitFromApp;
  const SignInScreen({super.key, required this.exitFromApp});

  @override
  SignInScreenState createState() => SignInScreenState();
}

class SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final TextEditingController _passwordController = TextEditingController();
  bool _canExit = GetPlatform.isWeb ? true : false;
  final GlobalKey<FormState> signInFormKey = GlobalKey<FormState>();
  
  String? emailErrorText;
  String? passwordErrorText;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.find<AuthController>().resetAuthLoading();
      var otpLogin = Get.find<SplashController>().loginSetup?.loginOption?.otpLogin;
      Get.find<AuthController>().toggleSelectedLoginMedium(
        loginMedium: otpLogin == 1 ? LoginMedium.otp : LoginMedium.manual,
        isUpdate: false,
      );
    });
    _initializeController();
    _requestNotificationPermission();
  }

  Future<void> _requestNotificationPermission() async {
    if(defaultTargetPlatform == TargetPlatform.android) {
      await Future.delayed(Duration(seconds: 1));
      await FirebaseMessaging.instance.requestPermission();
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomPopScopeWidget(
      onPopInvoked: () {
        if (_canExit) {
          SystemNavigator.pop();
        } else {
          showCustomSnackBar('back_press_again_to_exit'.tr,  type: ToasterMessageType.info);
          _canExit = true;
          Timer(const Duration(seconds: 2), () {
            _canExit = false;
          });
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: SafeArea(child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
            child: Center(
              child: GetBuilder<AuthController>(builder: (authController) {

                var config = Get.find<SplashController>().configModel.content;
                var loginSetup = Get.find<SplashController>().loginSetup;
                var otpLogin = loginSetup?.loginOption?.otpLogin;
                var manualLogin = loginSetup?.loginOption?.manualLogin ?? 1;

                return Form(
                  key: signInFormKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(children: [
                    Image.asset(Images.logo,width: Dimensions.logoWidth,),
                    const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                    const SizedBox(height: Dimensions.paddingSizeLarge),
                    CustomTextField(
                      onCountryChanged: (countryCode) => authController.countryDialCode = countryCode.dialCode!,
                      countryDialCode: authController.isNumberLogin || (manualLogin == 0 && otpLogin == 1) ? authController.countryDialCode : null,
                      title: 'email_or_phone'.tr,
                      hintText: authController.selectedLoginMedium == LoginMedium.otp || (manualLogin == 0 && otpLogin == 1)
                          ? 'please_enter_phone_number'.tr : 'enter_email_or_password'.tr,
                      controller: _emailController,
                      focusNode: _emailFocus,
                      nextFocus: _passwordFocus,
                      inputType: TextInputType.emailAddress,
                      onChanged: (String text){
                        if(authController.selectedLoginMedium != LoginMedium.otp){
                          final numberRegExp = RegExp(r'^[+]?[0-9]+$');

                          if(text.isEmpty && authController.isNumberLogin){
                            authController.toggleIsNumberLogin();
                          }
                          if(text.startsWith(numberRegExp) && !authController.isNumberLogin ){
                            authController.toggleIsNumberLogin();
                            _emailController.text = text.replaceAll("+", "");
                          }
                          final emailRegExp = RegExp(r'@');
                          if(text.contains(emailRegExp) && authController.isNumberLogin){
                            authController.toggleIsNumberLogin();
                          }
                        }
                      },
                      onValidate: (String? value){
                        String phone = ValidationHelper.getValidPhone(authController.countryDialCode + (value ?? ''), withCountryCode: true);
                        if(otpLogin == 1 && manualLogin == 0 && phone == ""){
                          return "enter_valid_phone_number".tr;
                        }
                        if(authController.selectedLoginMedium == LoginMedium.otp && phone == ""){
                          return "enter_valid_phone_number".tr;
                        }
                        if(authController.isNumberLogin && ValidationHelper.getValidPhone(authController.countryDialCode + (value ?? '')) == ""){
                          return "enter_valid_phone_number".tr;
                        }
                        return (phone != "" || GetUtils.isEmail(value ?? "")) ? null : 'enter_email_address_or_phone_number'.tr;
                      },
                    ),

                    manualLogin == 1 && authController.selectedLoginMedium == LoginMedium.manual
                        ? const SizedBox(height: Dimensions.paddingSizeExtraMoreLarge) : const SizedBox.shrink(),
                    manualLogin == 1 && authController.selectedLoginMedium == LoginMedium.manual ? CustomTextField(
                      title: 'password'.tr,
                      hintText: '********'.tr,
                      controller: _passwordController,
                      focusNode: _passwordFocus,
                      inputType: TextInputType.visiblePassword,
                      isPassword: true,
                      inputAction: TextInputAction.done,
                      onValidate: (String? value){
                        return FormValidationHelper().isValidPassword(value);
                      },
                    ) : const SizedBox.shrink(),


                    const SizedBox(height: Dimensions.paddingSizeSmall),
                    Row(mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: ListTile(
                            onTap: () => authController.toggleRememberMe(),
                            title: Row(
                              children: [
                                SizedBox(
                                  width: 20.0,
                                  child: Checkbox(
                                    activeColor: Theme.of(context).primaryColor,
                                    value: authController.isActiveRememberMe,
                                    checkColor: Colors.white,
                                    onChanged: (bool? isChecked) => authController.toggleRememberMe(),
                                  ),
                                ),
                                const SizedBox(width: Dimensions.paddingSizeSmall),
                                Text(
                                  'remember_me'.tr,
                                  style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault),
                                ),
                              ],
                            ),
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            horizontalTitleGap: 0,
                          ),
                        ),
                        manualLogin == 1 && authController.selectedLoginMedium == LoginMedium.manual ? TextButton(
                          style: TextButton.styleFrom(minimumSize: const Size(1, 40),backgroundColor: Theme.of(context).colorScheme.surface),
                          onPressed: () => Get.toNamed(RouteHelper.getSendOtpScreen()),
                          child: Text('forgot_password?'.tr, style: robotoRegular.copyWith(
                            fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).colorScheme.tertiary.withValues(alpha:0.8),)
                          ),
                        ) : const SizedBox.shrink(),
                      ],
                    ),

                    const SizedBox(height: Dimensions.paddingSizeLarge),

                    CustomButton(
                      btnTxt: authController.selectedLoginMedium == LoginMedium.otp || (manualLogin == 0 && otpLogin == 1)
                          ? 'get_otp'.tr : 'sign_in'.tr,
                      onPressed: () => _login(authController, manualLogin, otpLogin),
                      isLoading: authController.isLoading!,
                    ),

                    manualLogin == 1 && otpLogin == 1 ? Center(child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('sign_in_with'.tr, style: robotoRegular.copyWith(
                          color: Theme.of(context).textTheme.bodyLarge!.color!.withValues(alpha: 0.6),
                          fontSize: Dimensions.fontSizeSmall,
                        )),
                        TextButton(
                          onPressed: (){
                            if(authController.selectedLoginMedium == LoginMedium.otp){
                              authController.toggleSelectedLoginMedium(loginMedium: LoginMedium.manual);
                              authController.toggleIsNumberLogin(value: false);
                              _emailController.text = authController.getUserNumber();
                              _passwordController.text = authController.getUserPassword();
                            } else {
                              authController.toggleSelectedLoginMedium(loginMedium: LoginMedium.otp);
                              authController.toggleIsNumberLogin(value: true);
                              _passwordController.clear();
                            }
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero, minimumSize: const Size(30, 30),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Padding(padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              authController.selectedLoginMedium == LoginMedium.manual ? 'OTP'.tr : 'email_or_phone'.tr,
                              style: robotoRegular.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: Theme.of(context).colorScheme.primary,
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: Dimensions.fontSizeSmall,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )) : const SizedBox.shrink(),

                    Get.find<SplashController>().configModel.content?.providerSelfRegistration == 1 ?
                    Column(
                      children: [
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        Text("or".tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,
                              color: Theme.of(context).textTheme.bodyLarge!.color,)),
                        Row(mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('do_not_have_an_account'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault,
                                    color: Theme.of(context).primaryColor)),
                            TextButton(
                              style: TextButton.styleFrom(minimumSize: const Size(1, 40),
                                  backgroundColor: Theme.of(context).colorScheme.surface),
                              onPressed: () => Get.toNamed(RouteHelper.signUp),

                              child:Text('register_here'.tr,
                                style: robotoRegular.copyWith(
                                    color: Theme.of(context).colorScheme.tertiary.withValues(alpha:.8),
                                    fontSize: Dimensions.fontSizeDefault
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ) :const SizedBox.shrink(),

                  ]),
                );
              }),
            ),
          ),
        )),
      ),
    );
  }


  void _initializeController(){
    var authController  = Get.find<AuthController>();
    String phoneWithoutCountryCode =  ValidationHelper.getValidPhone(Get.find<AuthController>().getUserNumber());
    String countryCode = ValidationHelper.getCountryCode(Get.find<AuthController>().getUserNumber());
    var otpLogin = Get.find<SplashController>().loginSetup?.loginOption?.otpLogin;

    WidgetsBinding.instance.addPostFrameCallback((_){
      if(otpLogin == 1) {
        authController.toggleIsNumberLogin(value: true);
        authController.initCountryCode(countryCode: countryCode != "" ? countryCode : null);
        _emailController.text = phoneWithoutCountryCode;
        _passwordController.clear();
      } else {
        if(countryCode != "" && phoneWithoutCountryCode !=""){
          authController.toggleIsNumberLogin(value: true);
        }else{
          authController.toggleIsNumberLogin(value: false);
        }
        authController.initCountryCode(countryCode: countryCode !="" ? countryCode : null);
        _emailController.text = phoneWithoutCountryCode != "" ? phoneWithoutCountryCode : authController.isNumberLogin ? "" : Get.find<AuthController>().getUserNumber();
        _passwordController.text = Get.find<AuthController>().getUserPassword();
      }
    });
  }

  void _login(AuthController authController, var manualLogin, var otpLogin) async {
    if(signInFormKey.currentState!.validate()){
      var config = Get.find<SplashController>().configModel.content;
      String phone = ValidationHelper.getValidPhone(authController.countryDialCode + _emailController.text.trim(), withCountryCode: true);

      if(authController.selectedLoginMedium == LoginMedium.otp || (manualLogin == 0 && otpLogin == 1)){
        SendOtpType type = config?.firebaseOtpVerification == 1 ? SendOtpType.firebase : SendOtpType.verification;

        try {
          final status = await authController.sendVerificationCode(
            identity: phone,
            identityType: "phone",
            type: type,
            checkUser: 0,
            fromPage: config?.firebaseOtpVerification == 1 ? "firebase-otp" : "otp-login",
          );
          if(status != null){
            if(status.isSuccess!){
              Get.toNamed(RouteHelper.getVerificationRoute(
                identity: phone,
                identityType: "phone",
                fromPage: config?.firebaseOtpVerification == 1 ? "firebase-otp" : "otp-login",
                firebaseSession: type == SendOtpType.firebase ? status.message : null,
              ));
            } else {
              showCustomSnackBar(status.message.toString().capitalizeFirst);
            }
          }
        } catch (_) {
          authController.resetAuthLoading();
        }
      } else {
        await authController.login(phone != "" ? phone : _emailController.text.trim(), _passwordController.text.trim(), phone != "" ? "phone" : "email");
      }
    }
  }


}

