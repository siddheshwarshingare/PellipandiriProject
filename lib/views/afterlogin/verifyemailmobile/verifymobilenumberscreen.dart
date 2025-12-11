import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class VerifyMobileScreen extends StatefulWidget {
  const VerifyMobileScreen({super.key});

  @override
  State<VerifyMobileScreen> createState() => _VerifyMobileScreenState();
}

class _VerifyMobileScreenState extends State<VerifyMobileScreen> {
  final mobileNumberController = TextEditingController();
  final oneTimePasswordController = TextEditingController();
  bool isOTPSent = false;
  @override
  Widget build(BuildContext context) {
    var focusedBorder = const OutlineInputBorder(
      borderSide: BorderSide(
        color: Color.fromARGB(
          255,
          144,
          12,
          61,
        ),
      ),
    );

    var enabeldBorder = const OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey,
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: titleWithDecorationBottom(
            context, AppLocalizations.of(context).mobileverification),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: kDefaultPadding * 2,
                ),
                //View Your Membership Details / Upgrade your Package Details
                Text(
                  AppLocalizations.of(context).mobileverificationnote,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey,
                        fontWeight: FontWeight.normal,
                      ),
                ),
                const SizedBox(
                  height: kDefaultPadding,
                ),
                Card(
                  elevation: 6.0,
                  child: Column(
                    children: [
                      Container(
                        height: 48.0,
                        color: HexColor('A4C639'),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context).mobileverification,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: kDefaultPadding,
                      ),
                      PPFormTextfield(
                        type: PPFormTextFieldType.mobilenumber,
                        controller: mobileNumberController,
                        hintText: AppLocalizations.of(context).mobilenumber,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                        maxLength: 10,
                        keyboardType: TextInputType.phone,
                        errorMessage:
                            AppLocalizations.of(context).pleaseprovidevaliddata,
                      ),
                      Center(
                        child: Text(
                          '(${AppLocalizations.of(context).otpsenttoregisteredmobilenumber}) ',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ), //(OTP sent to registered mail) 42
                      const SizedBox(
                        height: kDefaultPadding,
                      ),
                      isOTPSent
                          ? Column(
                              children: [
                                PPFormTextfield(
                                  type: PPFormTextFieldType.custom,
                                  controller: oneTimePasswordController,
                                  hintText: AppLocalizations.of(context).otp,
                                  enableBorder: enabeldBorder,
                                  focusedBorder: focusedBorder,
                                  errorMessage: AppLocalizations.of(context)
                                      .pleaseprovidevaliddata,
                                ),
                                Center(
                                  child: Text(
                                    AppLocalizations.of(context)
                                        .otpwillexpirein3min,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: Colors.grey,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                ), //(OTP sent to registered mail) 42
                              ],
                            )
                          : const SizedBox(),
                      const SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                      Center(
                        child: PPCTextButton(
                          titleText: isOTPSent
                              ? AppLocalizations.of(context).update
                              : AppLocalizations.of(context).sendotp,
                          onClick: () {
                            debugPrint('Lets send otp');
                            setState(() {
                              isOTPSent = true;
                            });
                          },
                          titleColor: Colors.white,
                          borderColor: appThemeMerunColor,
                          bgColor: appThemeMerunColor,
                        ),
                      ),
                      const SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                      isOTPSent
                          ? PPCTextButton(
                              titleText: AppLocalizations.of(context).resendotp,
                              onClick: () {
                                debugPrint('Lets resent otp');
                              },
                              titleColor: appThemeMerunColor,
                              borderColor: Colors.white,
                              bgColor: Colors.white,
                            )
                          : const SizedBox(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
