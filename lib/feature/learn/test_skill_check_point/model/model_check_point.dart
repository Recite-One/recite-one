import 'dart:convert';

class CheckPointResponse {
  final bool success;
  final int statusCode;
  final String message;
  final CheckPointData? data;

  CheckPointResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory CheckPointResponse.fromJson(Map<String, dynamic> json) {
    return CheckPointResponse(
      success: json['success'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null ? CheckPointData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'statusCode': statusCode,
      'message': message,
      'data': data?.toJson(),
    };
  }

  /// Helpers for raw JSON string
  factory CheckPointResponse.fromRawJson(String str) =>
      CheckPointResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());
}

class CheckPointData {
  final String lessonId;
  final int totalPoints;
  final int percentage;
  final int stars;

  CheckPointData({
    required this.lessonId,
    required this.totalPoints,
    required this.percentage,
    required this.stars,
  });

  factory CheckPointData.fromJson(Map<String, dynamic> json) {
    return CheckPointData(
      lessonId: json['lessonId'] ?? '',
      totalPoints: json['totalPoints'] ?? 0,
      percentage: json['percentage'] ?? 0,
      stars: json['stars'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lessonId': lessonId,
      'totalPoints': totalPoints,
      'percentage': percentage,
      'stars': stars,
    };
  }
}
