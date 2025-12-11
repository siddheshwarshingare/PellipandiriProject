import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/models/faqsresponsemodel.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//                 AppLocalizations.of(context).faqsfull,

Widget expSectionTitle(
  String titleString, {
  double fontSize = 16,
}) {
  return RichText(
    text: TextSpan(
      children: [
        TextSpan(
          text: titleString,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: fontSize,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

Widget expSectionContent(
  String answer,
) {
  return RichText(
    text: TextSpan(
      children: [
        TextSpan(
          text: answer,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 12.0,
            fontWeight: FontWeight.normal,
          ),
        ),
      ],
    ),
  );
}

Widget expSectionContentFAQ(
  String question,
  String answer,
) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "$question \n",
        style: GoogleFonts.poppins(
          color: Colors.black,
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),

      HtmlWidget(answer),

      Text(
        '\n',
        style: GoogleFonts.poppins(
          color: Colors.black,
          fontSize: 4.0,
          fontWeight: FontWeight.normal,
        ),
      ),

      // TextSpan(
      //   text: answer,
      //   style: GoogleFonts.poppins(
      //     color: Colors.grey,
      //     fontSize: 12.0,
      //     fontWeight: FontWeight.normal,
      //   ),
      // ),
    ],
  );
}

class FAQSScreen extends StatefulWidget {
  const FAQSScreen({super.key});

  @override
  State<FAQSScreen> createState() => _FAQSScreenState();
}

class _FAQSScreenState extends State<FAQSScreen> {
  List<String> faqSections = [];
  late Map<String, List<FAQModel>> faqsdata;
  final ApiService apiService = ApiService();

  int currentYear = DateTime.now().year;

  Future<void> getDataFromAPI() async {
    EasyLoading.show();
    final params = {
      "Questions": "",
      "lang": ApiConstants.langId,
    };
    debugPrint('Language ID: ${ApiConstants.languageId}');
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        (PPSingletonClass.instance.userLanguageCode == 'en')
            ? ApiConstants.faqs
            : ApiConstants.faqsTelugu,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      FaqsResponseModel successResponse = FaqsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (successResponse.data != null) {
          setState(() {
            faqsdata = successResponse.data!;
            faqSections = faqsdata.keys.toList();
          });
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

  @override
  void initState() {
    super.initState();
    debugPrint('FAQSScreen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDataFromAPI();
    });
  }

  @override
  Widget build(BuildContext context) {
    late List<Step> steps = List.generate(faqSections.length, (index) {
      List<FAQModel> questionsAndAnswers = faqsdata[faqSections[index]] ?? [];
      return Step(
        title: expSectionTitle(faqSections[index]),
        state: StepState.indexed,
        content:
            // ListView.builder(
            //   scrollDirection: Axis.vertical,
            //   shrinkWrap: true,
            //   itemBuilder: (context, index) {
            //     return expSectionContentFAQ(
            //       questionsAndAnswers[index].question ?? '',
            //       questionsAndAnswers[index].answer ?? '',
            //     );
            //   },
            //   itemCount: questionsAndAnswers.length,
            // ),
            Column(
          children: List.generate(
            questionsAndAnswers.length,
            (index) => expSectionContentFAQ(
              questionsAndAnswers[index].question ?? '',
              questionsAndAnswers[index].answer ?? '',
            ),
          ),
        ),
      );
    });

    Widget renderSteps() {
      return ExpansionPanelList.radio(
        dividerColor: Colors.grey,
        expandIconColor: Colors.black,
        elevation: 0.0,
        children: steps.map<ExpansionPanelRadio>((Step step) {
          return ExpansionPanelRadio(
            headerBuilder: (BuildContext context, bool isExpanded) {
              return step.title;
            },
            body: step.content,
            value: step.title,
          );
        }).toList(),
      );
    }

    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: titleWithDecorationBottom(
                context,
                // 'Frequently Asked Questions',
                AppLocalizations.of(context).faqsfull,
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 4.0,
                ),
                shrinkWrap: true,
                children: [renderSteps()],
              ),
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
          ],
        ),
      ),
    );
  }
}
