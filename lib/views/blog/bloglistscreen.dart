import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pellipandiri/models/blogsresponsemodel.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/views/blog/blogdetailsscreen.dart';
import 'package:pellipandiri/views/blog/blogsubscriptionwidget.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';

class BlogsListScreen extends StatefulWidget {
  const BlogsListScreen({super.key});

  @override
  State<BlogsListScreen> createState() => _BlogsListScreenState();
}

class BlogFilterItemModel {
  String label;
  bool isSelected;

  BlogFilterItemModel(this.label, this.isSelected);
}

class _BlogsListScreenState extends State<BlogsListScreen> {
  final List<BlogFilterItemModel> _chipsList = [
    BlogFilterItemModel(
        (PPSingletonClass.instance.userLanguageCode == 'te')
            ? 'భారతీయ వివాహాలు'
            : 'Indian Weddings',
        false),
    BlogFilterItemModel(
        (PPSingletonClass.instance.userLanguageCode == 'te')
            ? 'హ్యాపీ మ్యారేజ్ చిట్కాలు'
            : 'Happy Marriage Tips',
        false),
    BlogFilterItemModel(
        (PPSingletonClass.instance.userLanguageCode == 'te')
            ? 'స్ఫూర్తిదాయక బంధాలు'
            : 'Inspiring Bonds',
        false),
    BlogFilterItemModel(
        (PPSingletonClass.instance.userLanguageCode == 'te')
            ? 'వైరల్/ట్రెండింగ్'
            : 'Viral/Trending',
        false),
  ];

  void updateChipSelection(
    int index,
    bool value,
  ) {
    for (var i = 0; i < _chipsList.length; i++) {
      if (i == index) {
        _chipsList[i].isSelected = value;
        blogSessionId = index + 1;
        blogName = _chipsList[i].label;
      } else {
        _chipsList[i].isSelected = false;
      }
    }
    getDataFromAPI();
  }

  List<Widget> filterChipsList() {
    List<Widget> chips = [];
    for (int i = 0; i < _chipsList.length; i++) {
      Widget item = Padding(
        padding: const EdgeInsets.only(left: 8, right: 4),
        child: FilterChip(
          elevation: _chipsList[i].isSelected ? 4 : 1,
          shadowColor: appThemeMerunColor.withOpacity(0.3),
          checkmarkColor: Colors.white,
          label: Text(_chipsList[i].label),
          labelStyle: GoogleFonts.poppins(
            color: _chipsList[i].isSelected ? Colors.white : appThemeMerunColor,
            fontWeight:
                _chipsList[i].isSelected ? FontWeight.w600 : FontWeight.w500,
            fontSize: 13,
          ),
          backgroundColor:
              _chipsList[i].isSelected ? appThemeMerunColor : Colors.white,
          selectedColor: appThemeMerunColor,
          side: BorderSide(
            color: _chipsList[i].isSelected
                ? appThemeMerunColor
                : appThemeMerunColor.withOpacity(0.3),
            width: 1,
          ),
          selected: _chipsList[i].isSelected,
          onSelected: (bool value) {
            setState(() {
              updateChipSelection(i, value);
            });
          },
        ),
      );
      chips.add(item);
    }
    return chips;
  }

  Widget blogListItem(
    String titleString,
    String contentString,
    String imageUrl,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image section with gradient overlay
            Stack(
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                  ),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.fill,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade200,
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 50,
                          color: Colors.grey.shade400,
                        ),
                      );
                    },
                    headers: {"referer": ApiConstants.referVal},
                  ),
                ),
                // Gradient overlay for better text readability
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.1),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Content section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titleString,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    contentString,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Read more button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: appThemeMerunColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Read More',
                          style: GoogleFonts.poppins(
                            color: appThemeMerunColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: appThemeMerunColor,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<BlogModel> blogsList = [];
  final ApiService apiService = ApiService();

  int blogSessionId = 0;
  String blogName = (PPSingletonClass.instance.userLanguageCode == 'te')
      ? 'భారతీయ వివాహాలు'
      : 'Indian Weddings';

  Future<void> getDataFromAPI() async {
    var params = {
      "blog_session_id": blogSessionId,
      "blog_name": '',
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.blogPages,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetBlogsResponse successResponse = GetBlogsResponse.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          blogsList = successResponse.data ?? [];
        });
      } else {
        debugPrint('Success Response');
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
    debugPrint('Blogs Screen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      updateChipSelection(0, true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.grey.shade50,
            Colors.white,
          ],
        ),
      ),
      child: Column(
        children: [
          // Container(
          //   padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.grey.withOpacity(0.1),
          //         spreadRadius: 1,
          //         blurRadius: 5,
          //         offset: const Offset(0, 2),
          //       ),
          //     ],
          //   ),
          //   child: Column(
          //     children: [
          //       Text(
          //         AppLocalizations.of(context).blog,
          //         style: GoogleFonts.poppins(
          //           fontSize: 28,
          //           fontWeight: FontWeight.w700,
          //           color: appThemeMerunColor,
          //         ),
          //       ),
          //       const SizedBox(height: 4),
          //       Container(
          //         height: 3,
          //         width: 50,
          //         decoration: BoxDecoration(
          //           color: appThemeYellowBgColor,
          //           borderRadius: BorderRadius.circular(2),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: ListView(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: filterChipsList(),
            ),
          ),
          Expanded(
            child: blogsList.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 16),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (BuildContext context) =>
                                BlogDetailsScreen(
                              blog: blogsList[index],
                            ),
                          ),
                        ),
                        child: blogListItem(
                          blogsList[index].enBlogTitle ?? '',
                          blogsList[index].enBlogDescription ?? '',
                          blogsList[index].enBlogImage ?? '',
                        ),
                      );
                    },
                    itemCount: blogsList.length,
                  )
                : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.article_outlined,
                          size: 80,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppLocalizations.of(context).nodataavailable,
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          const BlogSubscriptionWidget(),
          const SizedBox(height: kDefaultPadding),
        ],
      ),
    );
  }
}
