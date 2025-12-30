class ReviewResponse {
  bool? success;
  int? statusCode;
  String? message;
  List<ReviewData>? data;

  ReviewResponse({this.success, this.statusCode, this.message, this.data});

  factory ReviewResponse.fromJson(Map<String, dynamic> json) {
    return ReviewResponse(
      success: json['success'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: json['data'] != null
          ? List<ReviewData>.from((json['data'] as List).map((x) => ReviewData.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'statusCode': statusCode,
    'message': message,
    'data': data?.map((x) => x.toJson()).toList(),
  };
}

class ReviewData {
  String? id;
  String? questionId;
  String? userId;
  String? chapterId;
  bool? isCorrect;
  String? userAnswer;
  String? createdAt;
  Question? question;

  ReviewData({
    this.id,
    this.questionId,
    this.userId,
    this.chapterId,
    this.isCorrect,
    this.userAnswer,
    this.createdAt,
    this.question,
  });

  factory ReviewData.fromJson(Map<String, dynamic> json) {
    return ReviewData(
      id: json['id'],
      questionId: json['questionId'],
      userId: json['userId'],
      chapterId: json['chapterId'],
      isCorrect: json['isCorrect'],
      userAnswer: json['userAnswer'],
      createdAt: json['createdAt'],
      question: json['question'] != null ? Question.fromJson(json['question']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'questionId': questionId,
    'userId': userId,
    'chapterId': chapterId,
    'isCorrect': isCorrect,
    'userAnswer': userAnswer,
    'createdAt': createdAt,
    'question': question?.toJson(),
  };
}

class Question {
  String? id;
  String? chapterId;
  String? lessonId;
  String? level;
  String? type;
  String? title;
  String? document;
  String? documentType;
  String? point;
  String? explanation;
  String? order;
  List<Option>? options;
  String? answer;
  String? suggestion;
  int? fixedScore;
  String? createdAt;
  Lesson? lesson;

  Question({
    this.id,
    this.chapterId,
    this.lessonId,
    this.level,
    this.type,
    this.title,
    this.document,
    this.documentType,
    this.point,
    this.explanation,
    this.order,
    this.options,
    this.answer,
    this.suggestion,
    this.fixedScore,
    this.createdAt,
    this.lesson,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      chapterId: json['chapterId'],
      lessonId: json['lessonId'],
      level: json['level'],
      type: json['type'],
      title: json['title'],
      document: json['document'],
      documentType: json['documentType'],
      point: json['point'],
      explanation: json['explanation'],
      order: json['order'],
      options: json['options'] != null
          ? List<Option>.from((json['options'] as List).map((x) => Option.fromJson(x)))
          : null,
      answer: json['answer'],
      suggestion: json['suggestion'],
      fixedScore: json['fixedScore'],
      createdAt: json['createdAt'],
      lesson: json['lesson'] != null ? Lesson.fromJson(json['lesson']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'chapterId': chapterId,
    'lessonId': lessonId,
    'level': level,
    'type': type,
    'title': title,
    'document': document,
    'documentType': documentType,
    'point': point,
    'explanation': explanation,
    'order': order,
    'options': options?.map((x) => x.toJson()).toList(),
    'answer': answer,
    'suggestion': suggestion,
    'fixedScore': fixedScore,
    'createdAt': createdAt,
    'lesson': lesson?.toJson(),
  };
}

class Option {
  int? id;
  String? text;

  Option({this.id, this.text});

  factory Option.fromJson(Map<String, dynamic> json) {
    return Option(id: json['id'], text: json['text']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'text': text};
}

class Lesson {
  String? id;
  String? chapterId;
  String? title;
  String? subTitle;
  String? type;
  String? content;
  String? level;
  String? order;
  String? status;
  String? image;
  String? createdAt;

  Lesson({
    this.id,
    this.chapterId,
    this.title,
    this.subTitle,
    this.type,
    this.content,
    this.level,
    this.order,
    this.status,
    this.image,
    this.createdAt,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'],
      chapterId: json['chapterId'],
      title: json['title'],
      subTitle: json['subTitle'],
      type: json['type'],
      content: json['content'],
      level: json['level'],
      order: json['order'],
      status: json['status'],
      image: json['image'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'chapterId': chapterId,
    'title': title,
    'subTitle': subTitle,
    'type': type,
    'content': content,
    'level': level,
    'order': order,
    'status': status,
    'image': image,
    'createdAt': createdAt,
  };
}
