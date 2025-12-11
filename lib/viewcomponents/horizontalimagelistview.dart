import 'dart:async';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:flutter/material.dart';
import 'package:pellipandiri/services/apiconstants.dart';

class HorizontalImagesListView extends StatefulWidget {
  final List<String> imagesList;
  final bool isVerified;
  final bool isPremium;
  final bool isNumberingNeeded;
  const HorizontalImagesListView(
      {super.key,
      required this.imagesList,
      this.isVerified = false,
      this.isPremium = false,
      this.isNumberingNeeded = false});

  @override
  State<HorizontalImagesListView> createState() =>
      _HorizontalImagesListViewState();
}

class _HorizontalImagesListViewState extends State<HorizontalImagesListView> {
  int _currentPage = 0;
  late Timer _timer;

  final PageController _pageController = PageController(
    initialPage: 0,
    viewportFraction: 1,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _timer = Timer.periodic(const Duration(seconds: 10), (Timer timer) {
        if (_currentPage < (widget.imagesList.length - 1)) {
          _currentPage++;
        } else {
          _currentPage = 0;
        }

        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeIn,
        );
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer.cancel();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return PageView.builder(
      itemCount: widget.imagesList.length,
      controller: _pageController,
      onPageChanged: (index) {
        setState(() {
          _currentPage = index;
        });
      },
      itemBuilder: (_, i) {
        return InkWell(
          onTap: () {
            showImageViewer(
              context,
              Image.network(
                widget.imagesList[i],
                headers: {"referer": ApiConstants.referVal},
              ).image,
              swipeDismissible: true,
              doubleTapZoomable: true,
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15.0),
              child: Stack(
                children: [
                  // Main image logic (unchanged)
                  (widget.isVerified == false && widget.isPremium == false)
                      ? Image.network(
                          widget.imagesList[i],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            debugPrint('Error in loading image $error');
                            return const Center(child: Icon(Icons.error));
                          },
                          headers: {"referer": ApiConstants.referVal},
                        )
                      : Stack(
                          children: [
                            ClipRRect(
                              child: Image.network(
                                widget.imagesList[i],
                                fit: BoxFit.fill,
                                errorBuilder: (context, error, stackTrace) {
                                  debugPrint('Error in loading image $error');
                                  return const Center(
                                    child: Icon(Icons.error),
                                  );
                                },
                                headers: {"referer": ApiConstants.referVal},
                              ),
                            ),
                            Positioned(
                              top: 5,
                              right: 5,
                              child: widget.isVerified
                                  ? Icon(
                                      Icons.verified,
                                      color: Colors.green,
                                      size: screenWidth * 0.07,
                                    )
                                  : const SizedBox(),
                            ),
                            widget.isPremium
                                ? Align(
                                    alignment: Alignment.topLeft,
                                    child: Container(
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                              'assets/premiumlogot.png'),
                                        ),
                                      ),
                                      width: screenWidth * 0.2,
                                      height: screenWidth * 0.2,
                                    ),
                                  )
                                : const SizedBox(),
                          ],
                        ),

                  // Numbering overlay
                  if (widget.imagesList.length > 1 && widget.isNumberingNeeded)
                    Positioned(
                      bottom: 8,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "${_currentPage + 1} of ${widget.imagesList.length}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
