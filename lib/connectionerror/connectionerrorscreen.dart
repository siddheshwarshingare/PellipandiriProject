import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class ConnectionErrorScreen extends StatefulWidget {
  const ConnectionErrorScreen({super.key});

  @override
  State<ConnectionErrorScreen> createState() => _ErrorPageState();
}

class _ErrorPageState extends State<ConnectionErrorScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Image(image: AssetImage("assets/connectionfailed.png")),
            Text(
              AppLocalizations.of(context).connectionfailed,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: appThemeMerunColor,
                  ),
            ),
            Text(
              AppLocalizations.of(context).connectionfailedsubttext,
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
            //   titleText: AppLocalizations.of(context).tryagain,
            //   onClick: () {
            //     debugPrint('click retry button ok ');

            //   },
            //   titleColor: appThemeMerunColor,
            //   borderColor: appThemeMerunColor,
            //   bgColor: appThemeYellowBgColor,

            // ),
            ElevatedButton(
              onPressed: () {
                debugPrint('click try again button ok');
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: appThemeYellowBgColor,
                  padding: const EdgeInsets.symmetric(horizontal: 50)),
              child: Text(
                AppLocalizations.of(context).tryagain,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: appThemeMerunColor,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
