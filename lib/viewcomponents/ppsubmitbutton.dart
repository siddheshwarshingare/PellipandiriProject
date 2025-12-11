import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';

class PreviousButton extends StatelessWidget {
  final String titleText;
  final VoidCallback onClick;
  final double width;
  const PreviousButton({
    super.key,
    required this.titleText,
    required this.onClick,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.0,
      width: width,
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: ElevatedButton(
        onPressed: () {
          debugPrint('PPSubmit Button unfocus');
          FocusScope.of(context).unfocus();
          onClick();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(HexColor('373234')),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ),
        child: Text(
          titleText,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: appThemeYellowBgColor,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}

class NextButton extends StatelessWidget {
  final String titleText;
  final VoidCallback onClick;
  final double width;
  const NextButton({
    super.key,
    required this.titleText,
    required this.onClick,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.0,
      width: width,
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: ElevatedButton(
        onPressed: () {
          debugPrint('PPSubmit Button unfocus');
          FocusScope.of(context).unfocus();
          onClick();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(appThemeMerunColor),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ),
        child: Text(
          titleText,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: appThemeYellowBgColor,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}

class PPSubmitButton extends StatelessWidget {
  final String titleText;
  final VoidCallback onClick;
  final double width;
  const PPSubmitButton({
    super.key,
    required this.titleText,
    required this.onClick,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.0,
      width: width,
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: ElevatedButton(
        onPressed: () {
          debugPrint('PPSubmit Button unfocus');
          FocusScope.of(context).unfocus();
          onClick();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(appThemeYellowBgColor),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ),
        child: Text(
          titleText,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: appThemeMerunColor,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}

class PPTextButton extends StatelessWidget {
  final String titleText;
  final double paddingValue;
  final VoidCallback onClick;

  const PPTextButton({
    super.key,
    required this.titleText,
    required this.onClick,
    this.paddingValue = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(paddingValue),
      child: TextButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(appThemeMerunColor),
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
          debugPrint('PPSubmit Button unfocus');
          FocusScope.of(context).unfocus();
          onClick();
        },
        child: Text(
          titleText,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w400,
                color: appThemeYellowBgColor,
              ),
        ),
      ),
    );
  }
}

class PPCTextButton extends StatelessWidget {
  final String titleText;
  final Color titleColor;
  final Color borderColor;
  final Color bgColor;
  final double padding;
  final VoidCallback? onClick;
  final double? font;
  const PPCTextButton({
    super.key,
    required this.titleText,
    required this.onClick,
    required this.titleColor,
    required this.borderColor,
    required this.bgColor,
    this.padding = 2.0,
    this.font,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(padding),
      child: SizedBox(
        child: TextButton(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(bgColor),
            shape: WidgetStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
                side: BorderSide(
                  color: borderColor,
                  width: 2,
                  style: BorderStyle.solid,
                ),
              ),
            ),
          ),
          onPressed: () {
            FocusScope.of(context).unfocus();
            onClick!();
          },
          child: Text(
            titleText,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                  fontSize: font ?? 14,
                ),
          ),
        ),
      ),
    );
  }
}

class PPCSTextButton extends StatelessWidget {
  final String titleText;
  final bool isSelected;
  final VoidCallback? onClick;

  const PPCSTextButton({
    super.key,
    required this.titleText,
    required this.onClick,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
              isSelected ? appThemeMerunColor : appThemeYellowBgColor),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ),
        onPressed: onClick,
        child: Text(
          titleText,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isSelected ? appThemeYellowBgColor : appThemeMerunColor,
              ),
        ),
      ),
    );
  }
}

class PPleadingIconTextButton extends StatelessWidget {
  final String titleText;
  final Color titleColor;
  final Color borderColor;
  final Color bgColor;
  final Widget? buttonIcon;
  final VoidCallback? onClick;
  final bool? isRounded;
  // It is for adjust the fontsize
  final double? fontSize;

  const PPleadingIconTextButton({
    super.key,
    required this.titleText,
    required this.onClick,
    required this.titleColor,
    required this.borderColor,
    required this.bgColor,
    this.buttonIcon,
    this.isRounded,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextButton.icon(
        icon: buttonIcon,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(bgColor),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(isRounded == true ? 25 : 8),
              side: BorderSide(
                color: borderColor,
                width: 1,
                style: BorderStyle.solid,
              ),
            ),
          ),
        ),
        onPressed: onClick,
        label: Text(
          titleText,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: titleColor,
              fontSize: fontSize),
        ),
      ),
    );
  }
}

class PPTrailingIconTextButton extends StatelessWidget {
  final String titleText;
  final Color titleColor;
  final Color borderColor;
  final Color bgColor;
  final Widget buttonIcon;
  final VoidCallback? onClick;

  const PPTrailingIconTextButton({
    super.key,
    required this.titleText,
    required this.onClick,
    required this.titleColor,
    required this.borderColor,
    required this.bgColor,
    required this.buttonIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextButton.icon(
        icon: buttonIcon,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(bgColor),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
              side: BorderSide(
                color: borderColor,
                width: 1,
                style: BorderStyle.solid,
              ),
            ),
          ),
        ),
        onPressed: () {
          debugPrint('Update Profile tapped');
        },
        label: Text(
          titleText,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w400,
                color: titleColor,
              ),
        ),
      ),
    );
  }
}
