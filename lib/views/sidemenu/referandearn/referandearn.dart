import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilescreen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pellipandiri/models/referaldetailsresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';

class ReferAndEarn extends StatefulWidget {
  const ReferAndEarn({super.key});

  @override
  State<ReferAndEarn> createState() => _ReferAndEarnState();
}

class _ReferAndEarnState extends State<ReferAndEarn>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final String referralCode =
      PPSingletonClass.instance.loggedInUser?.profileId ?? '';
  int previousContactLimit = 0;
  final bool isVerified =
      PPSingletonClass.instance.loggedInUser?.isIdProofVerified == 'Y';

  final ApiService apiService = ApiService();
  UserModel userModel = UserModel();

  /// List to store referral profiles from API
  List<Data> referralProfiles = [];

  int get contactLimitsEarned {
    return referralProfiles
        .where((ref) => ref.referredIdvVerified?.toUpperCase() == 'Y')
        .length;
  }

  int get remainingContactLimit {
    int verified = contactLimitsEarned; // Gets total verified referrals

    // Get used count from the first profile only, or 0 if no profiles exist
    int used = referralProfiles.isEmpty
        ? 0
        : (int.tryParse(referralProfiles.first.usedCnt ?? '0') ?? 0);

    return (verified - used).clamp(0, verified);
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    getReferalDetails();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // API call to get referral details
  Future<void> getReferalDetails() async {
    EasyLoading.show();
    final params = {
      "user_id": PPSingletonClass.instance.loggedInUser?.profileId ?? "",
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.getReferalDetails,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      ReferalDetailsResponseModel successResponse =
          ReferalDetailsResponseModel.fromJson(
        jsonDecode(responseBody),
      );

      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for referral details');

        setState(() {
          referralProfiles = successResponse.data ?? [];
        });

        // Check remaining contact limit after state update
        if (remainingContactLimit > 0) {
          _showContactLimitIncreasedPopup(remainingContactLimit);
        }
      } else {
        // Optional: show API error
        // EasyLoading.showError(
        //   successResponse.errorDetails?.first.errorDescription ?? "API Error",
        // );
      }
    } catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  void _showContactLimitIncreasedPopup(int newLimit) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF667eea),
                  Color(0xFF764ba2),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Celebration Icon
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.celebration,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
                const SizedBox(height: 24),

                // Congratulations Text
                Text(
                  AppLocalizations.of(context).congratulations,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                // Message
                Text(
                  'You\'ve earned ${newLimit == 1 ? '$newLimit new contact limit!' : '$newLimit contact limits!'}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context).keepReferringToEarnMore,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 24),

                // OK Button
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF667eea),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    AppLocalizations.of(context).awesome,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _shareToWhatsApp() async {
    final appUrl =
        'https://play.google.com/store/apps/details?id=net.eenadu.pellipandiri';
    final message =
        "Hey! To find your suitable partner, kindly join Eenadu Pellipandiri using my referral code: $referralCode\n \nMobile app Download : 🎉$appUrl";
    final whatsappUrl = "https://wa.me/?text=${Uri.encodeComponent(message)}";
    print(message);

    try {
      if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
        await launchUrl(Uri.parse(whatsappUrl),
            mode: LaunchMode.externalApplication);
      } else {
        // Fallback: copy to clipboard if WhatsApp is not available
        _copyReferralCode();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content:
                Text('WhatsApp not found. Referral code copied to clipboard!'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (e) {
      _copyReferralCode();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              'Error opening WhatsApp. Referral code copied to clipboard!'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _copyReferralCode() {
    Clipboard.setData(ClipboardData(text: referralCode));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Referral code copied to clipboard!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    print('------->>>>>>>>>>>$remainingContactLimit');
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: const PellipandiriAppBar(),
      body: Column(
        children: [
          // Header Stats Card - Only Total Referrals and Contact Limits
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF667eea),
                  Color(0xFF764ba2),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                    AppLocalizations.of(context).totalreferral,
                    '${referralProfiles.isNotEmpty && referralProfiles.first.referredProfileId != null ? referralProfiles.length : 0}',
                    Icons.people),
                Container(
                  height: 40,
                  width: 1,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                _buildStatItem(AppLocalizations.of(context).creditlimitleft,
                    '$remainingContactLimit', Icons.contact_phone),
              ],
            ),
          ),

          // Tab Bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                ),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey[600],
              labelStyle: const TextStyle(fontWeight: FontWeight.w600),
              tabs: [
                Tab(text: AppLocalizations.of(context).referAndEarn),
                Tab(text: AppLocalizations.of(context).myReferrals),
              ],
            ),
          ),

          // Tab Bar View
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildReferEarnTab(),
                _buildMyReferralsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String title, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white.withValues(alpha: .8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildReferEarnTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Referral Code Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF667eea).withValues(alpha: .1),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: const Icon(
                    Icons.card_giftcard,
                    color: Color(0xFF667eea),
                    size: 40,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppLocalizations.of(context).yourReferralCode,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: isVerified
                        ? Text(
                            referralCode,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF667eea),
                              letterSpacing: 3,
                            ),
                          )
                        : TextButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (BuildContext context) =>
                                      const EditProfileScreen(
                                    firstIndex: 3,
                                  ),
                                ),
                              );
                            },
                            child: Text(AppLocalizations.of(context)
                                .uploadIdProofsToViewReferralCode))),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Tooltip(
                        message: isVerified ? '' : 'ID proof not verified',
                        child: ElevatedButton.icon(
                          onPressed: isVerified ? _copyReferralCode : null,
                          icon: const Icon(Icons.copy, size: 18),
                          label: Text(AppLocalizations.of(context).copyCode),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[100],
                            foregroundColor: Colors.grey[700],
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ).copyWith(
                            backgroundColor:
                                WidgetStateProperty.resolveWith((states) {
                              if (states.contains(WidgetState.disabled))
                                return Colors.grey[200];
                              return Colors.grey[100];
                            }),
                            foregroundColor:
                                WidgetStateProperty.resolveWith((states) {
                              if (states.contains(WidgetState.disabled))
                                return Colors.grey;
                              return Colors.grey[700];
                            }),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Tooltip(
                        message: isVerified ? '' : 'ID proof not verified',
                        child: ElevatedButton.icon(
                          onPressed: isVerified ? _shareToWhatsApp : null,
                          icon: Image.asset(
                            'assets/whatsapp_icon.png',
                            width: 18,
                            height: 18,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.share, size: 18);
                            },
                          ),
                          label: Text(AppLocalizations.of(context).whatsapp),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF25D366),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ).copyWith(
                            backgroundColor:
                                WidgetStateProperty.resolveWith((states) {
                              if (states.contains(WidgetState.disabled))
                                return Colors.green.shade200;
                              return const Color(0xFF25D366);
                            }),
                            foregroundColor:
                                WidgetStateProperty.resolveWith((states) {
                              if (states.contains(WidgetState.disabled))
                                return Colors.white70;
                              return Colors.white;
                            }),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // How it works
          Text(
            AppLocalizations.of(context).howItWorks,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),

          _buildHowItWorksStep(
            '1',
            AppLocalizations.of(context).shareYourCode,
            AppLocalizations.of(context).shareCodeToFriends,
            Icons.share,
            const Color(0xFF25D366),
          ),
          _buildHowItWorksStep(
            '2',
            AppLocalizations.of(context).friendsSignUp,
            AppLocalizations.of(context).friendsCreateAccountUsingYourCode,
            Icons.person_add,
            const Color(0xFF2196F3),
          ),
          _buildHowItWorksStep(
            '3',
            AppLocalizations.of(context).earnContactLimits,
            AppLocalizations.of(context).earnOneLimitForEachReferral,
            Icons.contact_phone,
            const Color(0xFFFF9800),
          ),
        ],
      ),
    );
  }

  Widget _buildHowItWorksStep(String number, String title, String description,
      IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMyReferralsTab() {
    if (referralProfiles.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.person_off,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No referrals yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: referralProfiles.length,
      itemBuilder: (context, index) {
        final referral = referralProfiles[index];
        return referralProfiles.first.referredProfileId != null
            ? Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFf0f4ff), Color(0xFFe8ecff)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor:
                          const Color(0xFF667EEA).withOpacity(0.15),
                      child: Text(
                        referral.referredProfileId != null &&
                                referral.referredProfileId!.isNotEmpty
                            ? referral.referredProfileId![0].toUpperCase()
                            : '?',
                        style: const TextStyle(
                          color: Color(0xFF667EEA),
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _referralRow(Icons.person, 'Profile ID',
                              referral.referredProfileId),
                          _referralRow(Icons.verified_user, 'ID Proofs',
                              referral.referredIdvVerified),
                          // _referralRow(Icons.account_box, 'Register ID',
                          //     referral.referredRegisterId),
                          // _referralRow(Icons.verified, 'Referrer IDV Verified',
                          //     referral.referrerIdvVerified),
                          // _referralRow(Icons.person_outline, 'Referrer Profile ID',
                          //     referral.referrerProfileId),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            : SizedBox();
      },
    );
  }

  Widget _referralRow(IconData icon, String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Color(0xFF667EEA)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$label: ${value ?? 'Not Yet'}',
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
