import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/successstoriesresponsemodel.dart';
import 'package:pellipandiri/viewcomponents/shareyoursuccessstorybutton.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';

import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class SuccessStoryInfoScreen extends StatefulWidget {
  final String brideId;
  final String groomId;
  const SuccessStoryInfoScreen({
    super.key,
    required this.brideId,
    required this.groomId,
  });

  @override
  State<SuccessStoryInfoScreen> createState() => _SuccessStoryInfoScreenState();
}

class _SuccessStoryInfoScreenState extends State<SuccessStoryInfoScreen> {
  SuccessStoryDetails? successStoryDetails;
  final ApiService apiService = ApiService();

  Future<void> getSuccessStoryDetails() async {
    var params = {
      "birde": widget.brideId,
      "groom": widget.groomId,
      "lang":
          (ApiConstants.languageId == "eng") ? ApiConstants.languageId : "tel"
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.ssDetails,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessStoryDetailsResponse successResponse =
          SuccessStoryDetailsResponse.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');

        setState(() {
          successStoryDetails = successResponse.data?.first;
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
    debugPrint('Success Story Details Screen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getSuccessStoryDetails();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: titleWithDecorationBottom(
          context,
          AppLocalizations.of(context).successstories,
        ),
        elevation: 0.0,
      ),
      body: (successStoryDetails != null)
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(11),
                        child: Image.network(
                          successStoryDetails?.attachPhotoPath ?? '',
                          width: MediaQuery.of(context).size.width * 0.9,
                          height: 350,
                          fit: BoxFit.fill,
                          // loadingBuilder: (context, child, loadingProgress) =>
                          //     const Center(
                          //   child: CircularProgressIndicator(),
                          // ),
                          errorBuilder: (context, error, stackTrace) {
                            debugPrint('Error in loading image $error');
                            return const Center(
                              child: Icon(
                                Icons.error,
                              ),
                            );
                          },
                          headers: {"referer": ApiConstants.referVal},
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              successStoryDetails?.brideName ?? '',
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: appThemeMerunColor,
                                  ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                AppLocalizations.of(context).weds,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.pattaya(
                                  fontSize: 14.0,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              successStoryDetails?.groomName ?? '',
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: appThemeMerunColor,
                                  ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width / 2,
                          child: Divider(
                            height: 1.5,
                            color: appThemeMerunColor,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width / 2,
                          child: Divider(
                            height: 1.5,
                            color: appThemeMerunColor,
                          ),
                        ),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              successStoryDetails?.brideProfileid ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.black,
                                  ),
                            ),
                            const SizedBox(
                              width: kDefaultPadding / 2,
                            ),
                            Text(
                              successStoryDetails?.groomProfileid ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.black,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: (successStoryDetails?.description != null)
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(10.0),
                                child: Container(
                                  width: 350,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color:
                                          const Color.fromARGB(255, 34, 30, 31),
                                      width: 2.0,
                                    ),
                                    borderRadius:
                                        //Radius of outer border
                                        BorderRadius.circular(10.0),
                                  ),
                                  child: Text(
                                    successStoryDetails?.description ?? '',
                                    textAlign: TextAlign.left,
                                    maxLines: null,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black,
                                        ),
                                  ),
                                ),
                              )
                            : Text(
                                AppLocalizations.of(context).nomatchesfound,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: appThemeMerunColor,
                                      //color: Colors.black
                                    ),
                              ),
                        //const Center(child: Text("No Data Available")),
                      ),
                    ),
                    const ShareYourSuccessStoryButton(),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}
