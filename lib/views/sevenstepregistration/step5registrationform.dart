import 'dart:math';

import 'package:flutter/material.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getcountrystatecitymodel.dart';
import 'package:pellipandiri/models/updateregistrationresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/sevenstepregistration/sevenstepregistrationscreen.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/views/sevenstepregistration/step6registrationform.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).state,

class Step5RegistrationForm extends StatefulWidget {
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
  const Step5RegistrationForm({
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
  State<Step5RegistrationForm> createState() => _Step5RegistrationFormState();
}

class _Step5RegistrationFormState extends State<Step5RegistrationForm> {
  final ApiService apiService = ApiService();

  final registrationForm = GlobalKey<FormState>();

  CountryModel? selectedCitizenship;
  CountryModel? selectedCountry;
  MyDropDownItemModel selectedResidentStatus = residentStatusList.first;
  StateModel? selectedState;
  CityModel? selectedCity;

  CountryModel? selectedPRCountry;
  StateModel? selectedPRState;
  CityModel? selectedPRCity;

  int stateidgetKey = Random().nextInt(100);
  int cityWidgetKey = Random().nextInt(1000) + 100;

  final villageController = TextEditingController();
  final pincodeController = TextEditingController();

  final addressController = TextEditingController();
  final prAddressController = TextEditingController();

  final prVillageController = TextEditingController();
  final prPincodeController = TextEditingController();

  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final alternateMobileController = TextEditingController();
  final familyPersonMobileController = TextEditingController();
  final familyPersonNameController = TextEditingController();

  final facebookUrlController = TextEditingController();
  final linkedinurlController = TextEditingController();

  bool isPermanentAddressSameAsCurrent = false;

  MyDropDownItemModel selectedRelationship =
      otherContactPersonRelationshipsList.first;

  @override
  void initState() {
    super.initState();
    mobileController.text = widget.userMobile;
    emailController.text = widget.userEmail;
    debugPrint('Step5RegistrationForm');
  }

  Future<void> updateStepInformation({
    required String regId,
    required String pid,
    required String citizenship,
    required String livingin,
    required String state,
    required String status,
    required String city,
    required String mobileNum1,
    // "phoneno1": " ",
    required String phoneno1,
    // "contact_person1": " ",
    required String contactPerson1,
    // "facebiik_link": "",
    required String facebiiklink,
    // "linkedin_link": "",
    required String linkedinlink,
    // "town": "SRIKAKULAM",
    required String town,
    // "pincode": "53321",
    required String pincode,
    // "is_temp_perment_same": "1",
    required String istemppermentsame,
    // "temp_country": "1",
    required String tempcountry,
    // "temp_state": "1",
    required String tempState,
    // "temp_city": "99999",
    required String tempCity,
    // "temp_town": "SRIKAKULAM",
    required String tempTown,
    // "temp_pincode": "53321",
    required String tempPincode,
    // "temp_address": "ANDAMAN NICOBAR",
    required String tempAddress,
    // "perma_address": "ANDAMAN NICOBAR",
    required String permaAddress,
    // "contact_relationship": "",
    required String contactRelationship,
    // "other_contact_person_phonenum": "9949475374",
    required String otherContactPersonPhonenum,
    // "email": "jsk@gmail.com",
    required String email,
  }) async {
    var params = {
      "id": regId,
      "pid": pid,
      "citizenship": citizenship,
      "livingin": livingin,
      "state": state,
      "status": status,
      "city": city,
      "mobileNum1": mobileNum1,
      // "countrycode1": countrycode1,
      // "areacode1": areacode1,
      "phoneno1": phoneno1,
      // "check1": check1,
      // "profileDisplayStatus1": profileDisplayStatus1,
      "contact_person1": contactPerson1,
      // "contact_address1": contactAddress1,
      // "ref1_name1": ref1Name1,
      // "ref1_telnum1": ref1Telnum1,
      // "ref1_address1": ref1address1,
      // "ref2_name1": ref2name1,
      "facebiik_link": facebiiklink,
      "linkedin_link": linkedinlink,
      "town": town,
      "pincode": pincode,
      "is_temp_perment_same": istemppermentsame,
      "temp_country": tempcountry,
      "temp_state": tempState,
      "temp_city": tempCity,
      "temp_town": tempTown,
      "temp_pincode": tempPincode,
      "temp_address": tempAddress,
      "perma_address": permaAddress,
      "contact_relationship": contactRelationship,
      "other_contact_person_phonenum": otherContactPersonPhonenum,
      "email": email,
      // "0": zeroKey,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updatelocationreg,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UpdateRegistrationResponseModel successResponse =
          UpdateRegistrationResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (widget.registrationId == successResponse.data!.first.regId!) {
          gotoNextPage();
        } else {
          EasyLoading.showError(
            "Something went wrong registration ids mismatch ${successResponse.data!.first.regId!} ${widget.registrationId}",
          );
        }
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

  void gotoNextPage() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => Step6RegistrationForm(
          registrationId: widget.registrationId,
          profileId: widget.profileId,
          userCasteId: widget.userCasteId,
          userGender: widget.userGender,
          userReligionId: widget.userReligionId,
          userSubCasteId: widget.userSubCasteId,
          userName: widget.userName,
          userEmail: widget.userEmail,
          userMobile: widget.userMobile,
          userDOB: widget.userDOB,
        ),
      ),
    );
  }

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
        appBar: const PellipandiriRegistrationAppBar(currentStep: 5),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Form(
              key: registrationForm,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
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
                                    color: Colors.grey,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    formSectionTitle(
                        AppLocalizations.of(context).locationinformation,
                        context),
                    const SizedBox(
                      height: kDefaultPadding / 3,
                    ),
                    formSubSectionTitle(
                        AppLocalizations.of(context).currentaddress, context),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    CountryDropDown(
                        canweshowany: false,
                        selectedCountry: selectedCitizenship,
                        hintText:
                            '${AppLocalizations.of(context).citizenship} *',
                        onChanged: (CountryModel newValue) {
                          setState(() {
                            selectedCitizenship = newValue;
                          });
                        }),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    DropDownOption(
                      selectedValue: selectedResidentStatus,
                      titleLabel:
                          '${AppLocalizations.of(context).residentstatus} *',
                      valuesList: residentStatusList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (MyDropDownItemModel newValue) {
                        setState(() {
                          selectedResidentStatus = newValue;
                        });
                      },
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    CountryDropDown(
                        canweshowany: false,
                        selectedCountry: selectedCountry,
                        hintText:
                            '${AppLocalizations.of(context).countrylivingin} *',
                        onChanged: (CountryModel newValue) {
                          setState(() {
                            selectedCountry = newValue;
                            selectedState = null;
                            selectedCity = null;
                            stateidgetKey += 1;
                            cityWidgetKey += 1;
                          });
                        }),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    (((selectedCountry != null) ||
                                (selectedCountry?.countryId != '999')) &&
                            (selectedCountry?.countryId == '1'))
                        ? StateDropDown(
                            canweshowany: false,
                            selectedState: selectedState,
                            onChanged: (StateModel newValue) {
                              setState(() {
                                selectedState = newValue;
                                selectedCity = null;
                                cityWidgetKey = Random().nextInt(1000) + 100;
                              });
                            },
                            countryId: selectedCountry!.countryId!,
                            hintText: AppLocalizations.of(context).state,
                          )
                        : const SizedBox(),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    ((selectedState != null) &&
                            (((selectedState?.stateId == '3193') ||
                                (selectedState?.stateId == '2'))) &&
                            (selectedCountry?.countryId == '1'))
                        // ((selectedState != null) &&
                        //         ((selectedState!.stateName! == 'Telangana') ||
                        //             (selectedState!.stateName! == 'Andhra Pradesh')))
                        ? CitiesDropDown(
                            key: Key('city_dropdown_$cityWidgetKey'),
                            canweshowany: false,
                            onChanged: (CityModel newValue) {
                              setState(() {
                                selectedCity = newValue;
                              });
                            },
                            stateId: selectedState!.stateId!,
                            hinttext: AppLocalizations.of(context).city,
                          )
                        : PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            hintText:
                                '${AppLocalizations.of(context).address} *',
                            controller: addressController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                          ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    //Commenting based on Praveens Testing comments on 23rd feb
                    (((selectedCountry != null) ||
                                (selectedCountry?.countryId != '999')) &&
                            (selectedCountry?.countryId == '1'))
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                child: PPFormTextfield(
                                  type: PPFormTextFieldType.custom,
                                  hintText:
                                      '${AppLocalizations.of(context).cityortownorvillage} *',
                                  controller: villageController,
                                  enableBorder: enabeldBorder,
                                  focusedBorder: focusedBorder,
                                  isOptionalField:
                                      selectedCountry?.countryId != '1',
                                ),
                              ),
                              Expanded(
                                child: PPFormTextfield(
                                  type: PPFormTextFieldType.custom,
                                  hintText:
                                      '${AppLocalizations.of(context).pincode} *',
                                  controller: pincodeController,
                                  enableBorder: enabeldBorder,
                                  focusedBorder: focusedBorder,
                                  isOptionalField:
                                      selectedCountry?.countryId != '1',
                                ),
                              ),
                            ],
                          )
                        : const SizedBox(),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          AppLocalizations.of(context)
                              .permanentaddresssameascurrent,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                        Checkbox(
                            value: isPermanentAddressSameAsCurrent,
                            activeColor: Colors.green,
                            onChanged: (newValue) {
                              isPermanentAddressSameAsCurrent =
                                  newValue ?? false;
                              setState(() {
                                debugPrint(
                                  'isPermanentAddressSameAsCurrent newValue is ==> $isPermanentAddressSameAsCurrent',
                                );
                                if (isPermanentAddressSameAsCurrent) {
                                  selectedPRCountry = selectedCountry;
                                  selectedPRState = selectedState;
                                  selectedPRCity = selectedCity;
                                  prVillageController.text =
                                      villageController.text;
                                  prPincodeController.text =
                                      pincodeController.text;
                                  prAddressController.text =
                                      addressController.text;
                                } else {
                                  selectedPRCountry = null;
                                  selectedPRState = null;
                                  selectedPRCity = null;
                                  prVillageController.text = '';
                                  prPincodeController.text = '';
                                  prAddressController.text = '';
                                }
                              });
                            }),
                      ],
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    isPermanentAddressSameAsCurrent
                        ? const SizedBox()
                        : Column(
                            children: [
                              formSubSectionTitle(
                                  AppLocalizations.of(context).permanentaddress,
                                  context),
                              const SizedBox(
                                height: kDefaultPadding / 2,
                              ),
                              CountryDropDown(
                                canweshowany: false,
                                selectedCountry: selectedPRCountry,
                                onChanged: (CountryModel newValue) {
                                  setState(() {
                                    selectedPRCountry = newValue;
                                    selectedPRState = null;
                                    selectedPRCity = null;
                                    stateidgetKey += 1;
                                    cityWidgetKey += 1;
                                  });
                                },
                                hintText: AppLocalizations.of(context).country,
                              ),
                              const SizedBox(
                                height: kDefaultPadding / 2,
                              ),
                              (((selectedPRCountry != null) ||
                                          (selectedPRCountry?.countryId !=
                                              '999')) &&
                                      (selectedPRCountry?.countryId == '1'))
                                  ? StateDropDown(
                                      canweshowany: false,
                                      selectedState: selectedPRState,
                                      onChanged: (StateModel newValue) {
                                        setState(() {
                                          selectedPRState = newValue;
                                          selectedPRCity = null;
                                          cityWidgetKey =
                                              Random().nextInt(1000) + 100;
                                        });
                                      },
                                      countryId: selectedPRCountry!.countryId!,
                                      hintText:
                                          AppLocalizations.of(context).state,
                                    )
                                  : const SizedBox(),
                              const SizedBox(
                                height: kDefaultPadding / 2,
                              ),
                              // ((selectedPRState != null) &&
                              //         ((selectedPRState!.stateName! ==
                              //                 'Telangana') ||
                              //             (selectedPRState!.stateName! ==
                              //                 'Andhra Pradesh')))
                              ((selectedPRState != null) &&
                                      (((selectedPRState?.stateId == '3193') ||
                                          (selectedPRState?.stateId == '2'))) &&
                                      (selectedPRCountry?.countryId == '1'))
                                  ? CitiesDropDown(
                                      key: Key(
                                          'pr_city_dropdown_$cityWidgetKey'),
                                      canweshowany: false,
                                      onChanged: (CityModel newValue) {
                                        setState(() {
                                          selectedPRCity = newValue;
                                        });
                                      },
                                      stateId: selectedPRState!.stateId!,
                                      hinttext:
                                          AppLocalizations.of(context).city,
                                    )
                                  : PPFormTextfield(
                                      type: PPFormTextFieldType.custom,
                                      hintText:
                                          '${AppLocalizations.of(context).address} *',
                                      controller: prAddressController,
                                      enableBorder: enabeldBorder,
                                      focusedBorder: focusedBorder,
                                    ),
                              const SizedBox(
                                height: kDefaultPadding / 2,
                              ),
                              (((selectedPRCountry != null) ||
                                          (selectedPRCountry?.countryId !=
                                              '999')) &&
                                      (selectedPRCountry?.countryId == '1'))
                                  ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Expanded(
                                          child: PPFormTextfield(
                                            type: PPFormTextFieldType.custom,
                                            hintText:
                                                '${AppLocalizations.of(context).cityortownorvillage} *',
                                            controller: prVillageController,
                                            enableBorder: enabeldBorder,
                                            focusedBorder: focusedBorder,
                                            isOptionalField:
                                                selectedPRCountry?.countryId !=
                                                    '1',
                                          ),
                                        ),
                                        Expanded(
                                          child: PPFormTextfield(
                                            type: PPFormTextFieldType.custom,
                                            hintText:
                                                '${AppLocalizations.of(context).pincode} *',
                                            controller: prPincodeController,
                                            enableBorder: enabeldBorder,
                                            focusedBorder: focusedBorder,
                                            isOptionalField:
                                                selectedPRCountry?.countryId !=
                                                    '1',
                                          ),
                                        ),
                                      ],
                                    )
                                  : const SizedBox(),
                              const SizedBox(
                                height: kDefaultPadding / 2,
                              ),
                            ],
                          ),
                    formSectionTitle(
                        AppLocalizations.of(context).contactinformation,
                        context),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.mobilenumber,
                            hintText:
                                '${AppLocalizations.of(context).mobileno} *',
                            controller: mobileController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            maxLength: 10,
                            keyboardType: TextInputType.phone,
                          ),
                        ),
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.email,
                            isOptionalField: true,
                            hintText:
                                '${AppLocalizations.of(context).emailid} *',
                            controller: emailController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            keyboardType: TextInputType.emailAddress,
                          ),
                        ),
                      ],
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.mobilenumber,
                      hintText: AppLocalizations.of(context).alternatephoneno,
                      controller: alternateMobileController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                      maxLength: 10,
                      keyboardType: TextInputType.phone,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.mobilenumber,
                      hintText:
                          '${AppLocalizations.of(context).familyorfriendsorothercontactperson} ${AppLocalizations.of(context).mobileno} *',
                      controller: familyPersonMobileController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      maxLength: 10,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.name,
                      hintText:
                          '${AppLocalizations.of(context).familyorfriendsorothercontactperson} ${AppLocalizations.of(context).name}',
                      controller: familyPersonNameController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    DropDownOption(
                      selectedValue: selectedRelationship,
                      titleLabel:
                          '${AppLocalizations.of(context).othercontactpersonrelationtobrideorgroom} *',
                      valuesList: otherContactPersonRelationshipsList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (MyDropDownItemModel newValue) {
                        setState(() {
                          selectedRelationship = newValue;
                        });
                      },
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    formSectionTitle(
                        AppLocalizations.of(context).socialmediaaccountsinfo,
                        context),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      hintText:
                          AppLocalizations.of(context).enteryourfacebookurl,
                      controller: facebookUrlController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      hintText:
                          AppLocalizations.of(context).enteryourlindedinurl,
                      controller: linkedinurlController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        PreviousButton(
                          width: MediaQuery.of(context).size.width * 0.475,
                          titleText: AppLocalizations.of(context).previous,
                          onClick: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        NextButton(
                          width: MediaQuery.of(context).size.width * 0.475,
                          titleText: AppLocalizations.of(context).next,
                          onClick: () {
                            debugPrint('Submitting Step 5');
                            if (registrationForm.currentState?.validate() ??
                                false) {
                              updateStepInformation(
                                regId: widget.registrationId,
                                pid: widget.profileId,
                                citizenship:
                                    selectedCitizenship?.countryId ?? '',
                                livingin: selectedCountry?.countryId ?? '',
                                state: selectedState?.stateId ?? '',
                                status: selectedResidentStatus.value,
                                city: selectedCity?.cityId ?? '',
                                mobileNum1: mobileController.text,
                                // countrycode1: selectedCountry!.countryId!,
                                // areacode1: '',
                                phoneno1: alternateMobileController.text,
                                // check1: '',
                                // profileDisplayStatus1: '',
                                contactPerson1: familyPersonNameController.text,
                                // contactAddress1:
                                //     familyPersonMobileController.text,
                                // ref1Name1: '',
                                // ref1Telnum1: '',
                                // ref1address1: '',
                                // ref2name1: '',
                                facebiiklink: facebookUrlController.text,
                                linkedinlink: linkedinurlController.text,
                                town: villageController.text,
                                pincode: pincodeController.text,
                                istemppermentsame:
                                    isPermanentAddressSameAsCurrent.toString(),
                                tempcountry: selectedPRCountry?.countryId ?? '',
                                tempState: selectedPRState?.stateId ?? '',
                                tempCity: selectedPRCity?.cityId ?? '',
                                tempTown: prVillageController.text,
                                tempPincode: prPincodeController.text,
                                tempAddress: addressController.text,
                                permaAddress: prAddressController.text,
                                contactRelationship: selectedRelationship.value,
                                otherContactPersonPhonenum:
                                    familyPersonMobileController.text,
                                email: emailController.text,
                                // zeroKey: '',
                              );
                            }
                            // gotoNextPage(widget.registrationId);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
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
