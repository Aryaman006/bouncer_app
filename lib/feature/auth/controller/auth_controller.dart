import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

class AuthController extends GetxController implements GetxService {
  final AuthRepo authRepo;
  AuthController({required this.authRepo});

  bool? _isLoading = false;
  bool _isResendLoading = false;
  final bool _notification = true;

  bool _isNumberLogin = false;
  bool get isNumberLogin => _isNumberLogin;

  bool? get isLoading => _isLoading;
  bool get isResendLoading => _isResendLoading;
  bool? get notification => _notification;

  bool? _isActiveRememberMe =false ;
  bool? get isActiveRememberMe => _isActiveRememberMe;

  String _verificationCode = '';
  String get verificationCode => _verificationCode;

  bool _isWrongOtpSubmitted = false;
  bool get isWrongOtpSubmitted => _isWrongOtpSubmitted;

  LoginMedium _selectedLoginMedium = LoginMedium.manual;
  LoginMedium get selectedLoginMedium => _selectedLoginMedium;

  var countryDialCode= "+880";

  Future<void> login(String emailOrPhone, String password, String type) async {
    _isLoading = true;
    update();
    Response? response = await authRepo.login(emailOrPassword: emailOrPhone, password: password, type: type);
    if (response!.statusCode == 200  && response.body['response_code']=='auth_login_200'){
      if (isActiveRememberMe!) {
        authRepo.saveUserNumberAndPassword(emailOrPhone, password);
      } else {
        authRepo.clearUserNumberAndPassword();
      }
      authRepo.saveUserToken(response.body['content']["token"]);
      await Get.find<UserProfileController>().getProviderInfo();
      await authRepo.updateToken();
      _navigateAfterLogin();
      Get.find<SplashController>().updateLanguage(true);
      showCustomSnackBar("successfully_logged_in".tr, type: ToasterMessageType.success);
      _isLoading = false;
      update();
    }
    else if((response.body['response_code']=='unverified_email_401' || response.body['response_code']=='unverified_phone_401') && response.statusCode==401){

      var config = Get.find<SplashController>().configModel.content;
      SendOtpType sendOtpType = (type == "phone" && config?.firebaseOtpVerification == 1) ? SendOtpType.firebase : SendOtpType.verification;

      await Get.find<AuthController>().sendVerificationCode(identity:  emailOrPhone , identityType: type, type: sendOtpType, fromPage: "verification").then((status){
        if(status !=null){
          if(status.isSuccess!){
            Get.toNamed(RouteHelper.getVerificationRoute(
              identity: emailOrPhone,identityType: type,
              fromPage: "verification",
              firebaseSession: sendOtpType == SendOtpType.firebase ? status.message : null,
            ));
          }else{
            showCustomSnackBar(status.message.toString().capitalizeFirst);
          }
          _isLoading = false;
          update();
        }
      });

    }
    else if(response.statusCode == 401 && response.body['response_code'] == "account_disabled_401"){
      showCustomSnackBar(
        icon:Images.userBlock,
        toasterTitle: 'account_blocked_notice'.tr ,
        response.body['message'].toString().capitalizeFirst??response.statusText,
      );
      _isLoading = false;
      update();
    }
    else{
      showCustomSnackBar(
        response.body['message'].toString().capitalizeFirst??response.statusText,
      );
      _isLoading = false;
      update();
    }

  }

  Future<ResponseModel?> sendVerificationCode({required String identity, required String identityType, required SendOtpType type, required String fromPage, bool resendOtp = false, int checkUser = 1}) async {
    ResponseModel? responseModel;
    if(resendOtp) {
      _isResendLoading = true;
      update();
    }
    if(type == SendOtpType.firebase){
      await _sendOtpForFirebaseVerification(identity: identity, identityType:  identityType, resendOtp: resendOtp, fromPage: fromPage);
    } else if(type == SendOtpType.verification){
      responseModel = await _sendOtpForVerificationScreen(identity, identityType, checkUser: checkUser, isResend: resendOtp);
    }else{
      responseModel = await _sendOtpForForgetPassword(identity, identityType, isResend: resendOtp);
    }
    if(resendOtp) {
      _isResendLoading = false;
      update();
    }
    return responseModel;
  }

  Future<ResponseModel> _sendOtpForVerificationScreen(String identity, String identityType, {int checkUser = 1, bool isResend = false}) async {
    if(!isResend) {
      _isLoading = true;
      update();
    }
    try {
      Response  response = await authRepo.sendOtpForVerificationScreen(identity, identityType, checkUser: checkUser);
      if (response.statusCode == 200 && response.body["response_code"]=="default_200") {
        if(!isResend) {
          _isLoading = false;
          update();
        }
        return ResponseModel(true, "");
      } else {
        if(!isResend) {
          _isLoading = false;
          update();
        }
        String responseText = "";
        if(response.statusCode == 500){
          responseText = "Internal Server Error";
        }else{
         responseText = response.body["message"] ?? response.statusText ;
        }
        return ResponseModel(false, responseText);
      }
    } catch (e) {
      if(!isResend) {
        _isLoading = false;
        update();
      }
      return ResponseModel(false, "failed_to_send_otp");
    }
  }


  Future<ResponseModel> _sendOtpForForgetPassword(String identity, String identityType, {bool isResend = false}) async {
    if(!isResend) {
      _isLoading = true;
      update();
    }
    Response response = await authRepo.sendOtpForForgetPassword(identity, identityType);

    if (response.statusCode == 200 && response.body["response_code"]=="default_200") {
      if(!isResend) {
        _isLoading = false;
        update();
      }
      return ResponseModel(true, "");
    } else {
      if(!isResend) {
        _isLoading = false;
        update();
      }
      String responseText = "";
      if(response.statusCode == 500){
        responseText = "Internal Server Error";
      }else{
        responseText = response.body["message"] ?? response.statusText ;
      }
      return ResponseModel(false, responseText);
    }
  }

  Future<void> _sendOtpForFirebaseVerification({required String identity, required  String identityType,  required String fromPage , required bool resendOtp}) async {
    _isLoading = true;
    update();

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: identity,
      verificationCompleted: (PhoneAuthCredential credential) {
        _isLoading = false;
        update();
      },
      verificationFailed: (FirebaseAuthException e) {
        _isLoading = false;
        update();

        if(e.code == 'invalid-phone-number') {
         showCustomSnackBar('please_submit_a_valid_phone_number',type : ToasterMessageType.info);

        }else{
          showCustomSnackBar('${e.message}'.replaceAll('_', ' ').capitalizeFirst);
        }

      },
      codeSent: (String vId, int? resendToken) {
        _isLoading = false;
        update();
        if(!resendOtp) {
          Get.toNamed(RouteHelper.getVerificationRoute(identity:identity, identityType : identityType, fromPage: fromPage, firebaseSession: vId));
        }

      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );

  }


  Future<void> verifyOtpForPhoneOtpLogin(String phone, String otp) async {
    _isLoading = true;
    update();
    try {
      Response? response = await authRepo.verifyOtpForPhoneOtpLogin(phone, otp);

      if (response!.statusCode == 200) {
        final content = response.body['content'];
        if(content != null && content['token'] != null){
          authRepo.saveUserToken(content['token']);
          await Get.find<UserProfileController>().getProviderInfo();

          if(!_isProviderApproved()) {
            _isLoading = false;
            update();
            return;
          }

          await authRepo.updateToken();
          _navigateAfterLogin();
          Get.find<SplashController>().updateLanguage(true);
          showCustomSnackBar("successfully_logged_in".tr, type: ToasterMessageType.success);
        } else {
          showCustomSnackBar("login_failed".tr);
        }
      } else {
        ResponseModel responseModel = _checkWrongOtp(response);
        showCustomSnackBar(responseModel.message.toString().capitalizeFirst);
      }
    } catch (e) {
      showCustomSnackBar("login_failed".tr);
    }
    _isLoading = false;
    update();
  }

  Future<void> verifyFirebaseOtpForLogin({String? session, String? phone, String? code}) async {
    _isLoading = true;
    update();
    try {
      Response response = await authRepo.verifyOtpForFirebaseOtpLogin(session: session, phone: phone, code: code);

      if (response.statusCode == 200) {
        final content = response.body['content'];
        if(content != null && content['token'] != null){
          authRepo.saveUserToken(content['token']);
          await Get.find<UserProfileController>().getProviderInfo();

          if(!_isProviderApproved()) {
            _isLoading = false;
            update();
            return;
          }

          await authRepo.updateToken();
          _navigateAfterLogin();
          Get.find<SplashController>().updateLanguage(true);
          showCustomSnackBar("successfully_logged_in".tr, type: ToasterMessageType.success);
        } else {
          showCustomSnackBar("login_failed".tr);
        }
      } else {
        ResponseModel responseModel = _checkWrongOtp(response);
        showCustomSnackBar(responseModel.message.toString().capitalizeFirst);
      }
    } catch (e) {
      showCustomSnackBar("login_failed".tr);
    }
    _isLoading = false;
    update();
  }

  void _navigateAfterLogin() {
    final bool setupDone =
        authRepo.sharedPreferences.getBool('initial_setup_done') ?? false;
    if (setupDone) {
      Get.offAllNamed(RouteHelper.initial);
    } else {
      Get.offAllNamed(RouteHelper.firstTimeSetup);
    }
  }

  /// Checks if the logged-in provider is approved and not suspended.
  /// Clears shared data and shows an appropriate message if not.
  /// Returns true if the provider is allowed to proceed.
  bool _isProviderApproved() {
    final providerInfo = Get.find<UserProfileController>().providerModel?.content?.providerInfo;
    if (providerInfo?.isSuspend == 1) {
      authRepo.clearSharedData();
      showCustomSnackBar(
        'account_suspended'.tr,
        icon: Images.userBlock,
        toasterTitle: 'account_blocked_notice'.tr,
      );
      return false;
    }
    if (providerInfo?.isApproved != 1) {
      authRepo.clearSharedData();
      showCustomSnackBar(
        'account_pending_approval'.tr,
        icon: Images.userBlock,
        toasterTitle: 'account_blocked_notice'.tr,
      );
      return false;
    }
    return true;
  }

  Future<ResponseModel>  verifyOtpForVerificationScreen(String identity,  String identityType, String otp,) async {
    _isLoading = true;
    update();
    Response? response = await authRepo.verifyOtpForVerificationScreen(identity,identityType,otp);
    ResponseModel responseModel;
    if (response!.statusCode == 200 && response.body['response_code']=="default_200") {
      responseModel = ResponseModel(true, response.body["message"]);
    } else {
     responseModel = _checkWrongOtp(response);
    }
    _isLoading = false;
    update();
    return responseModel;
  }


  Future<ResponseModel> verifyOtpForForgetPasswordScreen(String identity, String identityType, String otp) async {
    _isLoading = true;
    update();
    Response response = await authRepo.verifyOtpForForgetPassword(identity, identityType, otp);

    ResponseModel responseModel;
    if (response.statusCode==200 &&  response.body['response_code'] == 'default_200') {
      _isLoading = false;
      update();
      responseModel = ResponseModel(true, "successfully_verified");
    }else{
      responseModel = _checkWrongOtp(response);
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  Future<ResponseModel>  verifyOtpForFirebaseOtp({String? session, String? phone, String? code }) async {
    _isLoading = true;
    update();
    Response response = await authRepo.verifyOtpForFirebaseOtpLogin(session: session, phone: phone, code: code);
    ResponseModel responseModel;
    if (response.statusCode == 200) {

      responseModel =  ResponseModel(true, "successfully_verified");
    } else {
      responseModel = _checkWrongOtp(response);
    }
    _isLoading = false;
    update();
    return responseModel;
  }


  Future<void> resetPassword(String identity,String identityType, String otp, String password, String confirmPassword,  int isFirebaseOtp) async {
    _isLoading = true;
    update();
    Response? response = await authRepo.resetPassword(identity,identityType, otp, password, confirmPassword, isFirebaseOtp);

    if (response!.statusCode == 200 && response.body['response_code']=="default_password_reset_200") {
      Get.offNamed(RouteHelper.signIn);
      showCustomSnackBar('password_changed_successfully'.tr, type: ToasterMessageType.success);
    } else {
      showCustomSnackBar(response.statusText);
    }
    _isLoading = false;
    update();
  }

  Future removeUser() async {
    _isLoading = true;
    update();
    Response response = await authRepo.deleteUser();
    _isLoading = false;
    if(response.statusCode == 200){
      showCustomSnackBar('your_account_remove_successfully'.tr,  type: ToasterMessageType.success);
      Get.find<AuthController>().clearSharedData();
      Get.offAllNamed(RouteHelper.getSignInRoute(RouteHelper.splash));
    }else{
      Get.back();
      ApiChecker.checkApi(response);
    }
  }

  void toggleSelectedLoginMedium({required LoginMedium loginMedium, bool isUpdate = true}) {
    _selectedLoginMedium = loginMedium;
    if(isUpdate) {
      update();
    }
  }

  void toggleIsNumberLogin ({bool? value, bool isUpdate = true}){
    if(value == null){
      _isNumberLogin = !_isNumberLogin;
    }else{
      _isNumberLogin = value;
    }
    initCountryCode();
    if(isUpdate){
      update();
    }
  }

  ResponseModel _checkWrongOtp (Response response){
    if (verificationCode.length == 6 && response.statusCode == 403){
      _isWrongOtpSubmitted = true;
    }
    String responseText = "";
    if(response.statusCode == 500){
      responseText = "Internal Server Error";
    }else{
      responseText = response.body["message"] ?? "verification_failed".tr ;
    }
    return ResponseModel(false, responseText);
  }




  void updateVerificationCode(String query) {
    _verificationCode = query;
    _isWrongOtpSubmitted = false;
    update();
  }

  void updateWrongVerificationCodeStatus({bool value = false, bool shouldUpdate = false}){
    _isWrongOtpSubmitted = value;
    if(shouldUpdate){
      update();
    }
  }

  bool isNotificationActive() {
    return authRepo.isNotificationActive();

  }

  void toggleNotificationSound(){
    authRepo.toggleNotificationSound(!isNotificationActive());
    update();
  }

  bool isLoggedIn() {
    return authRepo.isLoggedIn();
  }

  bool clearSharedData() {
    return authRepo.clearSharedData();
  }

  void toggleRememberMe() {
    _isActiveRememberMe = !_isActiveRememberMe!;
    authRepo.setRememberMeValue(_isActiveRememberMe!);
    update();
  }

  bool? getRememberMeValue() {
    return authRepo.getRememberMeValue();
  }

  String getUserNumber() {
    return authRepo.getUserNumber();
  }

  String getUserPassword() {
    return authRepo.getUserPassword();
  }

  Future<void> updateToken() async {
    await authRepo.updateToken();
  }

  void unsubscribeToken() async {
    await authRepo.unsubscribeToken();
  }

  void resetAuthLoading() {
    _isLoading = false;
    _isResendLoading = false;
    update();
  }

  void initCountryCode({String? countryCode}){
    countryDialCode = countryCode ?? CountryCode.fromCountryCode(Get.find<SplashController>().configModel.content?.countryCode ?? "BD").dialCode ?? "+880";
  }
}