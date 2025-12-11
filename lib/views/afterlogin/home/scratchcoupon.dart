import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'dart:async';
import 'package:pellipandiri/utils/servertime.dart';
import 'package:scratcher/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DiscountDialogWithServerTime extends StatefulWidget {
  const DiscountDialogWithServerTime({super.key});

  @override
  State<DiscountDialogWithServerTime> createState() =>
      _DiscountDialogWithServerTimeState();
}

class _DiscountDialogWithServerTimeState
    extends State<DiscountDialogWithServerTime> with TickerProviderStateMixin {
  bool _isLoading = true;
  bool _canOpenCoupon = false;
  final String _discountCode = "ETV100WIN";
  ServerTimeResponse? _serverTimeResponse;
  Timer? _countdownTimer;

  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();

    _checkServerTimeAndCouponStatus();
  }

  Future<void> _checkServerTimeAndCouponStatus() async {
    try {
      setState(() {
        _isLoading = true;
      });

      final serverTime = await ServerTimeService.getServerTime();
      final response = ServerTimeResponse.fromServerTime(serverTime);

      setState(() {
        _serverTimeResponse = response;
        _canOpenCoupon = response.isDiscountActive;
        _isLoading = false;
      });

      if (_canOpenCoupon) {
        _startCountdownTimer();
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _canOpenCoupon = false;
      });
      debugPrint('Error checking server time: $e');
    }
  }

  void _startCountdownTimer() {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _updateCountdown();
    });
  }

  void _updateCountdown() async {
    try {
      final serverTime = await ServerTimeService.getServerTime();
      final response = ServerTimeResponse.fromServerTime(serverTime);

      setState(() {
        _serverTimeResponse = response;
        _canOpenCoupon = response.isDiscountActive;
      });

      if (!response.isDiscountActive) {
        _countdownTimer?.cancel();
      }
    } catch (e) {
      debugPrint('Error updating countdown: $e');
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _onScratchComplete() {
    HapticFeedback.heavyImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🎉 Coupon code revealed!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _copyCode() {
    Clipboard.setData(ClipboardData(text: _discountCode));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Discount code copied to clipboard!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
          const SizedBox(height: 16),
          Text(
            'Checking coupon availability...',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveState() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Header with close button
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 24),
              Image(
                image: AssetImage(
                  'assets/etv.png',
                ),
                height: 70,
              ),
              // const Text(
              //   'ETV Win Coupon',
              //   style: TextStyle(
              //     color: Colors.white,
              //     fontSize: 20,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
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

        // Main content
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // Title
              const Text(
                'Ashadham Sale!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // Countdown
              if (_serverTimeResponse != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '${_serverTimeResponse!.daysLeft}d ${_serverTimeResponse!.hoursLeft}h ${_serverTimeResponse!.minutesLeft}m left',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],

              // Discount amount
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '₹100 OFF',
                  style: TextStyle(
                    color: Color(0xFF1E3A8A),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Description
              Text(
                'Scratch to reveal your discount code',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 24),

              // Scratch Card
              ScratchCard(
                onScratchComplete: _onScratchComplete,
                discountCode: _discountCode,
                onCopyCode: _copyCode,
              ),

              const SizedBox(height: 16),

              // Terms text
              Text(
                'Valid only during Ashadham Sale period',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 10,
      backgroundColor: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 350),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: _isLoading
            ? _buildLoadingState()
            : _canOpenCoupon
                ? _buildActiveState()
                : const SizedBox(),
      ),
    );
  }
}

class ScratchCard extends StatefulWidget {
  final VoidCallback onScratchComplete;
  final String discountCode;
  final VoidCallback onCopyCode;

  const ScratchCard({
    super.key,
    required this.onScratchComplete,
    required this.discountCode,
    required this.onCopyCode,
  });

  @override
  State<ScratchCard> createState() => _ScratchCardState();
}

class _ScratchCardState extends State<ScratchCard> {
  bool _isRevealed = false;

  @override
  Widget build(BuildContext context) {
    return Scratcher(
      brushSize: 45,
      threshold: 80,
      color: const Color(0xFFBDBDBD),
      onThreshold: () {
        setState(() {
          _isRevealed = true;
        });
        widget.onScratchComplete();
      },
      child: Container(
        height: 120,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF4CAF50),
              Color(0xFF8BC34A),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.card_giftcard,
                color: Colors.white,
                size: 30,
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _isRevealed ? widget.onCopyCode : null,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.discountCode,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    if (_isRevealed) ...[
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.copy,
                        color: Colors.white,
                        size: 16,
                      ),
                    ],
                  ],
                ),
              ),
              const Text(
                'Tap to copy',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Usage example
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _showDiscountDialog(BuildContext context, String profileId) async {
    if (await CouponClaimHelper.isClaimed(profileId)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You have already claimed this coupon!')),
      );
      return;
    }
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const DiscountDialogWithServerTime(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ETV Win'),
        backgroundColor: const Color(0xFF1E3A8A),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showDiscountDialog(
              context,
              PPSingletonClass
                      .instance.afterLoginHomeData?.basicInfo?.profileid ??
                  ''),
          child: const Text('Show Discount Offer'),
        ),
      ),
    );
  }
}

class CouponClaimHelper {
  static const String _claimedKeyPrefix = 'claimed_coupon_';

  static Future<void> setClaimed(String profileId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_claimedKeyPrefix$profileId', true);
    debugPrint('Setting claimed for profileId: $profileId');
  }

  static Future<bool> isClaimed(String profileId) async {
    final prefs = await SharedPreferences.getInstance();
    final claimed = prefs.getBool('$_claimedKeyPrefix$profileId') ?? false;
    debugPrint('Checking claimed for profileId: $profileId = $claimed');
    return claimed;
  }

  static Future<void> clearClaim(String profileId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_claimedKeyPrefix$profileId');
  }
}
