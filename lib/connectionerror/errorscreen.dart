import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';

class ErrorScreen extends StatefulWidget {
  const ErrorScreen({super.key});

  @override
  State<ErrorScreen> createState() => _ErrorPageState();
}

class _ErrorPageState extends State<ErrorScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Image(image: AssetImage("assets/error.png")),
            Text(
              AppLocalizations.of(context).error,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: appThemeMerunColor,
                  ),
            ),
            Text(
              AppLocalizations.of(context).errorfailedsubtext,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
            ),
            const SizedBox(
              height: 40,
            ),
            // PPCTextButton(
            //   titleText: AppLocalizations.of(context).retry,
            //   onClick: () {
            //     debugPrint('click try again ok');

            //   },
            //   titleColor: appThemeMerunColor,
            //   borderColor: appThemeMerunColor,
            //   bgColor: appThemeYellowBgColor,

            // ),
            Container(
              height: 56.0,
              width: 200,
              padding: const EdgeInsets.all(8),
              child: ElevatedButton(
                onPressed: () {
                  debugPrint('click retry button ok');
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    appThemeYellowBgColor,
                  ),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context).retry,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: appThemeMerunColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
