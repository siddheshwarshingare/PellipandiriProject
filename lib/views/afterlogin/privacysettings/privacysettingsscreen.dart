// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:pellipandiri/models/getprivacydataresponsemodel.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';

import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/privacyupdateresponsemodel.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';//AppLocalizations.of(context).yes,

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  int selectedIndex = 0;
  void updateSelectedIndex(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  static final List<Widget> _widgetOptions = <Widget>[
    const MobilePhotoHoroscopePrivacyWidget(),
    const ProfileLockingWidget(),
    const ChangePasswordWidgetPS(),
    const HideandDeleteAccountWidget(),
  ];

  @override
  void initState() {
    super.initState();
    debugPrint('Privacy Settings Screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            Center(
              child: titleWithDecorationBottom(
                  context, AppLocalizations.of(context).privacysettings),
            ),
            SizedBox(
              height: 56.0,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  PPCTextButton(
                    titleText: AppLocalizations.of(context)
                        .mobilephotohoroscopeprivacy,
                    onClick: () => updateSelectedIndex(0),
                    titleColor: (selectedIndex == 0)
                        ? appThemeYellowBgColor
                        : appThemeMerunColor,
                    borderColor: (selectedIndex == 0)
                        ? appThemeMerunColor
                        : appThemeYellowBgColor,
                    bgColor: (selectedIndex == 0)
                        ? appThemeMerunColor
                        : appThemeYellowBgColor,
                  ),
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).profilelocking,
                    onClick: () => updateSelectedIndex(1),
                    titleColor: (selectedIndex == 1)
                        ? appThemeYellowBgColor
                        : appThemeMerunColor,
                    borderColor: (selectedIndex == 1)
                        ? appThemeMerunColor
                        : appThemeYellowBgColor,
                    bgColor: (selectedIndex == 1)
                        ? appThemeMerunColor
                        : appThemeYellowBgColor,
                  ),
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).changepassword,
                    onClick: () => updateSelectedIndex(2),
                    titleColor: (selectedIndex == 2)
                        ? appThemeYellowBgColor
                        : appThemeMerunColor,
                    borderColor: (selectedIndex == 2)
                        ? appThemeMerunColor
                        : appThemeYellowBgColor,
                    bgColor: (selectedIndex == 2)
                        ? appThemeMerunColor
                        : appThemeYellowBgColor,
                  ),
                  //
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).hidedeleteaccount,
                    onClick: () => updateSelectedIndex(3),
                    titleColor: (selectedIndex == 3)
                        ? appThemeYellowBgColor
                        : appThemeMerunColor,
                    borderColor: (selectedIndex == 3)
                        ? appThemeMerunColor
                        : appThemeYellowBgColor,
                    bgColor: (selectedIndex == 3)
                        ? appThemeMerunColor
                        : appThemeYellowBgColor,
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            Expanded(
              child: _widgetOptions.elementAt(
                selectedIndex,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
Widget privacySelectionText(
  bool settingValue,
  String settingTitle,
  Function()? onTap,
  BuildContext context, {
  double iconSize = 14.0,
}) {
  return Padding(
    padding: const EdgeInsets.all(6.0),
    child: InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Radio<bool>(
            value: true,
            groupValue: settingValue,
            onChanged: (bool? newValue) {
              if (newValue != null && onTap != null) {
                onTap();
              }
            },
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            activeColor: HexColor('1946BB'),
            fillColor: WidgetStateProperty.resolveWith<Color>(
              (Set<WidgetState> states) {
                if (states.contains(WidgetState.selected)) {
                  return HexColor('1946BB');
                }
                return Colors.grey;
              },
            ),
          ),
          const SizedBox(width: kDefaultPadding),
          Expanded(
            child: Text(
              settingTitle,
              textAlign: TextAlign.start,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
            ),
          ),
        ],
      ),
    ),
  );
}

class MobilePhotoHoroscopePrivacyWidget extends StatefulWidget {
  const MobilePhotoHoroscopePrivacyWidget({super.key});

  @override
  State<MobilePhotoHoroscopePrivacyWidget> createState() =>
      _MobilePhotoHoroscopePrivacyWidgetState();
}

class _MobilePhotoHoroscopePrivacyWidgetState
    extends State<MobilePhotoHoroscopePrivacyWidget> {
  int selectedIndex = 0;

  void updateSelectedIndex(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  static final List<Widget> _widgetOptions = <Widget>[
    const MobilePrivacyWidget(),
    const PhotoPrivacyWidget(),
    const HoroscopePrivacyWidget(),
  ];

  @override
  Widget build(BuildContext context) {
    var borderRadius = const BorderRadius.only(
      topRight: Radius.circular(32.0),
      bottomLeft: Radius.circular(32.0),
    );

    return ClipRRect(
      borderRadius: borderRadius,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 32.0,
          vertical: 8.0,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8.0,
        ),
        decoration: BoxDecoration(
          color: HexColor('FDFDDB'),
          border: Border.all(
            color: appThemeMerunColor,
            width: 1.0,
          ),
          shape: BoxShape.rectangle,
          borderRadius: borderRadius,
        ),
        child: Column(
          children: [
            SizedBox(
              height: 56.0,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).mobileprivacy,
                    onClick: () => updateSelectedIndex(0),
                    titleColor: (selectedIndex == 0)
                        ? Colors.white
                        : appThemeMerunColor,
                    borderColor: (selectedIndex == 0)
                        ? appThemeMerunColor
                        : HexColor('E4D5D1'),
                    bgColor: (selectedIndex == 0)
                        ? appThemeMerunColor
                        : HexColor('E4D5D1'),
                  ),
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).photoprivacy,
                    onClick: () => updateSelectedIndex(1),
                    titleColor: (selectedIndex == 1)
                        ? Colors.white
                        : appThemeMerunColor,
                    borderColor: (selectedIndex == 1)
                        ? appThemeMerunColor
                        : HexColor('E4D5D1'),
                    bgColor: (selectedIndex == 1)
                        ? appThemeMerunColor
                        : HexColor('E4D5D1'),
                  ),
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).horoscopeprivacy,
                    onClick: () => updateSelectedIndex(2),
                    titleColor: (selectedIndex == 2)
                        ? Colors.white
                        : appThemeMerunColor,
                    borderColor: (selectedIndex == 2)
                        ? appThemeMerunColor
                        : HexColor('E4D5D1'),
                    bgColor: (selectedIndex == 2)
                        ? appThemeMerunColor
                        : HexColor('E4D5D1'),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            Expanded(
              child: _widgetOptions.elementAt(
                selectedIndex,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MobilePrivacyWidget extends StatefulWidget {
  const MobilePrivacyWidget({super.key});

  @override
  State<MobilePrivacyWidget> createState() => _MobilePrivacyWidgetState();
}

class _MobilePrivacyWidgetState extends State<MobilePrivacyWidget> {
  String selectedPrivacy = '0';
  PrivacyDataModel? privacyInfo;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getPrivacyInfoFromAPI();
    });
  }

  void getPrivacyInfoFromAPI() async {
    final params = {
      "pr_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getprivacyApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetPrivacyDataResponseModel successResponse =
          GetPrivacyDataResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for messages get');
        privacyInfo = successResponse.data?.first;
        if (privacyInfo != null) {
          debugPrint('privacyInfo.mp ===> ${privacyInfo?.mp}');
          selectedPrivacy = privacyInfo?.mp ?? '0';
          debugPrint('selectedPrivacy ===> $selectedPrivacy');
        }
        if (mounted) {
          setState(() {});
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

  final ApiService apiService = ApiService();
  Future<void> updatePrivacySettings() async {
    EasyLoading.show();
    final params = {
      "MP":
          selectedPrivacy, // for Mobile Privacy you can send 0, 1, 2, 3 for setting see "dropdown" spreadsheet
      "PP": privacyInfo
          ?.pp, // for Photo Privacy you can send 0, 1, 2, 3 for setting see "dropdown" spreadsheet
      "HP": privacyInfo
          ?.pp, // for Horoscope Privacy you can send 0, 1, 2, 3 for setting see "dropdown" spreadsheet
      "pr_register_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "pr_profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
    };
    debugPrint('Mobile Privacy Params are $params');
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      final ApiService apiService = ApiService();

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
        EasyLoading.showSuccess(
            AppLocalizations.of(context).updatedsuccessfully);
        getPrivacyInfoFromAPI();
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
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: kDefaultPadding,
        ),
        privacySelectionText(
          selectedPrivacy == '0',
          AppLocalizations.of(context).showmobilenumbertopaidmembers,
          () {
            setState(() {
              selectedPrivacy = '0';
            });
          },
          context,
        ),
        privacySelectionText(
          selectedPrivacy == '1',
          AppLocalizations.of(context)
              .showmobilenumberonlytopaidmembersfrommycommunity,
          () {
            setState(() {
              selectedPrivacy = '1';
            });
          },
          context,
        ),
        privacySelectionText(
          selectedPrivacy == '2',
          AppLocalizations.of(context)
              .showmobilenumbertopaidmemberswhomihavecontactedresponded,
          () {
            setState(() {
              selectedPrivacy = '2';
            });
          },
          context,
        ),
        privacySelectionText(
          selectedPrivacy == '3',
          AppLocalizations.of(context).hidemymobilenumber,
          () {
            setState(() {
              selectedPrivacy = '3';
            });
          },
          context,
        ),
        const SizedBox(
          height: kDefaultPadding,
        ),
        PPSubmitButton(
            titleText: AppLocalizations.of(context).submit,
            onClick: () {
              debugPrint('Submit tapped');
              updatePrivacySettings();
            }),
      ],
    );
  }
}

class PhotoPrivacyWidget extends StatefulWidget {
  const PhotoPrivacyWidget({super.key});

  @override
  State<PhotoPrivacyWidget> createState() => _PhotoPrivacyWidgetState();
}

class _PhotoPrivacyWidgetState extends State<PhotoPrivacyWidget> {
  String selectedPrivacy = '0';
  PrivacyDataModel? privacyInfo;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getPrivacyInfoFromAPI();
    });
  }

  void getPrivacyInfoFromAPI() async {
    // EasyLoading.show();
    final params = {
      "pr_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getprivacyApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetPrivacyDataResponseModel successResponse =
          GetPrivacyDataResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for messages get');
        privacyInfo = successResponse.data?.first;
        if (privacyInfo != null) {
          debugPrint('privacyInfo.mp ===> ${privacyInfo?.pp}');
          selectedPrivacy = privacyInfo?.pp ?? '0';
          debugPrint('selectedPrivacy ===> $selectedPrivacy');
        }
        if (mounted) {
          setState(() {});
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

  final ApiService apiService = ApiService();
  Future<void> updatePrivacySettings() async {
    EasyLoading.show();
    final params = {
      "MP": privacyInfo
          ?.mp, // for Mobile Privacy you can send 0, 1, 2, 3 for setting see "dropdown" spreadsheet
      "PP":
          selectedPrivacy, // for Photo Privacy you can send 0, 1, 2, 3 for setting see "dropdown" spreadsheet
      "HP": privacyInfo
          ?.hp, // for Horoscope Privacy you can send 0, 1, 2, 3 for setting see "dropdown" spreadsheet
      "pr_register_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "pr_profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
    };
    debugPrint('Photo Privacy Params are $params');
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      final ApiService apiService = ApiService();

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
        EasyLoading.showSuccess(
            AppLocalizations.of(context).updatedsuccessfully);
        getPrivacyInfoFromAPI();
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
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: kDefaultPadding,
        ),
        privacySelectionText(
          selectedPrivacy == '0',
          // AppLocalizations.of(context).visibletoall,
          AppLocalizations.of(context).visibletoall,
          () {
            setState(() {
              selectedPrivacy = '0';
            });
          },
          context,
        ),
        privacySelectionText(
          selectedPrivacy == '1',
          AppLocalizations.of(context)
              .visibletomembersyouhavecontactedacceptedandtoallpaidmembers,
          () {
            setState(() {
              selectedPrivacy = '1';
            });
          },
          context,
        ),
        privacySelectionText(
          selectedPrivacy == '2',
          AppLocalizations.of(context).visibletomembersofyourchoice,
          () {
            setState(() {
              selectedPrivacy = '2';
            });
          },
          context,
        ),
        privacySelectionText(
          selectedPrivacy == '3',
          // 'Hide My Photo',
          AppLocalizations.of(context).hidemyphoto,
          () {
            setState(() {
              selectedPrivacy = '3';
            });
          },
          context,
        ),
        const SizedBox(
          height: kDefaultPadding,
        ),
        PPSubmitButton(
            titleText: AppLocalizations.of(context).submit,
            onClick: () {
              debugPrint('Submit tapped');
              updatePrivacySettings();
            }),
      ],
    );
  }
}

class HoroscopePrivacyWidget extends StatefulWidget {
  const HoroscopePrivacyWidget({super.key});

  @override
  State<HoroscopePrivacyWidget> createState() => _HoroscopePrivacyWidgetState();
}

class _HoroscopePrivacyWidgetState extends State<HoroscopePrivacyWidget> {
  String selectedPrivacy = '0';
  PrivacyDataModel? privacyInfo;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getPrivacyInfoFromAPI();
    });
  }

  void getPrivacyInfoFromAPI() async {
    // EasyLoading.show();
    final params = {
      "pr_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getprivacyApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetPrivacyDataResponseModel successResponse =
          GetPrivacyDataResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for messages get');
        privacyInfo = successResponse.data?.first;
        if (privacyInfo != null) {
          debugPrint('privacyInfo.mp ===> ${privacyInfo?.hp}');
          selectedPrivacy = privacyInfo?.hp ?? '0';
          debugPrint('selectedPrivacy ===> $selectedPrivacy');
        }
        if (mounted) {
          setState(() {});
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

  final ApiService apiService = ApiService();

  Future<void> updatePrivacySettings() async {
    EasyLoading.show();
    final params = {
      "MP": privacyInfo
          ?.mp, // for Mobile Privacy you can send 0, 1, 2, 3 for setting see "dropdown" spreadsheet
      "PP": privacyInfo
          ?.pp, // for Photo Privacy you can send 0, 1, 2, 3 for setting see "dropdown" spreadsheet
      "HP":
          selectedPrivacy, // for Horoscope Privacy you can send 0, 1, 2, 3 for setting see "dropdown" spreadsheet
      "pr_register_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "pr_profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
    };
    debugPrint('Horoscope Privacy Params are $params');
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      final ApiService apiService = ApiService();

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
        EasyLoading.showSuccess(
            AppLocalizations.of(context).updatedsuccessfully);
        //AppLocalizations.of(context).updatedsuccessfully
        getPrivacyInfoFromAPI();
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
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: kDefaultPadding,
        ),
        privacySelectionText(
          selectedPrivacy == '0',
          AppLocalizations.of(context).visibletoall,
          () {
            setState(() {
              selectedPrivacy = '0';
            });
          },
          context,
        ),
        privacySelectionText(
          selectedPrivacy == '1',
          AppLocalizations.of(context)
              .visibletomembersyouhavecontactedacceptedandtoallpaidmembers,
          () {
            setState(() {
              selectedPrivacy = '1';
            });
          },
          context,
        ),
        privacySelectionText(
          selectedPrivacy == '2',
          AppLocalizations.of(context)
              .showmyhoroscopetopaidmemberswhomihavecontactedresponded,
          () {
            setState(() {
              selectedPrivacy = '2';
            });
          },
          context,
        ),
        privacySelectionText(
          selectedPrivacy == '3',
          AppLocalizations.of(context).hidemyhoroscope,
          () {
            setState(() {
              selectedPrivacy = '3';
            });
          },
          context,
        ),
        const SizedBox(
          height: kDefaultPadding,
        ),
        PPSubmitButton(
            titleText: AppLocalizations.of(context).submit,
            onClick: () {
              debugPrint('Submit tapped');
              updatePrivacySettings();
            }),
      ],
    );
  }
}

class ProfileLockingWidget extends StatefulWidget {
  const ProfileLockingWidget({super.key});

  @override
  State<ProfileLockingWidget> createState() => _ProfileLockingWidgetState();
}

class _ProfileLockingWidgetState extends State<ProfileLockingWidget> {
  bool fullView = false;
  PrivacyDataModel? privacyInfo;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getPrivacyInfoFromAPI();
    });
  }

  final ApiService apiService = ApiService();

  void getPrivacyInfoFromAPI() async {
    // EasyLoading.show();
    final params = {
      "pr_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getprivacyApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetPrivacyDataResponseModel successResponse =
          GetPrivacyDataResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for messages get');
        privacyInfo = successResponse.data?.first;
        if (privacyInfo != null) {
          debugPrint('privacyInfo.mp ===> ${privacyInfo?.view}');
          fullView = privacyInfo?.view == '0';
          debugPrint('fullView ===> $fullView');
        }
        if (mounted) {
          setState(() {});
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

  Future<void> updateProfileLocalingPrivacyInfo() async {
    var params = {
      "inlineRadioOptions": fullView ? 0 : 1,
      "rid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "lang": ApiConstants.languageId,
    };
    // final authKey = getHmacHashInBase64FromString(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updateprivacysettingsinfo,
        {
          "type": '',
          "Authkey": '',
          "params": params,
        },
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
        EasyLoading.showSuccess(successResponse.data?.first.the1 ??
            AppLocalizations.of(context).updatedsuccessfully);
        getPrivacyInfoFromAPI();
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
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.rectangle,
        border: Border.all(
          color: Colors.white,
          width: 1.0,
        ),
        borderRadius: const BorderRadius.all(
          Radius.circular(12.0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            height: kDefaultPadding,
          ),
          Text(
            '${AppLocalizations.of(context).doyouwanttoshowyourprofile_fullbasic_view} *',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: appThemeMerunColor,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(
            height: kDefaultPadding,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ElevatedButton.icon(
                style: const ButtonStyle(
                  elevation: WidgetStatePropertyAll(
                    0.0,
                  ),
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.all(
                      12.0,
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(
                    Colors.white,
                  ),
                ),
                onPressed: () {
                  debugPrint('full view tapped');
                  setState(() {
                    fullView = !fullView;
                  });
                },
                icon: Icon(
                  fullView
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  size: 24.0,
                  color: fullView ? appThemeMerunColor : Colors.grey,
                ),
                label: Text(
                  AppLocalizations.of(context).fullview,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: appThemeMerunColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              ElevatedButton.icon(
                style: const ButtonStyle(
                  elevation: WidgetStatePropertyAll(
                    0.0,
                  ),
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.all(
                      12.0,
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(
                    Colors.white,
                  ),
                ),
                onPressed: () {
                  debugPrint('basic view tapped');
                  setState(() {
                    fullView = !fullView;
                  });
                },
                icon: Icon(
                  fullView
                      ? Icons.radio_button_unchecked
                      : Icons.radio_button_checked,
                  size: 24.0,
                  color: fullView ? Colors.grey : appThemeMerunColor,
                ),
                label: Text(
                  AppLocalizations.of(context).basicview,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: appThemeMerunColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
            ],
          ),
          Center(
            child: PPleadingIconTextButton(
              titleText: AppLocalizations.of(context).update,
              onClick: () {
                debugPrint('Tapped update profile');
                updateProfileLocalingPrivacyInfo();
              },
              titleColor: appThemeYellowBgColor,
              borderColor: appThemeMerunColor,
              bgColor: appThemeMerunColor,
              buttonIcon: Icon(
                Icons.account_circle,
                color: appThemeYellowBgColor,
                size: 24.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChangePasswordWidgetPS extends StatefulWidget {
  const ChangePasswordWidgetPS({super.key});

  @override
  State<ChangePasswordWidgetPS> createState() => _ChangePasswordWidgetPSState();
}

class _ChangePasswordWidgetPSState extends State<ChangePasswordWidgetPS> {
  final changePasswordForm = GlobalKey<FormState>();

  final currentPasswordController = TextEditingController();

  final newPasswordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  bool hideCurrentPassword = false;

  bool hideNewPassword = false;

  final ApiService apiService = ApiService();

  Future<void> updatePassword(
    String oldPassword,
    String newPassword,
    String confirmPassword,
  ) async {
    var params = {
      "regid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "oldpass": oldPassword,
      "newpass": newPassword,
      "confirmpass": confirmPassword,
      "lang": ApiConstants.languageId,
    };

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.changepassApp,
        {
          "type": '',
          "Authkey": '',
          "params": params,
        },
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
        currentPasswordController.text = '';
        confirmPasswordController.text = '';
        newPasswordController.text = '';
        changePasswordForm.currentState?.reset();
        debugPrint('Success Response');
        EasyLoading.showSuccess(
          AppLocalizations.of(context).updatedsuccessfully,
        );
        // gotoLoginForNewLogin();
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

  void gotoLoginForNewLogin() {
    SecureStorageService().deleteAll();
    Navigator.of(context).pushNamedAndRemoveUntil(
        AppRoutes().loginRegisterSkip, (route) => false);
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

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.rectangle,
        border: Border.all(
          color: Colors.white,
          width: 1.0,
        ),
        borderRadius: const BorderRadius.all(
          Radius.circular(12.0),
        ),
      ),
      child: Card(
        elevation: 6.0,
        child: Form(
          key: changePasswordForm,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(
                    Radius.circular(20),
                  ),
                ),
                height: 336,
                width: MediaQuery.of(context).size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: currentPasswordController,
                      hintText: AppLocalizations.of(context).currentpassword,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      errorMessage:
                          AppLocalizations.of(context).pleaseprovidevaliddata,
                      obscureText: hideCurrentPassword,
                      suffixIcon: IconButton(
                        onPressed: () {
                          debugPrint('Show Password');
                          setState(() {
                            hideCurrentPassword = !hideCurrentPassword;
                          });
                        },
                        icon: Icon(
                          Icons.remove_red_eye,
                          color: hideCurrentPassword ? Colors.grey : Colors.red,
                        ),
                      ),
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: newPasswordController,
                      hintText: AppLocalizations.of(context).newpassword,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      errorMessage:
                          AppLocalizations.of(context).pleaseprovidevaliddata,
                      obscureText: hideNewPassword,
                      suffixIcon: IconButton(
                        onPressed: () {
                          debugPrint('Show Password');
                          setState(() {
                            hideNewPassword = !hideNewPassword;
                          });
                        },
                        icon: Icon(
                          Icons.remove_red_eye,
                          color: hideNewPassword ? Colors.grey : Colors.red,
                        ),
                      ),
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: confirmPasswordController,
                      hintText: AppLocalizations.of(context).confirmpassword,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      errorMessage:
                          AppLocalizations.of(context).pleaseprovidevaliddata,
                    ),
                    //** Note: Password should be minimum 6 characters.
                    Text(
                      '** ${AppLocalizations.of(context).notepasswordshouldbeminimum6characters}',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: Colors.grey,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                    Center(
                      child: PPleadingIconTextButton(
                        titleText: AppLocalizations.of(context).update,
                        onClick: () {
                          debugPrint('Tapped update profile');
                          if (changePasswordForm.currentState!.validate()) {
                            updatePassword(
                              currentPasswordController.text,
                              newPasswordController.text,
                              confirmPasswordController.text,
                            );
                          }
                        },
                        titleColor: appThemeYellowBgColor,
                        borderColor: appThemeMerunColor,
                        bgColor: appThemeMerunColor,
                        buttonIcon: Icon(
                          Icons.account_circle,
                          color: appThemeYellowBgColor,
                          size: 24.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HideandDeleteAccountWidget extends StatefulWidget {
  const HideandDeleteAccountWidget({super.key});

  @override
  State<HideandDeleteAccountWidget> createState() =>
      _HideandDeleteAccountWidgetState();
}

class _HideandDeleteAccountWidgetState
    extends State<HideandDeleteAccountWidget> {
  bool showDeleteForm = false;
  bool isProfilehidden = false;
  AccountStatusModel? accountStatus;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getAccountStatusFromAPI();
    });
  }

  void getAccountStatusFromAPI() async {
    final params = {
      "pr_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getaccountStatus,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetAccountStatusResponseModel successResponse =
          GetAccountStatusResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for messages get');
        accountStatus = successResponse.data?.first;
        if (accountStatus != null) {
          debugPrint('privacyInfo.mp ===> ${accountStatus?.unhide}');
          isProfilehidden = accountStatus?.unhide == '0';
          debugPrint('isProfilehidden ===> $isProfilehidden');
        }
        if (mounted) {
          setState(() {});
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

  Future<void> unhideUserProfile() async {
    var params = {
      "MEMID": PPSingletonClass.instance.loggedInUser!.registerId!,
      "TYPE": 'unhide',
      "PROFID": PPSingletonClass.instance.loggedInUser!.profileId!,
      "SP": '0',
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    final ApiService apiService = ApiService();

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.hideprofile,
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
        EasyLoading.showSuccess(successResponse.data?.first.the1 ??
            AppLocalizations.of(context).updatedsuccessfully);

        getAccountStatusFromAPI();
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
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 6.0,
          vertical: 8.0,
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.all(
                  Radius.circular(20),
                ),
                border: Border.all(
                  color: Colors.black,
                ),
              ),
              child: Column(
                children: [
                  isProfilehidden
                      ? RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            children: <TextSpan>[
                              TextSpan(
                                text: AppLocalizations.of(context)
                                    .youhavenowprotectedyourprofileothermemberscannotaccessyourprofiletemporarilyifyouwanttounprotectyouprofile,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox.shrink(),
                  isProfilehidden
                      ? Text(
                          AppLocalizations.of(context).tounhideyourprofile,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.red,
                                    fontWeight: FontWeight.w500,
                                  ),
                        )
                      : Text(
                          AppLocalizations.of(context).tohideyourprofile,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.red,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).clickhere,
                    onClick: () {
                      debugPrint(AppLocalizations.of(context).clickhere);
                      isProfilehidden
                          ? unhideUserProfile()
                          : showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return Dialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.0),
                                    side: const BorderSide(
                                      color: Colors.black,
                                    ),
                                  ),
                                  //this right here
                                  child: HideAccountDurationPopup(
                                    hidestatus:
                                        isProfilehidden ? 'unhide' : 'hide',
                                    onClick: () {
                                      debugPrint(
                                          'Account api done lets get new status');
                                      getAccountStatusFromAPI();
                                    },
                                  ),
                                );
                              },
                            );
                    },
                    titleColor: Colors.white,
                    borderColor: appThemeMerunColor,
                    bgColor: appThemeMerunColor,
                  ),
                  isProfilehidden
                      ? const SizedBox.shrink()
                      : RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            children: <TextSpan>[
                              TextSpan(
                                text:
                                    // 'Note: Once you hide your profile your details will not be visible to any members. You can hide your profile for some days (or) months (or) year and retain back your account.',
                                    AppLocalizations.of(context)
                                        .noteonceyouhideyourprofileyourdetailswillnotbevisibletoanymembersyoucanhideyourprofileforsomedaysormonthsoryearandretainbackyouraccount,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                              ),
                            ],
                          ),
                        ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                AppLocalizations.of(context).or,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.all(
                  Radius.circular(20),
                ),
                border: Border.all(
                  color: Colors.black,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    AppLocalizations.of(context).topermanentlydeleteyourprofile,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).clickhere,
                    onClick: () {
                      debugPrint(AppLocalizations.of(context).clickhere);
                      setState(() {
                        showDeleteForm = true;
                      });
                    },
                    titleColor: Colors.white,
                    borderColor: appThemeMerunColor,
                    bgColor: appThemeMerunColor,
                  ),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(
                          text:
                              // '** Note: Profile once Deleted cannot be Restored.',
                              AppLocalizations.of(context)
                                  .noteprofileoncedeletedcannotberestored,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  showDeleteForm
                      ? const DeleteAccountWidget()
                      : const SizedBox(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HideAccountDurationPopup extends StatefulWidget {
  final String hidestatus;
  final Function onClick;

  const HideAccountDurationPopup({
    super.key,
    required this.hidestatus,
    required this.onClick,
  });

  @override
  State<HideAccountDurationPopup> createState() =>
      _HideAccountDurationPopupState();
}

class _HideAccountDurationPopupState extends State<HideAccountDurationPopup> {
  int selectedDurationIndex = 0;

  Future<void> hideUserProfile() async {
    var params = {
      "MEMID": PPSingletonClass.instance.loggedInUser!.registerId!,
      "TYPE": widget.hidestatus,
      "PROFID": PPSingletonClass.instance.loggedInUser!.profileId!,
      "SP": (selectedDurationIndex + 1).toString(),
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    final ApiService apiService = ApiService();

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.hideprofile,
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
        EasyLoading.showSuccess(successResponse.data?.first.the1 ??
            AppLocalizations.of(context).updatedsuccessfully);
        popView();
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

  void popView() {
    Navigator.of(context).pop();
    widget.onClick();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            AppLocalizations.of(context).pleaseselect,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          privacySelectionText(
            selectedDurationIndex == 0,
            '7 ${AppLocalizations.of(context).days}',
            () {
              setState(() {
                selectedDurationIndex = 0;
              });
              debugPrint('7 days selected $selectedDurationIndex');
            },
            context,
          ),
          privacySelectionText(
            selectedDurationIndex == 1,
            '15 ${AppLocalizations.of(context).days}',
            () {
              setState(() {
                selectedDurationIndex = 1;
              });
              debugPrint('15 days selected $selectedDurationIndex');
            },
            context,
          ),
          privacySelectionText(
            selectedDurationIndex == 2,
            '1 ${AppLocalizations.of(context).months}',
            () {
              setState(() {
                selectedDurationIndex = 2;
              });
              debugPrint('1 Month selected $selectedDurationIndex');
            },
            context,
          ),
          privacySelectionText(
            selectedDurationIndex == 3,
            '3 ${AppLocalizations.of(context).months}',
            () {
              setState(() {
                selectedDurationIndex = 3;
              });
              debugPrint('3 Months selected $selectedDurationIndex');
            },
            context,
          ),
          privacySelectionText(
            selectedDurationIndex == 4,
            '6 ${AppLocalizations.of(context).months}',
            () {
              setState(() {
                selectedDurationIndex = 4;
              });
              debugPrint('6 Months selected $selectedDurationIndex');
            },
            context,
          ),
          privacySelectionText(
            selectedDurationIndex == 5,
            '12 ${AppLocalizations.of(context).months}',
            () {
              setState(() {
                selectedDurationIndex = 5;
              });
              debugPrint('12 Months selected $selectedDurationIndex');
            },
            context,
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PPCTextButton(
                titleText: AppLocalizations.of(context).submit,
                onClick: () {
                  debugPrint('Submit tapped');
                  hideUserProfile();
                },
                titleColor: Colors.white,
                borderColor: appThemeMerunColor,
                bgColor: appThemeMerunColor,
              ),
              PPCTextButton(
                titleText: AppLocalizations.of(context).close,
                onClick: () {
                  debugPrint('Close tapped');
                  Navigator.of(context).pop();
                },
                titleColor: appThemeMerunColor,
                borderColor: appThemeYellowBgColor,
                bgColor: appThemeYellowBgColor,
              ),
            ],
          )
        ],
      ),
    );
  }
}

class DeleteAccountWidget extends StatefulWidget {
  const DeleteAccountWidget({super.key});

  @override
  State<DeleteAccountWidget> createState() => _DeleteAccountWidgetState();
}

class _DeleteAccountWidgetState extends State<DeleteAccountWidget> {
  final leaveMessageForm = GlobalKey<FormState>();

  final commentsController = TextEditingController();

  final passwordController = TextEditingController();

  MyDropDownItemModel selectedDeleteReason = deleteAccountReaonsList.first;

  // Future<void> getDeleteReasons() async {
  //   var params = {
  //     "type": "",
  //     "Authkey": "",
  //     "params": {
  //       "lang": ApiConstants.languageId,
  //     }
  //   };

  //   final authKey = getHmacHashInBase64FromJSON(params);

  //   final ApiService apiService = ApiService();

  //   try {
  //     EasyLoading.show();

  //     Response baseResponse = await apiService.post(
  //       ApiConstants.deletedreasons,
  //       {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
  //     );
  //     String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

  //     GetDeleteReasonsResponseModel successResponse =
  //         GetDeleteReasonsResponseModel.fromJson(
  //       jsonDecode(
  //         responseBody,
  //       ),
  //     );
  //     if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
  //       EasyLoading.dismiss();
  //       debugPrint('Success Response');
  //       if (successResponse.data != null) {
  //         Map<String, String> reasons = successResponse.data!.first;
  //         setState(() {
  //           deleteAccountReaonsList = reasons.values.toList();
  //         });
  //       }
  //     } else {
  //       EasyLoading.showError(
  //         successResponse.errorDetails?.first.errorDescription ?? "API Error",
  //       );
  //     }
  //   } on AppException catch (error) {
  //     EasyLoading.dismiss();
  //     EasyLoading.showError(
  //       error.toString(),
  //     );
  //   }
  // }

 void showDeleteAlertDialog({
  required BuildContext context,
  required String comment,
  required String sreason,
  required String password,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titlePadding: const EdgeInsets.only(top: 24),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      actionsPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      title: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(10),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: Colors.red,
              size: 32,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context).deleteaccount,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
      content: Text(
        AppLocalizations.of(context)
            .areyousureyouwanttodeleteyouraccountallyourdatawillbepermanentlyremovedthisactioncannotbeundone,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
              deleteUserProfile(comment, password, sreason); // Proceed with delete
            },
            child: Text(
              AppLocalizations.of(context).delete,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppLocalizations.of(context).cancel),
          ),
        ),
      ],
    ),
  );
}

  Future<void> deleteUserProfile(
    String comment,
    String password,
    String reason,
  ) async {
    var params = {
      "MEMID": PPSingletonClass.instance.loggedInUser!.registerId!,
      "TYPE": selectedDeleteReason.value,
      "PROFID": PPSingletonClass.instance.loggedInUser!.profileId!,
      "COMMENT": 'reason: $reason $comment',
      "PASS": password,
      "lang": ApiConstants.languageId,
    };
    debugPrint('Delete Profile Params are $params');
    final authKey = getHmacHashInBase64FromJSON(params);

    final ApiService apiService = ApiService();

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.deleteprofile,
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
        EasyLoading.showSuccess(successResponse.data?.first.the1 ??
            AppLocalizations.of(context).updatedsuccessfully);
        popView();
        SecureStorageService().deleteAll();
        Navigator.of(context).pushNamedAndRemoveUntil(
            AppRoutes().loginRegisterSkip, (route) => false);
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

  void popView() {
    Navigator.of(context).pop();
  }

  @override
  void initState() {
    super.initState();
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

    return Form(
      key: leaveMessageForm,
      child: Column(
        children: [
          DropDownOption(
            titleLabel: AppLocalizations.of(context).reason,
            errorMessage: AppLocalizations.of(context).pleaseselect,
            selectedValue: selectedDeleteReason,
            valuesList: deleteAccountReaonsList,
            onChanged: (MyDropDownItemModel newValue) {
              setState(() {
                selectedDeleteReason = newValue;
              });
            },
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.name,
            controller: commentsController,
            hintText: AppLocalizations.of(context).comments,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.password,
            controller: passwordController,
            enableBorder: enabeldBorder,
            hintText: AppLocalizations.of(context).confirmpassword,
            focusedBorder: focusedBorder,
            maxLength: 10,
          ),
          const SizedBox(
            height: kDefaultPadding,
          ),
          PPleadingIconTextButton(
            titleText: AppLocalizations.of(context).deletenow,
            onClick: () {
              debugPrint('Submit Leave a message tapped');
              if ((leaveMessageForm.currentState?.validate() ?? false)) {
                var commentsString = commentsController.text;
                var passwordString = passwordController.text;
                debugPrint(
                  'commentsString $commentsString passwordString $passwordString',
                );
                showDeleteAlertDialog(
                  comment: commentsString,
                  password: passwordString,
                  context: context,
                  sreason: selectedDeleteReason.value,
                );
                commentsController.text = '';
                passwordController.text = '';
                selectedDeleteReason = deleteAccountReaonsList.first;
                leaveMessageForm.currentState?.reset();
              }
            },
            titleColor: appThemeYellowBgColor,
            borderColor: appThemeMerunColor,
            bgColor: appThemeMerunColor,
            buttonIcon: Icon(
              Icons.account_circle,
              size: 24.0,
              color: appThemeYellowBgColor,
            ),
          ),
        ],
      ),
    );
  }
}
