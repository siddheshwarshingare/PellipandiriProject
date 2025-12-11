import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:pellipandiri/models/rewardsmodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/views/afterlogin/home/scratchcoupon.dart';
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  late Future<RewardsModel> _futureRewards;

  @override
  void initState() {
    super.initState();
    _futureRewards = fetchRewards();
  }

  // Method to refresh rewards data
  void _refreshRewards() {
    setState(() {
      _futureRewards = fetchRewards();
    });
  }

  Future<RewardsModel> fetchRewards() async {
    final Map<String, dynamic> body = {
      "type": "",
      "Authkey": "",
      "params": {
        "user_id": PPSingletonClass.instance.loggedInUser?.registerId ?? ""
      }
    };

    try {
      final ApiService apiService = ApiService();

      http.Response baseResponse = await apiService.post(
        ApiConstants.getRewards,
        body,
      );

      if (baseResponse.statusCode == 200) {
        final responseBody = utf8.decode(baseResponse.bodyBytes);
        final jsonData = jsonDecode(responseBody);
        return RewardsModel.fromJson(jsonData);
      } else {
        throw Exception(
            'Failed to load rewards. Status: ${baseResponse.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching rewards: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    String? date = PPSingletonClass().loggedInUser?.datecreated;
    int createdDate = int.tryParse(date ?? "0") ?? 0;
    final bool isTmestamp = isUserEligibleForOffer(createdDate);
    return Scaffold(
      appBar: PellipandiriAppBar(),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
        ),
        child: FutureBuilder<RewardsModel>(
          future: _futureRewards,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFFF7043),
                ),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 48, color: Colors.red),
                    SizedBox(height: 16),
                    Text(
                      'Error: ${snapshot.error}',
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _futureRewards = fetchRewards();
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFF7043),
                        foregroundColor: Colors.white,
                      ),
                      child: Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            final allRewards = snapshot.data?.data ?? [];

            if (allRewards.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 16),
                    Text(
                      'No rewards available at the moment',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Check back later for exciting offers!',
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              );
            }

            return (!isTmestamp || allRewards.isEmpty)
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.error_outline, size: 48, color: Colors.red),
                        SizedBox(height: 12),
                        Text(
                          'No Rewards Available',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: allRewards.length,
                    itemBuilder: (context, index) {
                      final reward = allRewards[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: RewardCard(
                          reward: reward,
                          onScratched: () {
                            _refreshRewards();
                          },
                        ),
                      );
                    },
                  );
          },
        ),
      ),
    );
  }
}

class RewardCard extends StatefulWidget {
  final Data reward;
  final VoidCallback? onScratched;

  const RewardCard({
    super.key,
    required this.reward,
    this.onScratched,
  });

  @override
  State<RewardCard> createState() => _RewardCardState();
}

class _RewardCardState extends State<RewardCard> {
  // Check if the coupon has been scratched using scratch_status field
  bool get _isScratched => widget.reward.scratch_status == '1';

  // Method to update scratch status in the backend
  Future<void> _updateScratchStatus() async {
    try {
      final ApiService apiService = ApiService();

      final Map<String, dynamic> body = {
        "user_id": PPSingletonClass.instance.loggedInUser?.registerId ?? "",
        "reward_id": widget.reward.id,
        "scratch_status": 1
      };

      http.Response response = await apiService.post(
        ApiConstants.updateRewards,
        body,
      );

      // http.Response response = await apiService.post(
      //   'eppservices/api_app/update_reward_status',
      //   body,
      // );

      if (response.statusCode == 200) {
        final responseBody = utf8.decode(response.bodyBytes);
        final jsonData = jsonDecode(responseBody);

        if (jsonData['success'] == true) {
          debugPrint(
              'Scratch status updated successfully for reward ID: ${widget.reward.id}');
          // We don't need to setState here as we'll refresh the whole screen
          widget.onScratched?.call();
        } else {
          debugPrint('Failed to update scratch status: ${jsonData['message']}');
        }
      } else {
        debugPrint('Error updating scratch status: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Exception updating scratch status: $e');
    }
  }

  void _copyCode() {
    final code = widget.reward.cuponcode ?? '';
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied code: $code')),
    );
  }

  void _launchEtvWinLink() async {
    const url =
        'https://play.google.com/store/apps/details?id=com.etvwin.mobile';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Could not launch $url');
    }
  }

  Widget _buildRevealedCode() {
    final code = widget.reward.cuponcode ?? 'NO CODE';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            code,
            style: const TextStyle(
              color: Color(0xFF1E3A8A),
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: _copyCode,
            child: const Icon(
              Icons.copy,
              size: 20,
              color: Color(0xFF1E3A8A),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.reward.action == "0" || widget.reward.action == 0;

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (isDisabled)
                  Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text('Expired',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ))),
                const SizedBox(width: 24),
                Image.asset(
                  'assets/etv.png',
                  height: 50,
                ),
                if (isDisabled) const SizedBox(width: 45),
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Congratulations!',
            style: TextStyle(
              color: Colors.black,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                const SizedBox(height: 10),
                if (widget.reward.description != null &&
                    widget.reward.description!.isNotEmpty)
                  Text(
                    widget.reward.description!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 16,
                    ),
                  ),
                const SizedBox(height: 10),
                if (_isScratched)
                  _buildRevealedCode()
                else if (isDisabled)
                  Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'This coupon is inactive',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                else
                  ScratchCard(
                    onScratchComplete: () {
                      // Report scratch status to API
                      _updateScratchStatus();
                      debugPrint(
                          'Scratch complete for: ${widget.reward.cuponcode}');
                    },
                    discountCode: widget.reward.cuponcode ?? 'NO CODE',
                    onCopyCode: _copyCode,
                  ),
                const SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: _launchEtvWinLink,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: const [
                            Text(
                              'Claim your reward',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

bool isUserEligibleForOffer(int timestamp) {
  // Convert UNIX timestamp (seconds) to DateTime
  DateTime registrationDate =
      DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);

  // Define the offer period
  DateTime offerStart = DateTime(2025, 7, 8); // inclusive
  DateTime offerEnd = DateTime(2025, 7, 24, 23, 59, 59); // inclusive

  // Check if registration is within the offer window
  return registrationDate
          .isAfter(offerStart.subtract(const Duration(seconds: 1))) &&
      registrationDate.isBefore(offerEnd.add(const Duration(seconds: 1)));
}
