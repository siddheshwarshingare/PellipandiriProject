class GreetingsResponse {
  final int status;
  final List<GreetingData>? data;
  final List<ErrorDetails>? errorDetails;

  GreetingsResponse({
    required this.status,
    this.data,
    this.errorDetails,
  });

  factory GreetingsResponse.fromJson(Map<String, dynamic> json) {
    return GreetingsResponse(
      status: json['status'] ?? 0,
      data: json['data'] != null
          ? (json['data'] as List).map((e) => GreetingData.fromJson(e)).toList()
          : [],
      errorDetails: json['error_details'] != null
          ? (json['error_details'] as List)
              .map((e) => ErrorDetails.fromJson(e))
              .toList()
          : [],
    );
  }
}

class GreetingData {
  final String? message;
  final String? image;

  GreetingData({
    this.message,
    this.image,
  });

  factory GreetingData.fromJson(Map<String, dynamic> json) {
    return GreetingData(
      message: json['title'],
      image: json['image'],
    );
  }
}

class ErrorDetails {
  final String errorDescription;

  ErrorDetails({required this.errorDescription});

  factory ErrorDetails.fromJson(Map<String, dynamic> json) {
    return ErrorDetails(
      errorDescription: json['error_description'] ?? "Unknown error",
    );
  }
}
