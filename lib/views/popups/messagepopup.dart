import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class MessagePopUp extends StatelessWidget {
  final String fullMessage;
  final Function onAccept;
  final Function onDecline;
  const MessagePopUp({
    super.key,
    required this.fullMessage,
    required this.onAccept,
    required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.all(0.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(16.0),
        ),
      ),
      content: SizedBox(
        child: Container(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: <TextSpan>[
                    TextSpan(
                      text: fullMessage,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).accept,
                    onClick: () {
                      onAccept();
                      Navigator.of(context).pop();
                    },
                    titleColor: Colors.white,
                    borderColor: HexColor('5AB478'),
                    bgColor: HexColor('5AB478'),
                  ),
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).decline,
                    onClick: () {
                      onDecline();
                      Navigator.of(context).pop();
                    },
                    titleColor: Colors.white,
                    borderColor: HexColor('DB4040'),
                    bgColor: HexColor('DB4040'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


/*/
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class MessagePopUp extends StatelessWidget {
  final String fullMessage;
  final Function onAccept;
  final Function onDecline;

  const MessagePopUp({
    super.key,
    required this.fullMessage,
    required this.onAccept,
    required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final acceptColor = HexColor('5AB478');
    final declineColor = HexColor('DB4040');

    return Dialog(
      elevation: 12,
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          // Main Container
          Container(
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  Colors.grey.shade100,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 20,
                  spreadRadius: 1,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title or Message
                Text(
                  fullMessage,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 25),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: _fancyButton(
                        context,
                        AppLocalizations.of(context).accept,
                        acceptColor,
                        Icons.check_rounded,
                        onAccept,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _fancyButton(
                        context,
                        AppLocalizations.of(context).decline,
                        declineColor,
                        Icons.close_rounded,
                        onDecline,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Floating Icon on Top
          Positioned(
            top: -35,
            child: Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [acceptColor, acceptColor.withOpacity(0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: acceptColor.withOpacity(0.5),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.chat_bubble_outline_rounded,
                color: Colors.white,
                size: 36,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fancyButton(
    BuildContext context,
    String text,
    Color color,
    IconData icon,
    Function onPressed,
  ) {
    return GestureDetector(
      onTap: () {
        onPressed();
        Navigator.of(context).pop();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.9), color],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 6),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
*/