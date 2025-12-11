// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/uploadimageresponsemodel.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/viewcomponents/dateofbirthtextfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:image_picker/image_picker.dart';

import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';

class UploadSuccessStoryScreen extends StatefulWidget {
  const UploadSuccessStoryScreen({super.key});

  @override
  State<UploadSuccessStoryScreen> createState() =>
      _UploadSuccessStoryScreenState();
}

class _UploadSuccessStoryScreenState extends State<UploadSuccessStoryScreen> {
  final successStoryRegistrationForm = GlobalKey<FormState>();

  final brideNameController = TextEditingController();

  final brideIdController = TextEditingController();

  final marriageDateController = TextEditingController();

  final mobileNumberController = TextEditingController();

  final brideDOBController = TextEditingController();

  final groomDOBController = TextEditingController();

  final storyController = TextEditingController();

  final groomNameController = TextEditingController();

  final groomIdController = TextEditingController();

  bool areyouAgree = false;

  final ImagePicker picker = ImagePicker();

  XFile? uploadedImage;

  // Pick image from gallery.
  void pickImageFromGallery() async {
    try {
      EasyLoading.show();
      XFile? photo = await ImagePicker().pickImage(source: ImageSource.gallery);
      debugPrint('Selected image name ${photo?.name} ${photo?.mimeType}');
      EasyLoading.dismiss();
      if (photo != null) {
        setState(() {
          uploadedImage = photo;
        });
      }
    } on Exception catch (e) {
      debugPrint(e.toString());
    }
  }

  void submitSuccessStory({
    required String bname,
    required String bpid,
    required String bdob,
    required String gname,
    required String gdob,
    required String gpid,
    required String mrgdt,
    required String phone,
    required String description,
    // required String imageUrl,
  }) async {
    final ApiService apiService = ApiService();

    final bytes = File(uploadedImage!.path).readAsBytesSync();
    String base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";

    var params = {
      "bride_name": bname,
      "groom_name": gname,
      "bride_profileid": bpid,
      "groom_profileid": gpid,
      "bride_dob": bdob,
      "groom_dob": gdob,
      "marriage_date": mrgdt,
      "description": description,
      "phone": phone,
      "image": base64Image,
      "lang": ApiConstants.languageId,
    };

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.postSuccessstoryApp,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UploadSuccessStoryResponseModel successResponse =
          UploadSuccessStoryResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        EasyLoading.showSuccess(
          successResponse.data?.first.message ??
              AppLocalizations.of(context).updatedsuccessfully,
        );
        gotoSuccessStoriesList();
      } else {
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

  void gotoSuccessStoriesList() {
    Navigator.of(context).popAndPushNamed(AppRoutes().successStoriesList);
  }

  @override
  Widget build(BuildContext context) {
    var focusedBorder = const OutlineInputBorder(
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
      borderSide: BorderSide(
        color: Colors.grey,
      ),
    );
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.white,
          title: titleWithDecorationBottom(
            context,
            AppLocalizations.of(context).uploadsuccessstory,
          ),
          elevation: 0.0,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                key: successStoryRegistrationForm,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    underLineText(
                      context,
                      AppLocalizations.of(context).bridedetails,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.name,
                      hintText: AppLocalizations.of(context).name,
                      controller: brideNameController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.47,
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            controller: brideIdController,
                            hintText: AppLocalizations.of(context).profileid,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.47,
                          child: DateOfBirthField(
                            dOBController: brideDOBController,
                            hintText: AppLocalizations.of(context).dateofbirth,
                            enableBorder: enabeldBorder,
                            minAge: 18,
                            initialDateTime:
                                DateTime((DateTime.now().year - 18).toInt()),
                            focusedBorder: focusedBorder,
                          ),
                        ),
                      ],
                    ),
                    underLineText(
                      context,
                      AppLocalizations.of(context).groomdetails,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.name,
                      hintText: AppLocalizations.of(context).name,
                      controller: groomNameController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.47,
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            controller: groomIdController,
                            hintText: AppLocalizations.of(context).profileid,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.47,
                          child: DateOfBirthField(
                            dOBController: groomDOBController,
                            hintText: AppLocalizations.of(context).dateofbirth,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            initialDateTime:
                                DateTime((DateTime.now().year - 21).toInt()),
                            minAge: 21,
                          ),
                        ),
                      ],
                    ),
                    underLineText(
                      context,
                      AppLocalizations.of(context).otherdetails,
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.mobilenumber,
                      maxLength: 10,
                      controller: mobileNumberController,
                      hintText: AppLocalizations.of(context).mobileno,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                    ),
                    DateOfBirthField(
                      dOBController: marriageDateController,
                      hintText: AppLocalizations.of(context).marriagedate,
                      enableBorder: enabeldBorder,
                      minAge: 0,
                      initialDateTime: DateTime(DateTime.now().year),
                      focusedBorder: focusedBorder,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      maxLength: 2000,
                      maxLines: 6,
                      controller: storyController,
                      hintText: AppLocalizations.of(context).successstory,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                    ),
                    Center(
                      child: TextButton.icon(
                        onPressed: pickImageFromGallery,
                        icon: const Icon(Icons.attach_file),
                        label: Text(
                          AppLocalizations.of(context).uploadphoto,
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: appThemeMerunColor,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        AppLocalizations.of(context)
                            .pleaseuploadphotowithin10mbsize,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.normal,
                                ),
                      ),
                    ),
                    Center(
                      child: (uploadedImage != null)
                          ? ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth:
                                    0.8 * MediaQuery.of(context).size.width,
                                maxHeight:
                                    0.25 * MediaQuery.of(context).size.height,
                              ),
                              child: Image.file(File(uploadedImage!.path)),
                            )
                          : const SizedBox.shrink(),
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Material(
                            child: Checkbox(
                              activeColor: appThemeMerunColor,
                              value: areyouAgree,
                              onChanged: (value) {
                                setState(() {
                                  areyouAgree = value ?? false;
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                children: <TextSpan>[
                                  TextSpan(
                                    text:
                                        // 'Note: Once you hide your profile your details will not be visible to any members. You can hide your profile for some days (or) months (or) year and retain back your account.',
                                        AppLocalizations.of(context)
                                            .iagreetopublishourstoryonthe,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.normal,
                                          color: Colors.black,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // RichText(
                          //     text: TextSpan(
                          //         children: TextSpan(
                          //             text: AppLocalizations.of(context)
                          //                 .iagreetopublishourstoryonthe)))
                          // Text(
                          //   AppLocalizations.of(context)
                          //       .iagreetopublishourstoryonthe,
                          //   overflow: TextOverflow.ellipsis,
                          //   maxLines: 3,
                          //   style: Theme.of(context)
                          //       .textTheme
                          //       .titleMedium
                          //       ?.copyWith(
                          //         color: Colors.black,
                          //         fontWeight: FontWeight.normal,
                          //       ),
                          // )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        PPCTextButton(
                            bgColor: appThemeMerunColor,
                            titleColor: appThemeYellowBgColor,
                            borderColor: appThemeMerunColor,
                            titleText: AppLocalizations.of(context).submit,
                            onClick: () {
                              debugPrint(
                                'Submit event registration tapped ${brideDOBController.text} ${groomDOBController.text}',
                              );
                              if (uploadedImage != null) {
                                if (successStoryRegistrationForm.currentState!
                                    .validate()) {
                                  DateTime brideDOBDate =
                                      DateFormat('dd-MMMM-' 'yyyy')
                                          .parse(brideDOBController.text);
                                  debugPrint(
                                    'Bride Date of birth controller ==> ${brideDOBController.text}',
                                  );
                                  debugPrint(
                                    'tempDate ==> $brideDOBDate day ${brideDOBDate.day} month  ${brideDOBDate.month} year ${brideDOBDate.year}',
                                  );

                                  DateTime groomDOBDate =
                                      DateFormat('dd-MMMM-' 'yyyy')
                                          .parse(groomDOBController.text);
                                  debugPrint(
                                    'Bride Date of birth controller ==> ${groomDOBController.text}',
                                  );
                                  debugPrint(
                                    'tempDate ==> $groomDOBDate day ${groomDOBDate.day} month  ${groomDOBDate.month} year ${groomDOBDate.year}',
                                  );

                                  DateTime marriageDate =
                                      DateFormat('dd-MMMM-' 'yyyy')
                                          .parse(marriageDateController.text);
                                  debugPrint(
                                    'Bride Date of birth controller ==> ${marriageDateController.text}',
                                  );
                                  debugPrint(
                                    'tempDate ==> $marriageDate day ${marriageDate.day} month  ${marriageDate.month} year ${marriageDate.year}',
                                  );
                                  debugPrint(
                                    'Marriage Date ==> ${marriageDate.millisecondsSinceEpoch / 1000} Groom Date Of Birth ${groomDOBDate.toUtc().toString()} Bride Date of Birth ${brideDOBDate.toUtc().toString()}',
                                  );

                                  submitSuccessStory(
                                    bname: brideNameController.text,
                                    bpid: brideIdController.text,
                                    bdob: (brideDOBDate.millisecondsSinceEpoch /
                                            1000)
                                        .toStringAsFixed(0),
                                    gname: groomNameController.text,
                                    gdob: (groomDOBDate.millisecondsSinceEpoch /
                                            1000)
                                        .toStringAsFixed(0),
                                    gpid: groomIdController.text,
                                    mrgdt:
                                        (marriageDate.millisecondsSinceEpoch /
                                                1000)
                                            .toStringAsFixed(0),
                                    phone: mobileNumberController.text,
                                    description: storyController.text,
                                  );
                                }
                              } else {
                                EasyLoading.showError('Please upload image');
                              }
                            }),
                        PPCTextButton(
                            bgColor: Colors.grey,
                            titleColor: Colors.white,
                            borderColor: Colors.grey,
                            titleText: AppLocalizations.of(context).cancel,
                            onClick: () {
                              debugPrint(
                                'Cancel event registration tapped ${brideDOBController.text} ${groomDOBController.text}',
                              );
                              Navigator.of(context).pop();
                            }),
                      ],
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
}
