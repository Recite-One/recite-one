class ChapterAnswerResponse {
  final bool success;
  final int statusCode;
  final String message;
  final ChapterAnswerData data;

  ChapterAnswerResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory ChapterAnswerResponse.fromJson(Map<String, dynamic> json) {
    return ChapterAnswerResponse(
      success: json['success'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: ChapterAnswerData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'statusCode': statusCode,
      'message': message,
      'data': data.toJson(),
    };
  }
}

class ChapterAnswerData {
  final int completedChaptersCount;
  final int totalAnswersCount;

  ChapterAnswerData({
    required this.completedChaptersCount,
    required this.totalAnswersCount,
  });

  factory ChapterAnswerData.fromJson(Map<String, dynamic> json) {
    return ChapterAnswerData(
      completedChaptersCount: json['completedChaptersCount'] ?? 0,
      totalAnswersCount: json['totalAnswersCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'completedChaptersCount': completedChaptersCount,
      'totalAnswersCount': totalAnswersCount,
    };
  }
}
