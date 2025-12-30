import 'dart:convert';

/// Root model for Progress API response
class ProgressResponse {
  final bool success;
  final int statusCode;
  final String message;
  final ProgressData? data;

  ProgressResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    this.data,
  });

  /// Factory constructor to create object from Map
  factory ProgressResponse.fromMap(Map<String, dynamic> map) {
    return ProgressResponse(
      success: map['success'] ?? false,
      statusCode: map['statusCode'] ?? 0,
      message: map['message'] ?? '',
      data: map['data'] != null ? ProgressData.fromMap(map['data']) : null,
    );
  }

  /// Factory constructor to create object from JSON string
  factory ProgressResponse.fromJson(String source) =>
      ProgressResponse.fromMap(json.decode(source));

  /// Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'success': success,
      'statusCode': statusCode,
      'message': message,
      'data': data?.toMap(),
    };
  }

  /// Convert to JSON
  String toJson() => json.encode(toMap());

  /// Copy object with modified fields
  ProgressResponse copyWith({
    bool? success,
    int? statusCode,
    String? message,
    ProgressData? data,
  }) {
    return ProgressResponse(
      success: success ?? this.success,
      statusCode: statusCode ?? this.statusCode,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  /// Readable print
  @override
  String toString() {
    return 'ProgressResponse(success: $success, statusCode: $statusCode, message: $message, data: $data)';
  }
}

/// Data model for Progress details
class ProgressData {
  final int totalPoints;
  final int myScore;
  final int percentage;
  final int totalStars;
  final int week;
  final bool isBlock;
  final String countDown;
  final String unBlock;
  final bool isLifeTimeBlock;
  final bool notifaction;

  ProgressData({
    required this.totalPoints,
    required this.myScore,
    required this.percentage,
    required this.totalStars,
    required this.week,
    required this.isBlock,
    required this.countDown,
    required this.unBlock,
    required this.isLifeTimeBlock,
    required this.notifaction,
  });

  factory ProgressData.fromMap(Map<String, dynamic> map) {
    return ProgressData(
      totalPoints: map['totalPoints'] ?? 0,
      myScore: map['myScore'] ?? 0,
      percentage: map['percentage'] ?? 0,
      totalStars: map['totalStars'] ?? 0,
      week: map['week'] ?? 0,
      isBlock: map['isBlock'] ?? false,
      countDown: map['countDown']?.toString() ?? '',
      unBlock: map['unBlock'] ?? '',
      isLifeTimeBlock: map['isLifeTimeBlock'] ?? false,
      notifaction: map['notifaction'] ?? false,
    );
  }

  factory ProgressData.fromJson(String source) =>
      ProgressData.fromMap(json.decode(source));

  Map<String, dynamic> toMap() {
    return {
      'totalPoints': totalPoints,
      'myScore': myScore,
      'percentage': percentage,
      'totalStars': totalStars,
      'week': week,
      'isBlock': isBlock,
      'countDown': countDown,
      'unBlock': unBlock,
      'isLifeTimeBlock': isLifeTimeBlock,
      'notifaction': notifaction,
    };
  }

  String toJson() => json.encode(toMap());

  ProgressData copyWith({
    int? totalPoints,
    int? myScore,
    int? percentage,
    int? totalStars,
    int? week,
    bool? isBlock,
    String? countDown,
    String? unBlock,
    bool? isLifeTimeBlock,
    bool? notifaction,
  }) {
    return ProgressData(
      totalPoints: totalPoints ?? this.totalPoints,
      myScore: myScore ?? this.myScore,
      percentage: percentage ?? this.percentage,
      totalStars: totalStars ?? this.totalStars,
      week: week ?? this.week,
      isBlock: isBlock ?? this.isBlock,
      countDown: countDown ?? this.countDown,
      unBlock: unBlock ?? this.unBlock,
      isLifeTimeBlock: isLifeTimeBlock ?? this.isLifeTimeBlock,
      notifaction: notifaction ?? this.notifaction,
    );
  }

  @override
  String toString() {
    return 'ProgressData(totalPoints: $totalPoints, myScore: $myScore, percentage: $percentage, totalStars: $totalStars, week: $week, isBlock: $isBlock, countDown: $countDown, unBlock: $unBlock, isLifeTimeBlock: $isLifeTimeBlock, notifaction: $notifaction)';
  }
}
