import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pellipandiri/constants/appconstants.dart';

class ContactUsItemCard extends StatelessWidget {
  final String titleString;
  final String infoString;
  final String iconPath;
  final int bgColorCode;

  const ContactUsItemCard({
    super.key,
    required this.titleString,
    required this.infoString,
    required this.iconPath,
    required this.bgColorCode,
  });

  // 📞 Function to launch phone dialer
  Future<void> _launchPhone(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      debugPrint('Could not launch $phoneNumber');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Detect if this is the "Contact Us" card
    final bool isContactCard = titleString.toLowerCase().contains('contact');

    // Extract phone numbers (if any)
    final RegExp phoneRegex = RegExp(r'\+91\s?\d{10}');
    final List<String> phoneNumbers = phoneRegex
        .allMatches(infoString)
        .map((match) => match.group(0)!.replaceAll(' ', ''))
        .toList();

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          child: Container(
            margin:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              children: [
                const SizedBox(height: kDefaultPadding),
                Text(
                  titleString,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: appThemeMerunColor,
                      ),
                ),
                Divider(thickness: 1.5, color: appThemeMerunColor),

                // 📞 If it's Contact card → show clickable phone numbers
                if (isContactCard) ...[
                  Text(
                    "Call (Or) WhatsApp\n(call between 9 AM to 8 PM)\n",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Column(
                    children: phoneNumbers.map((number) {
                      return GestureDetector(
                        onTap: () => _launchPhone(number),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Text(
                            number,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Colors.blue,
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ] else
                  // 📨 Default (non-clickable text) for other cards
                  Text(
                    infoString,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
              ],
            ),
          ),
        ),
        CircleAvatar(
          radius: 20,
          backgroundColor: Color(bgColorCode),
          child: Image.asset(iconPath, width: 20, height: 20),
        ),
      ],
    );
  }
}
