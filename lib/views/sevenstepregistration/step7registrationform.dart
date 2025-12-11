// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:http/http.dart';
import 'package:hyperkyc_flutter/hyperkyc_config.dart';
import 'package:hyperkyc_flutter/hyperkyc_result.dart';
import 'package:hyperkyc_flutter/hyperkyc_flutter.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getaadhardetailsresponsemodel.dart';
import 'package:pellipandiri/models/getidproofimagesresponsemodel.dart';
import 'package:pellipandiri/models/sendotpresponsemodel.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/models/uploadimageresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/uploadattachmentwidget.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilesections.dart';
import 'package:pellipandiri/views/popups/dosanddontspopup.dart';
import 'package:pellipandiri/views/sevenstepregistration/sevenstepregistraionsuccesspage.dart';
import 'package:pellipandiri/views/sevenstepregistration/sevenstepregistrationscreen.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';
// AppLocalizations.of(context).aboutus

class Step7RegistrationForm extends StatefulWidget {
  final String registrationId;
  final String profileId;
  final MyDropDownItemModel userGender;
  final String userReligionId;
  final String userCasteId;
  final String userSubCasteId;
  final String userName;
  final String userMobile;
  final String userEmail;
  final String userDOB;
  const Step7RegistrationForm({
    super.key,
    required this.registrationId,
    required this.profileId,
    required this.userGender,
    required this.userReligionId,
    required this.userCasteId,
    required this.userSubCasteId,
    required this.userName,
    required this.userMobile,
    required this.userEmail,
    required this.userDOB,
  });
  @override
  State<Step7RegistrationForm> createState() => _Step7RegistrationFormState();
}

class _Step7RegistrationFormState extends State<Step7RegistrationForm> {
  final ApiService apiService = ApiService();

  final mobileController = TextEditingController();

  @override
  void initState() {
    super.initState();
    debugPrint('Step7RegistrationForm');
    mobileController.text = widget.userMobile;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getIDProofsList();
    });
  }

  File? _userPhoto;

  File? _idProof2Front;
  File? _idProof2Back;

  void gotobeforeloginhome() {
    Navigator.of(context)
        .pushNamedAndRemoveUntil(AppRoutes().beforeLoginMain, (route) => false);
  }

  final registrationForm = GlobalKey<FormState>();

  bool acceptedTC = false;

  bool acceptedNotifications = false;

  bool selectAll = false;

  String? selectedIdProofType;

  List<String> idProofTypessList = [];
  List<IDProofModel> idProofTypess = [];

  String getIdProofId(String idname) {
    for (var idproof in idProofTypess) {
      if (idproof.idmstName == idname) {
        return idproof.idmstId ?? '';
      }
    }
    return '';
  }

  Future<void> getIDProofsList() async {
    var params = {
      "MEMID": widget.registrationId,
      "PROFID": widget.registrationId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();

      Response baseResponse = await apiService.post(
        ApiConstants.getidprooflistApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetIdProofListResponseModel successResponse =
          GetIdProofListResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        List<IDProofModel> listOfDocs = successResponse.data ?? [];
        if (listOfDocs.isNotEmpty) {
          idProofTypess = listOfDocs;
          idProofTypessList =
              listOfDocs.map((product) => product.idmstName ?? '').toList();
          selectedIdProofType = idProofTypessList.first;
          if (mounted) {
            setState(() {});
          }

          getExistingAadharDetails();
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  Future<void> getExistingAadharDetails() async {
    var params = {
      "rid": widget.registrationId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();

      Response baseResponse = await apiService.post(
        ApiConstants.getaadhardetails,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetAadharDetailsResponseModel successResponse =
          GetAadharDetailsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (successResponse.data?.isNotEmpty ?? false) {
          AadharData? aadharData = successResponse.data?.first;
          maskedAadharNumber = aadharData?.hypaadharno ?? '';
          if (mounted) {
            setState(() {});
          }
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  String maskedAadharNumber = '';
  HyperKycResult? hyperKycResult;

  void openHyperVergeLink() async {
//  Create HyperKycConfig instance using `HyperKycConfig.fromAppIdAppKey` (less secure)
    var hyperKycConfig = HyperKycConfig.fromAppIdAppKey(
      appId: '1j6dob', //  Get this from Hyperverge team
      appKey: '3nzs1jlr91svdsy4c9ol', //  Get this from Hyperverge team
      workflowId:
          'standalone_digilocker', //  Get workflow-id from Hyperverge dashboard
      transactionId: const Uuid().v1(),
    );
    //  Launch HyperKYC using launch() function
    hyperKycResult = await HyperKyc.launch(
      hyperKycConfig: hyperKycConfig,
    ); // Please contact Hyperverge team to understand how to process HyperKycResult

    debugPrint('hyperKycResult $hyperKycResult ${hyperKycResult?.details}');
    String? status = hyperKycResult?.status?.value;
    switch (status) {
      case 'auto_approved':
        // workflow successful
        debugPrint('workflow successful - auto approved');
        setState(() {
          maskedAadharNumber =
              hyperKycResult?.details?['digilocker_maskedAadhaarNumber'];
        });
        break;
      case 'auto_declined':
        // workflow successful
        debugPrint('workflow successful - auto declined');
        EasyLoading.showError('Digiloker KYC Status: auto_declined');
        break;
      case 'needs_review':
        // workflow successful
        debugPrint('workflow successful - needs review');
        EasyLoading.showError('Digiloker KYC Status: needs_review');
        break;
      case 'error':
        // failure
        debugPrint('failure');
        EasyLoading.showError('Digiloker KYC Status: failure');
        break;
      case 'user_cancelled':
        // user cancelled
        debugPrint('user cancelled');
        EasyLoading.showError('Digiloker KYC Status: user cancelled');
        break;
      default:
        debugPrint('contact HyperVerge for more details');
        EasyLoading.showError('Digiloker KYC Status: contact HyperVerge');
        break;
    }
  }

  Future<void> updateHyperKycResultsToApi({
    required HyperKycResult? hyperKycResult,
  }) async {
    if (hyperKycResult != null) {
      var params = {
        "hypprofid": widget.profileId,
        "hypregid": widget.registrationId,
        "hypaadharno":
            hyperKycResult.details!['digilocker_maskedAadhaarNumber'],
        "hypname": hyperKycResult.details!['digilocker_name'],
        "hypaddress": hyperKycResult.details!['digilocker_address'],
        "hypcity": hyperKycResult.details!['digilocker_city'],
        "hypdistrict": hyperKycResult.details!['digilocker_district'],
        "hypstate": hyperKycResult.details!['digilocker_state'],
        "hypcountry": hyperKycResult.details!['digilocker_country'],
        "hypgender": hyperKycResult.details!['digilocker_gender'],
        "hypdob": hyperKycResult.details!['digilocker_maskedAadhaarNumber'],
        "hypimgpath": hyperKycResult.details!['digilocker_dob'],
        "lang": ApiConstants.languageId,
      };

      try {
        final ApiService apiService = ApiService();

        Response baseResponse = await apiService.post(
          ApiConstants.inserthypdata,
          {"type": '', "Authkey": '', "params": params},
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
          if (_userPhoto != null) {
            uploadPhotoToServer(
              userPhoto: _userPhoto!,
            );
          } else {
            EasyLoading.showError(
              '${AppLocalizations.of(context).pleaseselect} ${AppLocalizations.of(context).bride} / ${AppLocalizations.of(context).groom} ${AppLocalizations.of(context).photo}',
            );
          }
        } else {
          EasyLoading.dismiss();
          EasyLoading.showError(
            successResponse.errorDetails?.first.errorDescription ?? "API Error",
          );
        }
      } on AppException catch (error) {
        EasyLoading.dismiss();
        EasyLoading.showError(
          error.toString(),
        );
      }
    } else {
      if (_userPhoto != null) {
        uploadPhotoToServer(
          userPhoto: _userPhoto!,
        );
      } else {
        gotoNextPage();
      }
    }
  }

  Future<void> updateIDProofPhotos({
    required File idProofPhoto,
    required bool isIDFront,
    required String idType,
  }) async {
    final bytes = File(idProofPhoto.path).readAsBytesSync();
    String base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";

    var params = {
      "image": base64Image,
      "img": isIDFront ? '5' : '6',
      'profile_id': widget.profileId,
      'id_type': idType,
      "lang": ApiConstants.languageId,
    };

    try {
      final ApiService apiService = ApiService();

      Response baseResponse = await apiService.post(
        ApiConstants.imageuploadApp,
        {"type": '', "Authkey": '', "params": params},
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
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  void uploadPhotoToServer({
    required File userPhoto,
  }) async {
    final ApiService apiService = ApiService();
    EasyLoading.show();
    final bytes = File(userPhoto.path).readAsBytesSync();
    String base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";

    var params = {
      "image": base64Image,
      "img": '1',
      'id_type': '0',
      'profile_id': widget.profileId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    debugPrint(' bpid ${widget.profileId}');
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.imageuploadApp,
        {"type": '', "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UploadImageResponseModel successResponse =
          UploadImageResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint(
          'Success Response ${successResponse.data?.first.prPhotoPath ?? ''}',
        );
        if (successResponse.data?.first.upload == '1') {
          gotoNextPage();
        } else {
          EasyLoading.showInfo(successResponse.data?.first.prMessage ?? '');
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  Future<void> sendOTPSuccProfile(
    String profileId,
  ) async {
    var params = {
      "profile_id": profileId,
      "Screen_key": 'regsucc',
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.sendOTP,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SendOtpResponseModel successResponse = SendOtpResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();

      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        debugPrint(
            "[-df,hdlkfgjdlkfgjdlkgjdlkfdjkghljkfhg,dkljfghkljsdfghlsdjkfdfkljgh77777777777777777]");
        // setState(() {
        //   userRegistrationId = successResponse.data?.first.registerId ?? '';
        //   userProfileId = successResponse.data?.first.profileId ?? '';
        //   oneTimePassword = successResponse.data?.first.otp ?? '';
        //   // usernameController.text = 'EP281993 - $oneTimePassword';
        //   isOTPSent = true;
        //   enableResend = false;
        //   _controller.restart();
        // });
        // } else {
        //   EasyLoading.showError(
        //     successResponse.errorDetails?.first.errorDescription ?? "API Error",
        //   );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  void gotoNextPage() {
    // sendOTPSuccProfile()
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => SevenStepRegistrationSuccessPage(
          profileId: widget.profileId,
          name: widget.userName,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const PellipandiriRegistrationAppBar(currentStep: 7),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Form(
                key: registrationForm,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: kDefaultPadding),

                    // Header text
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12.0, horizontal: 16.0),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: AppLocalizations.of(context)
                                  .trytofillallthedetailsitwillevaluteyourprofile,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey.shade700,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: kDefaultPadding),

                    // Section title
                    Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color:
                                Theme.of(context).primaryColor.withOpacity(0.5),
                            width: 1.0,
                          ),
                        ),
                      ),
                      child: formSectionTitle(
                          AppLocalizations.of(context).photosdocumentsuploads,
                          context),
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    // Dos and Don'ts button
                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: DosAndDontsTextButton(
                          title: AppLocalizations.of(context)
                              .dosanddontsforuploadingphotos,
                          onClick: () {
                            debugPrint('Dos and Donts popup tapped');
                            showDialog(
                                context: context,
                                builder: (context) {
                                  return const DonsAndDontsImagePopUp();
                                });
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: kDefaultPadding),

                    // User photo upload section
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${AppLocalizations.of(context).upload} ${AppLocalizations.of(context).bride} / ${AppLocalizations.of(context).groom} ${AppLocalizations.of(context).photo}',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 12.0),
                          UploadAttchmentWidget(
                            labelText: AppLocalizations.of(context).choosefile,
                            capturePhoto: false,
                            onClick: (file) {
                              debugPrint('Choose file tapped ${file?.path}');
                              setState(() {
                                _userPhoto = file;
                              });
                            },
                          ),
                          const SizedBox(height: 8.0),
                          if (_userPhoto != null)
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth:
                                      0.8 * MediaQuery.of(context).size.width,
                                  maxHeight:
                                      0.25 * MediaQuery.of(context).size.height,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: Image.file(
                                    _userPhoto!,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    const SizedBox(height: kDefaultPadding),

                    // ID Proof Type 1 Section
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        children: [
                          Text(
                            '${AppLocalizations.of(context).idprooftype}-1',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: kDefaultPadding / 2),

                          // Aadhar verification section
                          (maskedAadharNumber.length > 5)
                              ? Center(
                                  child: Column(
                                    children: [
                                      Text(
                                        '${AppLocalizations.of(context).aadharnumber}*',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                      Container(
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 8.0),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12.0, horizontal: 16.0),
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade200,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          border: Border.all(
                                            color: Colors.grey.shade400,
                                            width: 1.0,
                                          ),
                                        ),
                                        child: Text(
                                          maskedAadharNumber,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: Colors.black87,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 1.2,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Container(
                                  padding: const EdgeInsets.all(16.0),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade50,
                                    borderRadius: BorderRadius.circular(8.0),
                                    border:
                                        Border.all(color: Colors.blue.shade200),
                                  ),
                                  child: RichText(
                                    textAlign: TextAlign.center,
                                    text: TextSpan(
                                      children: <TextSpan>[
                                        TextSpan(
                                          recognizer: TapGestureRecognizer()
                                            ..onTap =
                                                () => openHyperVergeLink(),
                                          text: AppLocalizations.of(context)
                                              .clickheretoverifyyouraadharthroughdigilocker,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.blue.shade800,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ),

                    const SizedBox(height: kDefaultPadding),

                    // ID Proof Type 2 Section
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              '${AppLocalizations.of(context).idprooftype}-2',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                          const SizedBox(height: kDefaultPadding / 2),

                          // ID Proof type dropdown
                          StringsDropDownWidget(
                            selectedValue: selectedIdProofType,
                            titleLabel:
                                '${AppLocalizations.of(context).bride} / ${AppLocalizations.of(context).groom} ${AppLocalizations.of(context).idproof}',
                            valuesList: idProofTypessList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (String? newValue) {
                              setState(() {
                                selectedIdProofType = newValue!;
                              });
                            },
                          ),

                          const SizedBox(height: 8.0),

                          // Size restriction note
                          Container(
                            padding: const EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: Colors.yellow.shade50,
                              borderRadius: BorderRadius.circular(4.0),
                              border: Border.all(color: Colors.yellow.shade200),
                            ),
                            child: Text(
                              '(${AppLocalizations.of(context).youneedtouploadphotowithinsizejpegjpgandpngonlyallowed})',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Colors.black87,
                                    fontStyle: FontStyle.italic,
                                  ),
                            ),
                          ),

                          const SizedBox(height: kDefaultPadding),

                          // Front side upload
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${AppLocalizations.of(context).frontside} *',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              const SizedBox(height: 8.0),
                              UploadAttchmentWidget(
                                labelText:
                                    AppLocalizations.of(context).choosefile,
                                capturePhoto: false,
                                onClick: (file) {
                                  debugPrint(
                                      'Choose file tapped ${file?.path}');
                                  if (file != null) {
                                    setState(() {
                                      _idProof2Front = file;
                                    });
                                    updateIDProofPhotos(
                                      idProofPhoto: _idProof2Front!,
                                      isIDFront: true,
                                      idType: selectedIdProofType ?? '',
                                    );
                                  }
                                },
                              ),
                              const SizedBox(height: 8.0),
                              if (_idProof2Front != null)
                                Container(
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxWidth: 0.8 *
                                          MediaQuery.of(context).size.width,
                                      maxHeight: 0.25 *
                                          MediaQuery.of(context).size.height,
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: Image.file(
                                        _idProof2Front!,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),

                          const SizedBox(height: kDefaultPadding),

                          // Back side upload
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${AppLocalizations.of(context).backside} *',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              const SizedBox(height: 8.0),
                              UploadAttchmentWidget(
                                labelText:
                                    AppLocalizations.of(context).choosefile,
                                capturePhoto: false,
                                onClick: (file) {
                                  debugPrint(
                                      'Choose file tapped ${file?.path}');
                                  if (file != null) {
                                    setState(() {
                                      _idProof2Back = file;
                                    });
                                    updateIDProofPhotos(
                                      idProofPhoto: _idProof2Back!,
                                      isIDFront: false,
                                      idType: selectedIdProofType ?? '',
                                    );
                                  }
                                },
                              ),
                              const SizedBox(height: 8.0),
                              if (_idProof2Back != null)
                                Container(
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxWidth: 0.8 *
                                          MediaQuery.of(context).size.width,
                                      maxHeight: 0.25 *
                                          MediaQuery.of(context).size.height,
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: Image.file(
                                        _idProof2Back!,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    // Dos and Don'ts for documents
                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: DosAndDontsTextButton(
                          title: AppLocalizations.of(context)
                              .dosanddontsforuploadingdocuments,
                          onClick: () {
                            debugPrint('Dos and Donts popup tapped');
                            showDialog(
                                context: context,
                                builder: (context) {
                                  return const DonsAndDontsIDProofPopUp();
                                });
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: kDefaultPadding),

                    // Other ways to upload
                    Container(
                      padding: const EdgeInsets.all(4.0),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: otherWaysToUpload(context),
                    ),

                    const SizedBox(height: kDefaultPadding),

                    // Terms and conditions section
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        children: [
                          // Select all checkbox
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Checkbox(
                                  value: selectAll,
                                  activeColor: Colors.green,
                                  onChanged: (newValue) {
                                    selectAll = newValue ?? false;
                                    if (selectAll) {
                                      acceptedTC = true;
                                      acceptedNotifications = true;
                                    } else {
                                      acceptedTC = false;
                                      acceptedNotifications = false;
                                    }
                                    setState(() {
                                      debugPrint(
                                        'select All newValue is ==> $selectAll',
                                      );
                                    });
                                  }),
                              Expanded(
                                child: Text(
                                  AppLocalizations.of(context).selectall,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ),
                            ],
                          ),

                          const Divider(),

                          // Terms and conditions checkbox
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 4.0),
                                child: Checkbox(
                                    value: acceptedTC,
                                    activeColor: Colors.green,
                                    onChanged: (newValue) {
                                      acceptedTC = newValue ?? false;
                                      setState(() {
                                        debugPrint(
                                          'acceptedTC newValue is ==> $acceptedTC',
                                        );
                                      });
                                    }),
                              ),
                              Expanded(
                                child: RichText(
                                  text: TextSpan(
                                    text:
                                        '${AppLocalizations.of(context).iconfirmthatalltheprovideddetailsarecorrectandiagreetothe}.',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.normal,
                                        ),
                                    children: <TextSpan>[
                                      TextSpan(
                                        text:
                                            ' ${AppLocalizations.of(context).termsandconditions} ',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.red,
                                            ),
                                      ),
                                      TextSpan(
                                        text: AppLocalizations.of(context).by,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                      TextSpan(
                                        text:
                                            ' ${AppLocalizations.of(context).checkingprivacypolicies}.',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.red,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8.0),

                          // Notifications checkbox
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 4.0),
                                child: Checkbox(
                                    value: acceptedNotifications,
                                    activeColor: Colors.green,
                                    onChanged: (newValue) {
                                      acceptedNotifications = newValue ?? false;
                                      setState(() {
                                        debugPrint(
                                          'acceptedTC newValue is ==> $acceptedNotifications',
                                        );
                                      });
                                    }),
                              ),
                              Expanded(
                                child: Text(
                                  AppLocalizations.of(context)
                                      .iagreetoreceivenotificationsviasmsandemail,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Terms and conditions warning
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Container(
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(color: Colors.red.shade200),
                        ),
                        child: Text(
                          AppLocalizations.of(context)
                              .pleasechecktermsandconditions,
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: HexColor('F50B0B'),
                                  ),
                        ),
                      ),
                    ),

                    const SizedBox(height: kDefaultPadding),

                    // Navigation buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: PreviousButton(
                            width: MediaQuery.of(context).size.width * 0.475,
                            titleText: AppLocalizations.of(context).previous,
                            onClick: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                        const SizedBox(width: 16.0),
                        Expanded(
                          child: NextButton(
                            width: MediaQuery.of(context).size.width * 0.475,
                            titleText: AppLocalizations.of(context).submit,
                            onClick: () {
                              sendOTPSuccProfile(mobileController.text);
                              debugPrint('7 Step submission');
                              updateHyperKycResultsToApi(
                                hyperKycResult: hyperKycResult,
                              );
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: kDefaultPadding),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
