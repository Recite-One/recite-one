import 'dart:convert';

class ChallengeResponse {
  final bool success;
  final int statusCode;
  final String message;
  final ChallengeData data;

  ChallengeResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  /// Factory for creating object from JSON Map
  factory ChallengeResponse.fromJson(Map<String, dynamic> json) {
    return ChallengeResponse(
      success: json['success'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: ChallengeData.fromJson(json['data'] ?? {}),
    );
  }

  /// Convert object to JSON Map
  Map<String, dynamic> toJson() {
    return {
      "success": success,
      "statusCode": statusCode,
      "message": message,
      "data": data.toJson(),
    };
  }

  /// Helpers for raw JSON string
  factory ChallengeResponse.fromRawJson(String str) =>
      ChallengeResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());
}

class ChallengeData {
  final int totalChallenge;
  final int completedChallenge;
  final int completedPercentage;

  ChallengeData({
    required this.totalChallenge,
    required this.completedChallenge,
    required this.completedPercentage,
  });

  factory ChallengeData.fromJson(Map<String, dynamic> json) {
    return ChallengeData(
      totalChallenge: json['totalChallenge'] ?? 0,
      completedChallenge: json['completedChallenge'] ?? 0,
      completedPercentage: (json['completedPercentage'] ?? 0).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "totalChallenge": totalChallenge,
      "completedChallenge": completedChallenge,
      "completedPercentage": completedPercentage,
    };
  }
}
