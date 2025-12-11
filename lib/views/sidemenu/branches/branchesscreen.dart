import 'dart:math';
import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getcountrystatecitymodel.dart';
import 'package:pellipandiri/models/getstatebranchesresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriwidget.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';

import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/views/sidemenu/branches/branchaddressitem.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class BranchesScreen extends StatefulWidget {
  const BranchesScreen({super.key});

  @override
  State<BranchesScreen> createState() => _BranchesScreenState();
}

class _BranchesScreenState extends State<BranchesScreen> {
  String selectedStateId = '';
  BranchDataModel? selectedDistrictBranch;
  StateModel? selectedState;
  bool isSubmitButtonClick = false;

  List<BranchDataModel> branchesList = [];
  final ApiService apiService = ApiService();

  Future<void> getBranches() async {
    var params = {
      "state_id": selectedStateId,
      "lang":
          (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.branches,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetStateBranchesModel successResponse = GetStateBranchesModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          branchesList = successResponse.data ?? [];
        });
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

  @override
  void initState() {
    super.initState();
    debugPrint('Branches Screen');
  }

  int widgetKey = Random().nextInt(100);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: titleWithDecorationBottom(
                context,
                AppLocalizations.of(context).pellipandiribranches,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: StateDropDown(
                selectedState: selectedState,
                isOnlyTeluguStates: true,
                canweshowany: true,
                onChanged: (StateModel newValue) {
                  setState(() {
                    isSubmitButtonClick = false;
                    selectedState = newValue;
                    selectedStateId = newValue.stateId!;
                    selectedDistrictBranch = null;
                    branchesList = [];
                    widgetKey += 1;
                    debugPrint(
                      'Selected State is ${newValue.stateName} ${newValue.stateId} selectedStateId $selectedStateId',
                    );
                  });
                  getBranches();
                },
                countryId: "1",
                hintText: AppLocalizations.of(context).state,
              ),
            ),
            SizedBox(
              height: kDefaultPadding,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButtonFormField(
                isExpanded: true,
                padding: const EdgeInsets.symmetric(
                  vertical: 2.0,
                  horizontal: 4.0,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(20.0)),
                validator: ((value) {
                  if (value == null) {
                    return AppLocalizations.of(context).pleaseselect;
                  }
                  return null;
                }),
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: appThemeMerunColor,
                ),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(20.0),
                    ),
                  ),
                  label: Text(
                    AppLocalizations.of(context).citydistrict,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
                value: selectedDistrictBranch,
                onChanged: (BranchDataModel? newValue) {
                  setState(() {
                    selectedDistrictBranch = newValue;
                    isSubmitButtonClick = false;
                  });
                },
                items: branchesList.map<DropdownMenuItem<BranchDataModel>>(
                    (BranchDataModel value) {
                  return DropdownMenuItem<BranchDataModel>(
                    value: value,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6.0,
                      ),
                      child: Text(
                        value.districtName ?? '',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            PPCTextButton(
              titleText: AppLocalizations.of(context).submit,
              onClick: () {
                debugPrint('search results');
                if (selectedDistrictBranch != null) {
                  setState(() {
                    isSubmitButtonClick = true;
                  });
                } else {
                  isSubmitButtonClick = false;
                  EasyLoading.showError('Please select state and city');
                }
              },
              titleColor: appThemeYellowBgColor,
              borderColor: appThemeMerunColor,
              bgColor: appThemeMerunColor,
            ),
            isSubmitButtonClick
                ? Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: 1,
                      itemBuilder: (context, index) => BrnachAddressItem(
                        branch: selectedDistrictBranch!,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            const Spacer(),
            RichText(
              textAlign: TextAlign.start,
              text: TextSpan(
                text: '${AppLocalizations.of(context).customercaremail} :',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
                children: [
                  TextSpan(
                    text: 'support@eenadupellipandiri.net',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.blue,
                        ),
                  ),
                ],
              ),
            ),
            RichText(
              textAlign: TextAlign.start,
              text: TextSpan(
                text: AppLocalizations.of(context).mobileno,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
                children: [
                  TextSpan(
                    text: '+91 8008001686 , 8008002165',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.blue,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            joinyTheFamilyBanner(context),
          ],
        ),
      ),
    );
  }
}
