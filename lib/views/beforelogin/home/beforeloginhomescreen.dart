import 'package:flutter/material.dart';
import 'package:pellipandiri/greetingpopup.dart';

import 'package:pellipandiri/views/beforelogin/home/blhpsections.dart';
import 'package:pellipandiri/models/beforeloginhomeresponse.dart';
import 'package:pellipandiri/models/homeblresponsemodel.dart';

import 'package:pellipandiri/services/apierrors.dart';
import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';

class BLoginHomeScreen extends StatefulWidget {
  const BLoginHomeScreen({super.key});

  @override
  State<BLoginHomeScreen> createState() => _BLoginHomeScreenState();
}

class _BLoginHomeScreenState extends State<BLoginHomeScreen> {
  String message = '';

  List<FeaturedProfile> featuredProfiles = [];
  List<SuccessStoryProfile> successProfiles = [];
  List<String> carouselImagesList = [];

  int currentYear = DateTime.now().year;

  final ApiService apiService = ApiService();

  Future<void> getDataFromAPI() async {
    EasyLoading.show();
    final params = {
      "Package_name": "Regular_packages",
      "year": "rand",
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.home,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      BeforeLoginHomeResponseModel successResponse =
          BeforeLoginHomeResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        featuredProfiles = successResponse.data?.first.featured ?? [];
        successProfiles = successResponse.data?.first.success ?? [];
        debugPrint(
          'featuredProfiles length ${featuredProfiles.length} \n successProfiles length ${successProfiles.length}',
        );
        getCarouselImagesAPI();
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

  Future<void> getCarouselImagesAPI() async {
    final params = {
      "carousel": "",
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.getCarousel,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetCarouselResponseModel successResponse =
          GetCarouselResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        carouselImagesList = successResponse.data?.first.images ?? [];
        debugPrint(
          'carouselImagesList length ${carouselImagesList.length}',
        );
        if (mounted) {
          setState(() {});
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
        if (mounted) {
          setState(() {});
        }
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
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      getDataFromAPI();
      GreetingHandler().fetchAndShowGreeting(context);
      // DateTime serverTime = await ServerTimeService.getServerTime();
      // final saleStatus = ServerTimeResponse.fromServerTime(serverTime);
      // if (saleStatus.isDiscountActive) {
      //   asahdamOffers();
      // }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: MediaQuery.sizeOf(context).width <= 480 ? 256 : 350,
            // height: 256,
            child: BLoginHomePageSection1(
              carouselImagesList: carouselImagesList,
            ),
          ),
          (featuredProfiles.isNotEmpty)
              ? SizedBox(
                  height: 200,
                  child: BLoginHomePageFeaturedProfiles(
                    featuredProfiles: featuredProfiles,
                  ),
                )
              : const SizedBox(),
          const BLoginHomeWhyEenaduPellipandiri(),
          const YouTubeAdd(),
          const SizedBox(
            height: 220,
            child: BLoginHomePagePackages(),
          ),
          (successProfiles.isNotEmpty)
              ? SizedBox(
                  height: MediaQuery.sizeOf(context).width <= 480 ? 340 : 360,
                  child: BLoginHomePageSucessStories(
                    successStoryProfiles: successProfiles,
                  ),
                )
              : const SizedBox(),

          //  Center(
          //    child: PPTextButton(
          //     titleText: AppLocalizations.of(context).addreview,
          //     onClick: () {
          //       debugPrint('Tapped view more stories');
          //       Navigator.of(context).pushNamed(
          //         AppRoutes().successStoriesList,
          //       );
          //     }),
          //  ),
          const SizedBox(
            height: 590,
            child: BLoginHomePageBeginJourneyWithUs(),
          ),
        ],
      ),
    );
  }
}
