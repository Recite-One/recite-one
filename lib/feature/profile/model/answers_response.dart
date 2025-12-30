class AnswersResponse {
  bool success;
  int statusCode;
  String message;
  AnswersData data;

  AnswersResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory AnswersResponse.fromJson(Map<String, dynamic> json) {
    return AnswersResponse(
      success: json['success'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: AnswersData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'statusCode': statusCode,
    'message': message,
    'data': data.toJson(),
  };
}

class AnswersData {
  List<dynamic> data; // You can replace dynamic with a model for each answer if needed
  int correctAnswer;

  AnswersData({
    required this.data,
    required this.correctAnswer,
  });

  factory AnswersData.fromJson(Map<String, dynamic> json) {
    return AnswersData(
      data: List.from(json['data'] ?? []),
      correctAnswer: json['correctAnswer'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'data': data,
    'correctAnswer': correctAnswer,
  };
}
