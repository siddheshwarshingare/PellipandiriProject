// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/constants/commomtextfield.dart';
import 'package:pellipandiri/models/freeregistrationresponsemodel.dart';
import 'package:pellipandiri/models/privacyupdateresponsemodel.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/dateofbirthtextfield.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/views/sevenstepregistration/step1registrationform.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:timer_count_down/timer_controller.dart';
import 'package:timer_count_down/timer_count_down.dart';

class FreeRegistrationScreen extends StatefulWidget {
  const FreeRegistrationScreen({super.key});

  @override
  State<FreeRegistrationScreen> createState() => _FreeRegistrationScreenState();
}

class _FreeRegistrationScreenState extends State<FreeRegistrationScreen> {
  // Form controllers and variables
  final freeRegistrationForm = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final emailIDController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final mobileNumberOTPController = TextEditingController();
  final subCasteController = TextEditingController(text: '');
  final referralCodeController = TextEditingController();

  // State variables
  bool areyouAgree = false;
  final CountdownController _controller = CountdownController(autoStart: true);
  bool enableResend = false;
  bool isMobileOTPSent = false;
  bool isMobileNumberVerified = false;
  bool isReferralCodeValid = false;
  bool isCheckingReferralCode = false;

  // Debounce timer for referral code validation
  Timer? _debounceTimer;

  // Selection variables
  MyDropDownItemModel selectedGender = gendersList.first;
  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;
  String selectedReligionId = '1';
  String selectedCasteId = '';
  String selectedDenominationSubsectCasteId = '';
  String selectedReligionName = '';
  String selectedCasteName = '';
  String selectedDenominationSubsectCasteName = '';

  // Services
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    debugPrint('Free Registration');
  }

  @override
  void dispose() {
    nameController.dispose();
    dateOfBirthController.dispose();
    emailIDController.dispose();
    mobileNumberController.dispose();
    mobileNumberOTPController.dispose();
    subCasteController.dispose();
    referralCodeController.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  // API methods
  Future<void> sendMobileVerificationOTP(String mobile) async {
    var params = {
      "mobile_no": mobile,
      "type": ApiConstants.clientType,
      "lang": ApiConstants.languageId,
      "Screen_key": 'registration',
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.getRegisterotp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SaveRecordResponse2 successResponse = SaveRecordResponse2.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        EasyLoading.showSuccess(successResponse.data?.first.the1 ?? '');
        isMobileOTPSent = true;
        enableResend = false;
        _controller.restart();
        if (mounted) {
          setState(() {});
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> verifyMobileNumberWithOTP(
    String oneTimePassword,
    String mobileNumber,
  ) async {
    var params = {
      "profile_id": mobileNumber,
      "otp": oneTimePassword,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.verifyOtpApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        EasyLoading.showSuccess(successResponse.data?.first.success ?? '');
        setState(() {
          isMobileNumberVerified = true;
        });
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> validateReferralCode(String referralCode) async {
    // Cancel any previous debounce timer

    if (referralCode.isEmpty || referralCode.length < 6) {
      setState(() {
        isReferralCodeValid = false;
        isCheckingReferralCode = false;
      });
      return;
    }

    // Set a debounce timer to wait for user to finish typing
    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      setState(() {
        isCheckingReferralCode = true;
      });

      var params = {
        "user_id": referralCode,
      };

      final authKey = getHmacHashInBase64FromJSON(params);

      try {
        Response baseResponse = await apiService.post(
          ApiConstants.checkReferral,
          {
            "type": ApiConstants.clientType,
            "Authkey": authKey,
            "params": params
          },
        );

        String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
        var successResponse = jsonDecode(responseBody);

        // Check if this is still the current referral code
        if (referralCode == referralCodeController.text) {
          setState(() {
            isCheckingReferralCode = false;
            if (baseResponse.statusCode == 200 &&
                successResponse['status'] == 1 &&
                successResponse['data'] != null &&
                successResponse['data']['user_exists'] == true) {
              isReferralCodeValid = true;
              EasyLoading.showSuccess('Valid referral code!');
            } else {
              isReferralCodeValid = false;
              EasyLoading.showError('Invalid referral code');
            }
          });
        }
      } catch (error) {
        // Only update state if this is still the current referral code
        if (referralCode == referralCodeController.text) {
          setState(() {
            isCheckingReferralCode = false;
            isReferralCodeValid = false;
          });
          EasyLoading.showError('Error validating referral code');
        }
      }
    });
  }

  Future<void> submitFreeRegistration(
    String name,
    MyDropDownItemModel gender,
    String dobday,
    String dobmonth,
    String dobyear,
    String religionId,
    String casteId,
    String denominationsubsect,
    String subcasteId,
    String mobile,
    String email,
    String resendotp,
    String userDateofBirth, {
    required String amcaste,
    required String amreligion,
    String? referralCode,
  }) async {
    var params = {
      "name": name,
      "gender": gender.value,
      "day": dobday,
      "month": dobmonth,
      "year": dobyear,
      "religion": religionId.isEmpty ? '' : religionId,
      "caste": casteId.isEmpty ? '' : casteId,
      "denomination": denominationsubsect,
      "subcaste": subcasteId,
      "mobile": mobile,
      "email": email,
      "resendotp": resendotp,
      "referralcode": isReferralCodeValid ? referralCode ?? '' : '',
      "lang": PPSingletonClass.instance.userLanguageCode == 'en' ? 'en' : 'tel'
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.freeregistration,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      FreeRegistrationResponse successResponse =
          FreeRegistrationResponse.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        nameController.text = '';
        dateOfBirthController.text = '';
        mobileNumberController.text = '';
        emailIDController.text = '';
        referralCodeController.text = '';
        setState(() {
          freeRegistrationForm.currentState!.reset();
        });

        String successMessage =
            'Registration is successful, Registration ID: ${successResponse.data?.first.registerId} Profile ID: ${successResponse.data?.first.profileId}';
        if (isReferralCodeValid &&
            referralCode != null &&
            referralCode.isNotEmpty) {
          successMessage += '\n🎉 Referral bonus applied successfully!';
        }
        EasyLoading.showSuccess(successMessage);

        updatePrivacyInfo(
          name,
          gender,
          dobday,
          dobmonth,
          dobyear,
          religionId,
          casteId,
          subcasteId,
          mobile,
          email,
          resendotp,
          userDateofBirth,
          successResponse.data!.first.registerId!,
          successResponse.data!.first.profileId!,
          denominationsubsect,
          amcaste: amcaste,
          amreligion: amreligion,
        );
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> updatePrivacyInfo(
    String name,
    MyDropDownItemModel gender,
    String dobday,
    String dobmonth,
    String dobyear,
    String religionId,
    String casteId,
    String subcasteId,
    String mobile,
    String email,
    String resendotp,
    String userDateofBirth,
    String registerId,
    String profileId,
    String denomination, {
    required String amcaste,
    required String amreligion,
  }) async {
    var params = {
      "MP": "3",
      "PP": "3",
      "HP": "3",
      "pr_register_id": registerId,
      "pr_profile_id": profileId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.updateprivacy,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      PrivacyUpdateResponseModel successResponse =
          PrivacyUpdateResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        gotoSevenStepRegistrationPage(
          regId: registerId,
          profileId: profileId,
          name: name,
          gender: gender,
          religionID: religionId,
          casteId: casteId,
          subCasteID: subcasteId,
          mobileNumber: mobile,
          emailId: email,
          dateOfBirth: userDateofBirth,
          denomination: denomination,
          amcaste: amcaste,
          amreligion: amreligion,
        );
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  void gotoSevenStepRegistrationPage({
    required String regId,
    required String profileId,
    required String name,
    required MyDropDownItemModel gender,
    required String religionID,
    required String casteId,
    required String subCasteID,
    required String mobileNumber,
    required String emailId,
    required String dateOfBirth,
    required String denomination,
    required String amcaste,
    required String amreligion,
  }) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => Step1RegistrationForm(
          registrationId: regId,
          profileId: profileId,
          userCasteId: casteId,
          userGender: gender,
          userReligionId: religionID,
          userSubCasteId: subCasteID,
          userName: name,
          userEmail: emailId,
          userMobile: mobileNumber,
          userDOB: dateOfBirth,
          userDenominationID: denomination,
          amcaste: amcaste,
          amreligion: amreligion,
        ),
      ),
      (route) => false,
    );
  }

  int dobWidgetKey = Random().nextInt(1000) + 100;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Stack(
          children: [
            // Background gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    appThemeMerunColor,
                    appThemeMerunColor,
                  ],
                ),
              ),
            ),

            // Top wave decoration
            SizedBox(
              height: 250,
              width: double.infinity,
              child: Stack(
                children: [
                  Image.asset(
                    "assets/freeregistrationbg.png",
                    fit: BoxFit.fill,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                  Container(
                    color: Colors.black.withOpacity(0.4),
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ],
              ),
            ),

            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Custom App Bar
                  _buildCustomAppBar(),

                  // Main form content
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 110),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                        child: Container(
                          width: double.infinity,
                          color: Colors.white,
                          child: _buildRegistrationForm(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        // Optional: Add a translucent background for elevation effect
        color: Colors.transparent,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          ),

          const SizedBox(width: 48), // to balance the Row with IconButton
        ],
      ),
    );
  }

  Widget _buildRegistrationForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: freeRegistrationForm,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header section
            // _buildHeaderSection(),
            Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                decoration: BoxDecoration(
                  border: Border.all(color: appThemeMerunColor, width: 1.2),
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Text(
                  AppLocalizations.of(context).freeregistration,
                  style: TextStyle(
                    color: appThemeMerunColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Personal Details Section
            _buildPersonalDetailsSection(),
            const SizedBox(height: 24),

            // Contact Information Section
            _buildContactInfoSection(),
            const SizedBox(height: 24),

            // Referral Code Section
            _buildReferralCodeSection(),
            const SizedBox(height: 24),

            // Terms and Conditions
            // _buildTermsSection(),
            // const SizedBox(height: 32),

            // Register button
            _buildRegisterButton(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            appThemeMerunColor.withOpacity(0.1),
            Colors.purple.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: appThemeMerunColor.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.person_add_rounded,
            size: 48,
            color: appThemeMerunColor,
          ),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context).freeregistration,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: appThemeMerunColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Create your profile to find your perfect match',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalDetailsSection() {
    return _buildSection(
      // title: 'Personal Details',
      // icon: Icons.person_outline,
      children: [
        // Name field
        _buildSectionTitle(AppLocalizations.of(context).name),
        const SizedBox(height: 8),
        CommonTextField(
          controller: nameController,
          hintText: AppLocalizations.of(context).name,
          prefixIcon: Icons.person_outline,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your name';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Gender and DOB
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(AppLocalizations.of(context).gender),
                  const SizedBox(height: 8),
                  _buildGenderSelector(),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(AppLocalizations.of(context).dateofbirth),
                  const SizedBox(height: 8),
                  DateOfBirthField(
                    key: Key(dobWidgetKey.toString()),
                    initialDateTime: DateTime((DateTime.now().year -
                            ((selectedGender == gendersList.first) ? 21 : 18))
                        .toInt()),
                    dOBController: dateOfBirthController,
                    hintText: 'DD-MM-YYYY',
                    enableBorder: _buildEnabledBorder(),
                    focusedBorder: _buildFocusedBorder(),
                    minAge: (selectedGender == gendersList.first) ? 21 : 18,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Religion selection
        _buildSectionTitle(AppLocalizations.of(context).religion),
        // Show error if religion/caste not selected
        if (validateReligionAndCaste() != null)
          // Container(
          //   width: double.infinity,
          //   padding: const EdgeInsets.all(12),
          //   margin: const EdgeInsets.only(bottom: 12),
          //   decoration: BoxDecoration(
          //     color: Colors.red.shade50,
          //     border: Border.all(color: Colors.red.shade300),
          //     borderRadius: BorderRadius.circular(12),
          //   ),
          //   child: Row(
          //     children: [
          //       const Icon(Icons.error_outline, color: Colors.red, size: 18),
          //       const SizedBox(width: 8),
          //       Expanded(
          //         child: Text(
          //           validateReligionAndCaste()!,
          //           style: TextStyle(color: Colors.red.shade700, fontSize: 13),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          const SizedBox(height: 8),
        ReligionSelectionWidget(
          canWeShowAny: false,
          showcaste: true,
          showdeno: (selectedReligionId == '3') ? true : false,
          onSelection: (
            religionId,
            casteId,
            subCasteId,
            religionName,
            casteName,
            subCastename,
          ) {
            selectedReligionId = religionId;
            selectedCasteId = (religionId == '20') ? 'other' : casteId;
            selectedDenominationSubsectCasteId = subCasteId;
            selectedCasteName = casteName;
            selectedReligionName = religionName;
            selectedDenominationSubsectCasteName = subCastename;
            if (mounted) {
              setState(() {});
            }
          },
        ),
      ],
    );
  }

  Widget _buildContactInfoSection() {
    return _buildSection(
      title: 'Contact Information',
      icon: Icons.contact_phone_outlined,
      children: [
        // Mobile number
        _buildSectionTitle(AppLocalizations.of(context).mobileno),
        const SizedBox(height: 8),
        CommonTextField(
          controller: mobileNumberController,
          hintText: AppLocalizations.of(context).mobileno,
          prefixIcon: Icons.phone_android,
          keyboardType: TextInputType.phone,
          maxLength: 10,
          isReadOnly: isMobileNumberVerified,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your mobile number';
            }
            if (value.length != 10) {
              return 'Please enter a valid 10-digit mobile number';
            }
            return null;
          },
          onChanged: (phoneNumber) {
            if (phoneNumber.length == 10) {
              FocusScope.of(context).unfocus();
              if (!isMobileNumberVerified) {
                sendMobileVerificationOTP(phoneNumber);
              }
            }
          },
          suffixIcon: isMobileNumberVerified ? Icons.verified : null,
          suffixIconColor: Colors.green,
        ),
        const SizedBox(height: 16),

        // OTP verification
        if (isMobileOTPSent && !isMobileNumberVerified) ...[
          _buildSectionTitle(
              AppLocalizations.of(context).otp ?? 'OTP Verification'),
          const SizedBox(height: 8),
          CommonTextField(
            controller: mobileNumberOTPController,
            hintText: AppLocalizations.of(context).otp,
            prefixIcon: Icons.lock_outline,
            keyboardType: TextInputType.number,
            maxLength: 6,
            onChanged: (oneTimepassword) {
              if (oneTimepassword.length == 6) {
                FocusScope.of(context).unfocus();
                verifyMobileNumberWithOTP(
                  oneTimepassword,
                  mobileNumberController.text,
                );
              }
            },
          ),
          const SizedBox(height: 8),
          Center(
            child: Countdown(
              controller: _controller,
              seconds: 60,
              build: (BuildContext context, double time) => Text(
                '${time.toStringAsFixed(0)} ${AppLocalizations.of(context).seconds}',
                style: TextStyle(
                  color: appThemeMerunColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onFinished: () {
                setState(() {
                  enableResend = true;
                });
              },
            ),
          ),
          if (enableResend)
            Center(
              child: TextButton.icon(
                onPressed: () {
                  if (mobileNumberController.text.length == 10) {
                    FocusScope.of(context).unfocus();
                    if (!isMobileNumberVerified) {
                      sendMobileVerificationOTP(mobileNumberController.text);
                    }
                  }
                },
                icon: const Icon(Icons.refresh, size: 16),
                label: Text(
                  AppLocalizations.of(context).resend,
                  style: TextStyle(
                    color: appThemeMerunColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          const SizedBox(height: 16),
        ],

        // Email field
        _buildSectionTitle(
            '${AppLocalizations.of(context).emailid} (${'Optional'})'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: emailIDController,
          hintText: AppLocalizations.of(context).emailid,
          prefixIcon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value != null && value.isNotEmpty) {
              if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                  .hasMatch(value)) {
                return 'Please enter a valid email address';
              }
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildReferralCodeSection() {
    return _buildSection(
      title: 'Referral Code (Optional)',
      icon: Icons.card_giftcard,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                appThemeMerunColor.withOpacity(0.1),
                Colors.purple.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: appThemeMerunColor.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.card_giftcard,
                    color: appThemeMerunColor,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Enter a referral code',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: appThemeMerunColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Text(
              //   'If someone referred you, enter their code here to get special benefits',
              //   style: TextStyle(
              //     fontSize: 14,
              //     color: Colors.grey[700],
              //   ),
              // ),
              const SizedBox(height: 16),
              CommonTextField(
                controller: referralCodeController,
                hintText: 'Enter referral code',
                prefixIcon: Icons.confirmation_number,
                textCapitalization: TextCapitalization.characters,
                onChanged: (value) {
                  // Clear previous validation state if text changes
                  if (value.length < 8) {
                    setState(() {
                      isReferralCodeValid = false;
                      isCheckingReferralCode = false;
                    });
                  } else if (value.length == 8) {
                    // Only validate when length is exactly 6 characters
                    validateReferralCode(value);
                  }
                },
                suffixIcon: isCheckingReferralCode
                    ? Icons.refresh
                    : referralCodeController.text.length >= 8 &&
                            isReferralCodeValid
                        ? Icons.check_circle
                        : referralCodeController.text.length >= 8
                            ? Icons.error
                            : null,
                suffixIconColor: isCheckingReferralCode
                    ? Colors.blue
                    : isReferralCodeValid
                        ? Colors.green
                        : referralCodeController.text.length >= 8
                            ? Colors.red
                            : null,
              ),
              if (referralCodeController.text.length >= 8)
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isReferralCodeValid
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isReferralCodeValid ? Icons.check_circle : Icons.error,
                        color: isReferralCodeValid ? Colors.green : Colors.red,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          isReferralCodeValid
                              ? '🎁 Valid referral code!.'
                              : '❌ Invalid referral code. Please check and try again.',
                          style: TextStyle(
                            color: isReferralCodeValid
                                ? Colors.green[700]
                                : Colors.red[700],
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [appThemeMerunColor, appThemeMerunColor.withOpacity(0.8)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: appThemeMerunColor.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // 1. Mobile verification check
            if (!isMobileNumberVerified) {
              EasyLoading.showInfo(
                  AppLocalizations.of(context).pleaseentermobileno);
              return;
            }

            // 2. Form validation
            if (!(freeRegistrationForm.currentState?.validate() ?? false)) {
              EasyLoading.showError(
                  AppLocalizations.of(context).pleasefillrequiredfields);
              return;
            }

            // 3. DOB check
            if (dateOfBirthController.text.isEmpty ||
                dateOfBirthController.text.length < 8) {
              EasyLoading.showError('Please select your Date of Birth');
              return;
            }

            // 4. Religion & Caste Validation
            final religionError = validateReligionAndCaste();
            if (religionError != null) {
              EasyLoading.showError(religionError);
              return;
            }

            // All good → Show consent & submit
            _showConsentDialog(context, () {
              try {
                DateTime tempDate = DateFormat('dd-MMMM-yyyy')
                    .parse(dateOfBirthController.text);

                submitFreeRegistration(
                  nameController.text.trim(),
                  selectedGender,
                  '${tempDate.day}',
                  '${tempDate.month}',
                  '${tempDate.year}',
                  selectedReligionId,
                  selectedCasteId,
                  selectedDenominationSubsectCasteId,
                  subCasteController.text,
                  mobileNumberController.text,
                  emailIDController.text,
                  'no',
                  dateOfBirthController.text,
                  amcaste: selectedCasteName,
                  amreligion: selectedReligionName,
                  referralCode: referralCodeController.text.trim().isNotEmpty
                      ? referralCodeController.text.trim()
                      : null,
                );
              } catch (e) {
                EasyLoading.showError('Invalid date format');
              }
            });
          },
          child: Container(
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.person_add_rounded,
                    color: Colors.white, size: 24),
                const SizedBox(width: 12),
                Text(
                  AppLocalizations.of(context).register,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper Methods
  Widget _buildSection({
    String? title,
    IconData? icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row(
          //   children: [
          //     Icon(
          //       icon,
          //       color: appThemeMerunColor,
          //       size: 20,
          //     ),
          //     const SizedBox(width: 8),
          //     Text(
          //       title ?? '',
          //       style: TextStyle(
          //         fontSize: 16,
          //         fontWeight: FontWeight.w600,
          //         color: appThemeMerunColor,
          //       ),
          //     ),
          //   ],
          // ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: appThemeMerunColor,
      ),
    );
  }

  OutlineInputBorder _buildEnabledBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );
  }

  OutlineInputBorder _buildFocusedBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: appThemeMerunColor, width: 2),
    );
  }

  Widget _buildGenderSelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<MyDropDownItemModel>(
          isExpanded: true,
          value: selectedGender,
          items: gendersList.map((MyDropDownItemModel item) {
            return DropdownMenuItem<MyDropDownItemModel>(
              value: item,
              child: Text(item.label),
            );
          }).toList(),
          onChanged: (MyDropDownItemModel? newValue) {
            if (newValue != null) {
              setState(() {
                selectedGender = newValue;
                dobWidgetKey += 1;
                dateOfBirthController.text = '';
              });
            }
          },
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: appThemeMerunColor,
          ),
        ),
      ),
    );
  }

// ======================== VALIDATION METHOD ========================
  String? validateReligionAndCaste() {
    if (selectedReligionId.isEmpty) {
      return AppLocalizations.of(context).pleaseselectreligion;
    }
    if (selectedCasteId.isEmpty || selectedCasteId == '0') {
      return AppLocalizations.of(context).pleaseselectcaste;
    }
    return null;
  }

  void _showConsentDialog(BuildContext context, VoidCallback onConsentGranted) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: appThemeMerunColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.gavel,
                    color: appThemeMerunColor,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppLocalizations.of(context).concentform,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: appThemeMerunColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Container(
                  height: 200,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(context).sectiontext,
                          style: TextStyle(
                            color: appThemeMerunColor,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          AppLocalizations.of(context).ushodayapvtltd,
                          textAlign: TextAlign.justify,
                          style: const TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 10),
                        RichText(
                          text: TextSpan(
                            text: AppLocalizations.of(context).i,
                            style: const TextStyle(color: Colors.black),
                            children: <TextSpan>[
                              TextSpan(
                                text: nameController.text,
                                style: const TextStyle(
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              TextSpan(
                                text: AppLocalizations.of(context).dob,
                              ),
                              TextSpan(
                                text: dateOfBirthController.text,
                                style: const TextStyle(
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              TextSpan(
                                  text: AppLocalizations.of(context)
                                      .withmobileno),
                              TextSpan(
                                text: mobileNumberController.text,
                                style: const TextStyle(
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              TextSpan(
                                text: AppLocalizations.of(context).herebystate,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          AppLocalizations.of(context).twothreefourfive,
                          style: const TextStyle(fontSize: 14),
                          textAlign: TextAlign.justify,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    onConsentGranted();
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appThemeMerunColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 22),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    AppLocalizations.of(context).iagreeandcontinue,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}



/* 
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/freeregistrationresponsemodel.dart';
import 'package:pellipandiri/models/privacyupdateresponsemodel.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/dateofbirthtextfield.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';

import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/views/sevenstepregistration/step1registrationform.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:timer_count_down/timer_controller.dart';
import 'package:timer_count_down/timer_count_down.dart';
//AppLocalizations.of(context).yes,

class FreeRegistrationScreen extends StatefulWidget {
  const FreeRegistrationScreen({super.key});

  @override
  State<FreeRegistrationScreen> createState() => _FreeRegistrationScreenState();
}

class _FreeRegistrationScreenState extends State<FreeRegistrationScreen> {
  final freeRegistrationForm = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final dateOfBirthController = TextEditingController();

  final emailIDController = TextEditingController();

  final mobileNumberController = TextEditingController();
  final mobileNumberOTPController = TextEditingController();

  final subCasteController = TextEditingController(text: '');

  bool areyouAgree = false;

  final CountdownController _controller = CountdownController(autoStart: true);

  bool enableResend = false;

  bool isMobileOTPSent = false;

  bool isMobileNumberVerified = false;

  MyDropDownItemModel selectedGender = gendersList.first;
  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;

  String selectedReligionId = '1';
  String selectedCasteId = '';
  String selectedDenominationSubsectCasteId = '';

  String selectedReligionName = '';
  String selectedCasteName = '';
  String selectedDenominationSubsectCasteName = '';

  final ApiService apiService = ApiService();

  Future<void> sendMobileVerificationOTP(
    String mobile,
  ) async {
    var params = {
      "mobile_no": mobile,
      "type": ApiConstants.clientType,
      "lang": ApiConstants.languageId,
      "Screen_key": 'registration',
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.getRegisterotp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SaveRecordResponse2 successResponse = SaveRecordResponse2.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        EasyLoading.showSuccess(successResponse.data?.first.the1 ?? '');
        isMobileOTPSent = true;
        enableResend = false;
        _controller.restart();
        if (mounted) {
          setState(() {});
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  Future<void> verifyMobileNumberWithOTP(
    String oneTimePassword,
    String mobileNumber,
  ) async {
    var params = {
      "profile_id": mobileNumber,
      "otp": oneTimePassword,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.verifyOtpApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        EasyLoading.showSuccess(successResponse.data?.first.success ?? '');
        setState(() {
          isMobileNumberVerified = true;
        });
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  Future<void> submitFreeRegistration(
    String name,
    MyDropDownItemModel gender,
    String dobday,
    String dobmonth,
    String dobyear,
    String religionId,
    String casteId,
    String denominationsubsect,
    String subcasteId,
    String mobile,
    String email,
    String resendotp,
    String userDateofBirth, {
    required String amcaste,
    required String amreligion,
  }) async {
    var params = {
      "name": name,
      "gender": gender.value,
      "day": dobday,
      "month": dobmonth,
      "year": dobyear,
      "religion": religionId.isEmpty ? '' : religionId,
      "caste": casteId.isEmpty ? '' : casteId,
      "denomination": denominationsubsect,
      "subcaste": subcasteId,
      "mobile": mobile,
      "email": email,
      "resendotp": resendotp,
      "lang": PPSingletonClass.instance.userLanguageCode == 'en' ? 'en' : 'tel'
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.freeregistration,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      FreeRegistrationResponse successResponse =
          FreeRegistrationResponse.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        nameController.text = '';
        dateOfBirthController.text = '';
        mobileNumberController.text = '';
        emailIDController.text = '';
        setState(() {
          freeRegistrationForm.currentState!.reset();
        });

        EasyLoading.showSuccess(
          'Registration is successful, Registration ID: ${successResponse.data?.first.registerId} Profile ID: ${successResponse.data?.first.profileId}',
        );
        updatePrivacyInfo(
          name,
          gender,
          dobday,
          dobmonth,
          dobyear,
          religionId,
          casteId,
          subcasteId,
          mobile,
          email,
          resendotp,
          userDateofBirth,
          successResponse.data!.first.registerId!,
          successResponse.data!.first.profileId!,
          denominationsubsect,
          amcaste: amcaste,
          amreligion: amreligion,
        );
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  Future<void> updatePrivacyInfo(
    String name,
    MyDropDownItemModel gender,
    String dobday,
    String dobmonth,
    String dobyear,
    String religionId,
    String casteId,
    String subcasteId,
    String mobile,
    String email,
    String resendotp,
    String userDateofBirth,
    String registerId,
    String profileId,
    String denomination, {
    required String amcaste,
    required String amreligion,
  }) async {
    var params = {
      "MP": "3",
      "PP": "3",
      "HP": "3",
      "pr_register_id": registerId,
      "pr_profile_id": profileId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.updateprivacy,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      PrivacyUpdateResponseModel successResponse =
          PrivacyUpdateResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        gotoSevenStepRegistrationPage(
          regId: registerId,
          profileId: profileId,
          name: name,
          gender: gender,
          religionID: religionId,
          casteId: casteId,
          subCasteID: subcasteId,
          mobileNumber: mobile,
          emailId: email,
          dateOfBirth: userDateofBirth,
          denomination: denomination,
          amcaste: amcaste,
          amreligion: amreligion,
        );
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  void gotoSevenStepRegistrationPage({
    required String regId,
    required String profileId,
    required String name,
    required MyDropDownItemModel gender,
    required String religionID,
    required String casteId,
    required String subCasteID,
    required String mobileNumber,
    required String emailId,
    required String dateOfBirth,
    required String denomination,
    required String amcaste,
    required String amreligion,
  }) {
    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => Step1RegistrationForm(
            registrationId: regId,
            profileId: profileId,
            userCasteId: casteId,
            userGender: gender,
            userReligionId: religionID,
            userSubCasteId: subCasteID,
            userName: name,
            userEmail: emailId,
            userMobile: mobileNumber,
            userDOB: dateOfBirth,
            userDenominationID: denomination,
            amcaste: amcaste,
            amreligion: amreligion,
          ),
        ),
        (route) => false);
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Free Registration');
  }

  int dobWidgetKey = Random().nextInt(1000) + 100;

  @override
  Widget build(BuildContext context) {
    var focusedBorder = const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(20.0)),
      borderSide: BorderSide(
        color: Color.fromARGB(
          255,
          144,
          12,
          61,
        ),
      ),
    );

    var enabeldBorder = const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(20.0)),
      borderSide: BorderSide(
        color: Colors.grey,
      ),
    );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const PellipandiriAppBar(),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                key: freeRegistrationForm,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                        width: double.infinity,
                        child: Image.asset(
                          "assets/freeregistrationbg.png",
                          fit: BoxFit.fill,
                        )),
                    Center(
                      child: underLineText(
                        context,
                        AppLocalizations.of(context).freeregistration,
                      ),
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.name,
                      hintText: AppLocalizations.of(context).name,
                      controller: nameController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.47,
                          child: DropDownOption(
                              titleLabel: AppLocalizations.of(context).gender,
                              errorMessage:
                                  AppLocalizations.of(context).pleaseselect,
                              selectedValue: selectedGender,
                              valuesList: gendersList,
                              onChanged: (MyDropDownItemModel newValue) {
                                selectedGender = newValue;
                                dobWidgetKey += 1;
                                dateOfBirthController.text = '';
                                if (mounted) {
                                  setState(() {});
                                }
                              }),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.47,
                          child: DateOfBirthField(
                            key: Key(dobWidgetKey.toString()),
                            initialDateTime: DateTime((DateTime.now().year -
                                    ((selectedGender == gendersList.first)
                                        ? 21
                                        : 18))
                                .toInt()),
                            dOBController: dateOfBirthController,
                            hintText: AppLocalizations.of(context).dateofbirth,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            minAge:
                                (selectedGender == gendersList.first) ? 21 : 18,
                          ),
                        ),
                      ],
                    ),
                    ReligionSelectionWidget(
                      canWeShowAny: false,
                      showcaste: true,
                      showdeno: (selectedReligionId == '3') ? true : false,
                      onSelection: (
                        religionId,
                        casteId,
                        subCasteId,
                        religionName,
                        casteName,
                        subCastename,
                      ) {
                        selectedReligionId = religionId;
                        selectedCasteId =
                            (religionId == '20') ? 'other' : casteId;
                        selectedDenominationSubsectCasteId = subCasteId;
                        debugPrint(
                          'selectedReligionId $selectedReligionId selectedCasteId $selectedCasteId selectedSubCasteId $selectedDenominationSubsectCasteId',
                        );
                        selectedCasteName = casteName;
                        selectedReligionName = religionName;
                        selectedDenominationSubsectCasteName = subCastename;
                        if (mounted) {
                          setState(() {});
                        }
                      },
                    ),
                    // PPFormTextfield(
                    //   type: PPFormTextFieldType.custom,
                    //   hintText: AppLocalizations.of(context).subcaste,
                    //   controller: subCasteController,
                    //   enableBorder: enabeldBorder,
                    //   focusedBorder: focusedBorder,
                    //   isOptionalField: true,
                    // ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.mobilenumber,
                      hintText: AppLocalizations.of(context).mobileno,
                      controller: mobileNumberController,
                      enableBorder: enabeldBorder,
                      maxLength: 10,
                      keyboardType: TextInputType.phone,
                      focusedBorder: focusedBorder,
                      isReadOnly: isMobileNumberVerified,
                      onChanged: (phoneNumber) {
                        debugPrint('Mobile number changed');
                        if (phoneNumber.length == 10) {
                          FocusScope.of(context).unfocus();
                          if (!isMobileNumberVerified) {
                            sendMobileVerificationOTP(phoneNumber);
                          }
                        }
                      },
                    ),
                    (isMobileOTPSent && !isMobileNumberVerified)
                        ? Column(
                            children: [
                              PPFormTextfield(
                                type: PPFormTextFieldType.custom,
                                hintText: AppLocalizations.of(context).otp,
                                controller: mobileNumberOTPController,
                                enableBorder: enabeldBorder,
                                maxLength: 6,
                                keyboardType: TextInputType.number,
                                focusedBorder: focusedBorder,
                                isReadOnly: isMobileNumberVerified,
                                onChanged: (oneTimepassword) {
                                  debugPrint('One Time Password changed');
                                  if (oneTimepassword.length == 6) {
                                    FocusScope.of(context).unfocus();
                                    verifyMobileNumberWithOTP(
                                      oneTimepassword,
                                      mobileNumberController.text,
                                    );
                                  }
                                },
                              ),
                              Countdown(
                                controller: _controller,
                                seconds: 60,
                                build: (BuildContext context, double time) =>
                                    Text(
                                  '${time.toStringAsFixed(0)} ${AppLocalizations.of(context).seconds}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: appThemeMerunColor,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                                // interval: const Duration(milliseconds: 600),
                                onFinished: () {
                                  debugPrint('Timer is done!');
                                  setState(() {
                                    enableResend = true;
                                  });
                                },
                              ),
                              enableResend
                                  ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          AppLocalizations.of(context)
                                              .ididntreceivecode,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            debugPrint('Resend OTP');
                                            if (mobileNumberController
                                                    .text.length ==
                                                10) {
                                              FocusScope.of(context).unfocus();
                                              if (!isMobileNumberVerified) {
                                                sendMobileVerificationOTP(
                                                    mobileNumberController
                                                        .text);
                                              }
                                            }
                                          },
                                          child: Text(
                                            AppLocalizations.of(context).resend,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(
                                                  color: appThemeMerunColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                        ),
                                      ],
                                    )
                                  : const SizedBox.shrink(),
                            ],
                          )
                        : SizedBox.fromSize(),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.email,
                      hintText: AppLocalizations.of(context).emailid,
                      controller: emailIDController,
                      enableBorder: enabeldBorder,
                      keyboardType: TextInputType.emailAddress,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),

                    //Submit button

                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextButton.icon(
                          icon: Icon(
                            Icons.account_circle,
                            color: appThemeYellowBgColor,
                          ),
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(
                              appThemeMerunColor,
                            ),
                            shape:
                                WidgetStateProperty.all<RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                side: BorderSide(
                                  color: appThemeMerunColor,
                                  width: 1,
                                  style: BorderStyle.solid,
                                ),
                              ),
                            ),
                          ),
                          onPressed: () {
                            debugPrint('Create profile tapped');

                            // Check if mobile number is verified first
                            if (isMobileNumberVerified) {
                              // Show the consent form before proceeding
                              _showConsentDialog(context, () {
                                // If consent is granted, proceed with form submission logic

                                if ((freeRegistrationForm.currentState
                                            ?.validate() ??
                                        false) &&
                                    (selectedReligionId.isNotEmpty) &&
                                    (dateOfBirthController.text.length > 4)) {
                                  DateTime tempDate = DateFormat('dd-MMMM-yyyy')
                                      .parse(dateOfBirthController.text);
                                  debugPrint(
                                      'Date of birth ==> ${dateOfBirthController.text}');
                                  debugPrint('Parsed date ==> $tempDate');

                                  var name = nameController.text;
                                  var mobileNumber =
                                      mobileNumberController.text;
                                  var emailId = emailIDController.text;

                                  submitFreeRegistration(
                                    name,
                                    selectedGender,
                                    '${tempDate.day}',
                                    '${tempDate.month}',
                                    '${tempDate.year}',
                                    selectedReligionId,
                                    selectedCasteId,
                                    selectedDenominationSubsectCasteId,
                                    subCasteController.text,
                                    mobileNumber,
                                    emailId,
                                    'no',
                                    dateOfBirthController.text,
                                    amcaste: selectedCasteName,
                                    amreligion: selectedReligionName,
                                  );
                                } else {
                                  EasyLoading.showError(
                                      AppLocalizations.of(context)
                                          .pleasefillalldetials);
                                }
                              });
                            }
                          },
                          // onPressed: () {
                          //   debugPrint('Create profile tapped');
                          //   if (isMobileNumberVerified) {

                          //     if ((freeRegistrationForm.currentState
                          //                 ?.validate() ??
                          //             false) &&
                          //         (selectedReligionId.isNotEmpty) &&
                          //         (dateOfBirthController.text.length > 4)) {
                          //       DateTime tempDate =
                          //           DateFormat('dd-MMMM-' 'yyyy')
                          //               .parse(dateOfBirthController.text);
                          //       debugPrint(
                          //         'Date of birth controller ==> ${dateOfBirthController.text}',
                          //       );
                          //       debugPrint(
                          //         'tempDate ==> $tempDate day ${tempDate.day} month  ${tempDate.month} year ${tempDate.year}',
                          //       );

                          //       var name = nameController.text;
                          //       var mobileNumber = mobileNumberController.text;
                          //       var emailId = emailIDController.text;
                          //       submitFreeRegistration(
                          //         name,
                          //         selectedGender,
                          //         '${tempDate.day}',
                          //         '${tempDate.month}',
                          //         '${tempDate.year}',
                          //         selectedReligionId,
                          //         selectedCasteId,
                          //         selectedDenominationSubsectCasteId,
                          //         subCasteController.text,
                          //         mobileNumber,
                          //         emailId,
                          //         'no',
                          //         dateOfBirthController.text,
                          //         amcaste: selectedCasteName,
                          //         amreligion: selectedReligionName,
                          //       );
                          //     } else {
                          //       EasyLoading.showError(
                          //           AppLocalizations.of(context)
                          //               .pleasefillalldetials);
                          //     }
                          //   } else {
                          //     EasyLoading.showError(AppLocalizations.of(context)
                          //         .pleasefillalldetials);
                          //   }
                          // },

                          label: Text(
                            AppLocalizations.of(context).submit,
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: appThemeYellowBgColor,
                                ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showConsentDialog(BuildContext context, VoidCallback onConsentGranted) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Center(
              child: Text(
            AppLocalizations.of(context).concentform,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: appThemeMerunColor,
                decoration: TextDecoration.underline),
          )),
          actions: [
            Center(
              child: PPCTextButton(
                titleText: AppLocalizations.of(context).iagreeandcontinue,
                onClick: () async {
                  onConsentGranted();
                  Navigator.of(context).pop();
                },
                titleColor: appThemeYellowBgColor,
                borderColor: appThemeYellowBgColor,
                bgColor: appThemeMerunColor,
              ),
            ),
            // Center(
            //   child: ElevatedButton(
            //     onPressed: () {
            //       // If the user clicks 'I consent', proceed with form submission
            //       onConsentGranted();
            //       Navigator.of(context).pop(); // Close the dialog
            //     },
            //     child: const Text('I Agree & Continue'),
            //   ),
            // ),
          ],
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context).sectiontext,
                  // "Under section 6(1)5 of Digital Personal Data Protection (DPDP) Act,2023.",
                  style: TextStyle(
                    color: appThemeMerunColor,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 10),
                Text(
                  AppLocalizations.of(context).ushodayapvtltd,
                  // "Ushodaya Enterprises Private Limited (www.eenadupellipandiri.net)",
                  textAlign: TextAlign.justify,
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    text: AppLocalizations.of(context).i,
                    style: const TextStyle(color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                          text: nameController.text,
                          style: const TextStyle(
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                      TextSpan(
                        text: AppLocalizations.of(context).dob,
                      ),
                      TextSpan(
                          text: dateOfBirthController.text,
                          style: const TextStyle(
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                      TextSpan(text: AppLocalizations.of(context).withmobileno),
                      TextSpan(
                          text: mobileNumberController.text,
                          style: const TextStyle(
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                      const TextSpan(text: ''),
                      TextSpan(
                          text:
                              // ' ,hereby state that I have read the notice for consent issued by Eenadu Pellipandiri u/s 5 r/s 6(3) of DPDP Act, as I intended to subscribe to Eenadu Pellipandiri services. \n'),
                              AppLocalizations.of(context).herebystate),
                    ],
                  ),
                ),
                Text(
                  AppLocalizations.of(context).twothreefourfive,
                  style: const TextStyle(fontSize: 14),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 10),
                // ElevatedButton(
                //   onPressed: () {
                //     // If the user clicks 'I consent', proceed with form submission
                //     onConsentGranted();
                //     Navigator.of(context).pop(); // Close the dialog
                //   },
                //   child: const Text('I Agree & Continue'),
                // ),
              ],
            ),
          ),
        );
      },
    );
  }
}
*/