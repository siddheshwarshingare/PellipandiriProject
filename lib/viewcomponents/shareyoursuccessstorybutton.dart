import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class ShareYourSuccessStoryButton extends StatefulWidget {
  const ShareYourSuccessStoryButton({super.key});

  @override
  State<ShareYourSuccessStoryButton> createState() =>
      _ShareYourSuccessStoryButtonState();
}

class _ShareYourSuccessStoryButtonState
    extends State<ShareYourSuccessStoryButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextButton.icon(
        icon: const Icon(
          Icons.share,
        ),
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(appThemeYellowBgColor),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
              side: BorderSide(
                color: appThemeYellowBgColor,
                width: 2,
                style: BorderStyle.solid,
              ),
            ),
          ),
        ),
        onPressed: () {
          debugPrint('Share your success story tapped');
          Navigator.of(context).pushNamed(
            AppRoutes().uploadSuccessStories,
          );
        },
        label: Text(
          AppLocalizations.of(context).shareyoursuccessstory,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w400,
                color: appThemeMerunColor,
              ),
        ),
      ),
    );
  }
}
