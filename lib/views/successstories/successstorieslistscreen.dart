import 'package:flutter/material.dart';
import 'package:pellipandiri/models/homeblresponsemodel.dart';
import 'package:pellipandiri/models/successstoriesresponsemodel.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriwidget.dart';
import 'package:pellipandiri/viewcomponents/shareyoursuccessstorybutton.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';

import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/views/successstories/successstorydetailsscreen.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class SuccessStoriesListScreen extends StatefulWidget {
  const SuccessStoriesListScreen({super.key});

  @override
  State<SuccessStoriesListScreen> createState() =>
      _SuccessStoriesListScreenState();
}

class _SuccessStoriesListScreenState extends State<SuccessStoriesListScreen> {
  int startingYear = 2009;

//this is by default set year

  int selectedYear = 2011;

  int currentYear = DateTime.now().year;
  List yearList =
      List.generate((DateTime.now().year - 2009) + 1, (index) => 2009 + index);

  List<SuccessStoryProfile> storiesList = [];
  final ApiService apiService = ApiService();

// Display the stories year wise

  Future<void> getSuccessStoriesList() async {
    var params = {
      "year": '$selectedYear',
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.successStories,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      SuccessStoriesResponse successResponse = SuccessStoriesResponse.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          storiesList = successResponse.data ?? [];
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
    debugPrint('Success Stories List Screen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getSuccessStoriesList();
    });
  }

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
                AppLocalizations.of(context).successstories,
              ),
            ),
            SizedBox(
              height: 40.0,
              width: MediaQuery.of(context).size.width * 0.9,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: yearList.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: TextButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        (selectedYear == yearList[index])
                            ? appThemeYellowBgColor
                            : Colors.white,
                      ),
                      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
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
                      debugPrint('Year tapped selectedYear ===> $selectedYear');
                      selectedYear = yearList[index];
                      if (2020 <= selectedYear && selectedYear <= 2023) {
                        if (mounted) {
                          setState(() {});
                        }
                      } else {
                        getSuccessStoriesList();
                      }
                    },
                    child: Text(
                      '${yearList[index]}',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: appThemeMerunColor,
                          ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            (2020 <= selectedYear && selectedYear <= 2022)
                ? Padding(
                    padding: const EdgeInsets.only(top: 230, bottom: 200),
                    child: Text(
                      AppLocalizations.of(context)
                          .servicesstoppedduetocovid19pandemic,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.black,
                          ),
                    ),
                  )
                : (selectedYear == 2023)
                    ? Padding(
                        padding: const EdgeInsets.only(top: 230, bottom: 200),
                        child: Text(
                          AppLocalizations.of(context).serviceshasbeenstopped,
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.black,
                                  ),
                        ),
                      )
                    : Expanded(
                        child: ListView.builder(
                            scrollDirection: Axis.vertical,
                            itemCount: storiesList.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4.0,
                                  vertical: 8.0,
                                ),
                                child: successStoryCardBordered(
                                  storiesList[index].attachPhotoThumbnail ?? '',
                                  // 'https://media.istockphoto.com/id/1321754984/photo/attractive-happy-north-indian-couple-in-traditional-dress.webp?b=1&s=170667a&w=0&k=20&c=M-0Y8a3LK6Y_SuiuPgH34Ix6wItESkJ4Ro1bVKFiIWQ=',
                                  storiesList[index].groomName ?? '',
                                  storiesList[index].groomProfileid ?? '',
                                  storiesList[index].brideName ?? '',
                                  storiesList[index].brideProfileid ?? '',
                                  (index.isEven),
                                  () {
                                    //debugPrint('Read more tapped');
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (BuildContext context) =>
                                            SuccessStoryInfoScreen(
                                          brideId: storiesList[index]
                                                  .brideProfileid ??
                                              '',
                                          groomId: storiesList[index]
                                                  .groomProfileid ??
                                              '',
                                        ),
                                      ),
                                    );
                                  },
                                  context,
                                ),
                              );
                            }),
                      ),
            // const SizedBox(
            //   height: kDefaultPaddin / 2,
            // ),
            const ShareYourSuccessStoryButton(),
          ],
        ),
      ),
    );
  }
}
