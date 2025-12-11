import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:intl/intl.dart';

class ServerTimeResponse {
  final DateTime serverTime;
  final bool isDiscountActive;
  final String message;
  final int daysLeft;
  final int hoursLeft;
  final int minutesLeft;

  ServerTimeResponse({
    required this.serverTime,
    required this.isDiscountActive,
    required this.message,
    this.daysLeft = 0,
    this.hoursLeft = 0,
    this.minutesLeft = 0,
  });

  factory ServerTimeResponse.fromServerTime(DateTime serverTime) {
    // Check if current server time is within July 1-31
    final currentYear = serverTime.year;
    final julyStart = DateTime(currentYear, 10, 10, 0, 0, 0); // July 1st start
    final julyEnd = DateTime(currentYear, 10, 10, 23, 59, 59); // sep 25th end

    final isActive =
        serverTime.isAfter(julyStart) && serverTime.isBefore(julyEnd);

    // Calculate time left until July ends
    int daysLeft = 0;
    int hoursLeft = 0;
    int minutesLeft = 0;
    String message = '';

    if (isActive) {
      final timeLeft = julyEnd.difference(serverTime);
      daysLeft = timeLeft.inDays;
      hoursLeft = timeLeft.inHours % 24;
      minutesLeft = timeLeft.inMinutes % 60;
      message =
          'Ashadham Sale Active! Ends in $daysLeft days, $hoursLeft hours, $minutesLeft minutes';
    } else if (serverTime.isBefore(julyStart)) {
      final timeToStart = julyStart.difference(serverTime);
      daysLeft = timeToStart.inDays;
      message = 'Ashadham Sale starts in $daysLeft days';
    } else {
      message = 'Ashadham Sale has ended for this year';
    }

    return ServerTimeResponse(
      serverTime: serverTime,
      isDiscountActive: isActive,
      message: message,
      daysLeft: daysLeft,
      hoursLeft: hoursLeft,
      minutesLeft: minutesLeft,
    );
  }
}

// Server Time Service
class ServerTimeService {
  static DateTime? _cachedServerTime;
  static DateTime? _lastSyncTime;
  static const Duration _cacheValidDuration = Duration(minutes: 5);

  // Extract server time from HTTP response headers
  static DateTime? extractServerTimeFromHeaders(Map<String, String> headers) {
    try {
      // Try different header formats that servers commonly use
      String? dateHeader = headers['date'] ??
          headers['Date'] ??
          headers['server-time'] ??
          headers['Server-Time'] ??
          headers['x-server-time'] ??
          headers['X-Server-Time'];

      if (dateHeader != null) {
        // Parse RFC 2822 format (most common HTTP date format)
        // Example: "Mon, 01 Jul 2024 12:00:00 GMT"
        return HttpDate.parse(dateHeader);
      }

      // If no date header found, check for custom timestamp headers
      String? timestampHeader = headers['x-timestamp'] ??
          headers['X-Timestamp'] ??
          headers['timestamp'];

      if (timestampHeader != null) {
        // Try parsing as Unix timestamp (seconds)
        int? timestamp = int.tryParse(timestampHeader);
        if (timestamp != null) {
          return DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
        }

        // Try parsing as Unix timestamp (milliseconds)
        if (timestampHeader.length > 10) {
          timestamp = int.tryParse(timestampHeader);
          if (timestamp != null) {
            return DateTime.fromMillisecondsSinceEpoch(timestamp);
          }
        }
      }

      return null;
    } catch (e) {
      debugPrint('Error parsing server time from headers: $e');
      return null;
    }
  }

  // Get server time with caching
  static Future<DateTime> getServerTime() async {
    // Check if cached time is still valid
    if (_cachedServerTime != null && _lastSyncTime != null) {
      final timeSinceSync = DateTime.now().difference(_lastSyncTime!);
      if (timeSinceSync < _cacheValidDuration) {
        // Return cached time adjusted for elapsed time
        return _cachedServerTime!.add(timeSinceSync);
      }
    }

    // Fetch fresh server time
    try {
      final serverTime = await _fetchServerTimeFromAPI();
      if (serverTime != null) {
        _cachedServerTime = serverTime;
        _lastSyncTime = DateTime.now();
        return serverTime;
      }
    } catch (e) {
      debugPrint('Failed to fetch server time: $e');
    }

    // Fallback to local time if server time unavailable
    debugPrint('Using local time as fallback');
    return DateTime.now();
  }

  // Fetch server time from any API endpoint
  static Future<DateTime?> _fetchServerTimeFromAPI() async {
    try {
      // Use a lightweight API call to get server time
      var params = {
        "lang":
            (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      final ApiService apiService = ApiService();
      http.Response response = await apiService.post(
        ApiConstants.branches, // Using existing API endpoint
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );

      // Extract server time from response headers
      DateTime? serverTime = extractServerTimeFromHeaders(response.headers);

      if (serverTime != null) {
        debugPrint('Server time extracted from headers: $serverTime');
        return serverTime;
      }

      // If no server time in headers, try to extract from response body
      if (response.statusCode == 200) {
        try {
          final data = jsonDecode(response.body);
          if (data['server_time'] != null) {
            return DateTime.parse(data['server_time']);
          }
          if (data['timestamp'] != null) {
            return DateTime.fromMillisecondsSinceEpoch(
                data['timestamp'] * 1000);
          }
        } catch (e) {
          debugPrint('No server time in response body: $e');
        }
      }

      return null;
    } catch (e) {
      debugPrint('Error fetching server time: $e');
      return null;
    }
  }

  // Force refresh server time
  static Future<DateTime> refreshServerTime() async {
    _cachedServerTime = null;
    _lastSyncTime = null;
    return await getServerTime();
  }

  // Get current server time (with local adjustment)
  static DateTime getCurrentServerTime() {
    if (_cachedServerTime != null && _lastSyncTime != null) {
      final timeSinceSync = DateTime.now().difference(_lastSyncTime!);
      return _cachedServerTime!.add(timeSinceSync);
    }
    return DateTime.now(); // Fallback to local time
  }
}

/// Utility to format DateTime as 12-hour am/pm (e.g., 12:35pm)
String formatTime12Hour(DateTime dateTime) {
  return DateFormat('h:mma').format(dateTime.toLocal()).toLowerCase();
}
