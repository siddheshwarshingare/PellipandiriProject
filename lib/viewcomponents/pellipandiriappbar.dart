import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/main.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/views/afterlogin/profile/myprofilescreen.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:provider/provider.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class PellipandiriAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final bool isUserLoggedIn;
  const PellipandiriAppBar({
    super.key,
    this.isUserLoggedIn = false,
  });

  @override
  final Size preferredSize = const Size.fromHeight(64.0);

  @override
  Widget build(BuildContext context) {
    UserModel? loggedinUser = PPSingletonClass.instance.loggedInUser;
    return AppBar(
      backgroundColor: Colors.white,
      automaticallyImplyLeading: true,
      elevation: 2.0,
      actions: isUserLoggedIn
          ? [
              IconButton(
                onPressed: () {
                  debugPrint('Goto Profile');
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) =>
                          const MyProfileScreen(),
                    ),
                  );
                },
                icon: Image.network(loggedinUser?.thumbnailpath ?? '',
                    fit: BoxFit.cover,
                    height: 30.0,
                    width: 30.0, errorBuilder: (context, error, stackTrace) {
                  return CircleAvatar(
                    radius: 18.0,
                    backgroundColor: appThemeMerunColor,
                    child: Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 24.0,
                    ),
                  );
                }),
              ),
            ]
          : [],
      iconTheme: IconThemeData(
        color: appThemeMerunColor, //change your color here
      ),
      // title: Image.asset(
      //   (PPSingletonClass.instance.userLanguageCode == 'te')
      //       ? 'assets/eptelugulogoremovebg.png'
      //       : 'assets/eplogormbg.png',
      //   fit: BoxFit.contain,
      //   height: 80.0,
      // ),
      flexibleSpace: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Consumer<LocaleModel>(builder: (context, provider, child) {
            return Container(
              height: 64.0,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    (PPSingletonClass.instance.userLanguageCode == 'te')
                        ? 'assets/eptelugulogoremovebg.png'
                        : 'assets/eplogormbg.png',
                  ),
                  fit: BoxFit.contain,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

Widget stepNumberWidget(
    String number, Color fillColor, Color textColor, BuildContext context) {
  return CircleAvatar(
    radius: 16,
    backgroundColor: fillColor,
    child: Text(
      number,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
    ),
  );
}

class PellipandiriRegistrationAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final int currentStep;
  const PellipandiriRegistrationAppBar({
    super.key,
    required this.currentStep,
  });

  @override
  final Size preferredSize = const Size.fromHeight(80.0);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(48.0),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 4.0,
              horizontal: 6.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                stepNumberWidget(
                  '1',
                  (currentStep == 1) ? appThemeMerunColor : Colors.white,
                  (currentStep == 1) ? Colors.white : Colors.black,
                  context,
                ),
                stepNumberWidget(
                  '2',
                  (currentStep == 2) ? appThemeMerunColor : Colors.white,
                  (currentStep == 2) ? Colors.white : Colors.black,
                  context,
                ),
                stepNumberWidget(
                  '3',
                  (currentStep == 3) ? appThemeMerunColor : Colors.white,
                  (currentStep == 3) ? Colors.white : Colors.black,
                  context,
                ),
                stepNumberWidget(
                  '4',
                  (currentStep == 4) ? appThemeMerunColor : Colors.white,
                  (currentStep == 4) ? Colors.white : Colors.black,
                  context,
                ),
                stepNumberWidget(
                  '5',
                  (currentStep == 5) ? appThemeMerunColor : Colors.white,
                  (currentStep == 5) ? Colors.white : Colors.black,
                  context,
                ),
                stepNumberWidget(
                  '6',
                  (currentStep == 6) ? appThemeMerunColor : Colors.white,
                  (currentStep == 6) ? Colors.white : Colors.black,
                  context,
                ),
                stepNumberWidget(
                  '7',
                  (currentStep == 7) ? appThemeMerunColor : Colors.white,
                  (currentStep == 7) ? Colors.white : Colors.black,
                  context,
                ),
              ],
            ),
          ),
        ),
      ),
      title: titleWithDecorationBottom(
        context,
        AppLocalizations.of(context).registration,
      ),
    );
  }
}
