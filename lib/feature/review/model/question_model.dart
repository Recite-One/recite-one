class ReviewResponse {
  bool? success;
  int? statusCode;
  String? message;
  List<ReviewData>? data;

  ReviewResponse({this.success, this.statusCode, this.message, this.data});

  factory ReviewResponse.fromJson(Map<String, dynamic> json) => ReviewResponse(
    success: json['success'] as bool?,
    statusCode: json['statusCode'] is int
        ? json['statusCode'] as int
        : int.tryParse(json['statusCode']?.toString() ?? ''),
    message: json['message'] as String?,
    data: json['data'] != null
        ? List<ReviewData>.from(
            (json['data'] as List).map((x) => ReviewData.fromJson(x)),
          )
        : null,
  );

  Map<String, dynamic> toJson() => {
    'success': success,
    'statusCode': statusCode,
    'message': message,
    'data': data?.map((x) => x.toJson()).toList(),
  };

  @override
  String toString() => 'ReviewResponse(success: $success, data: $data)';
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

  factory ReviewData.fromJson(Map<String, dynamic> json) => ReviewData(
    id: json['id']?.toString(),
    questionId: json['questionId']?.toString(),
    userId: json['userId']?.toString(),
    chapterId: json['chapterId']?.toString(),
    isCorrect: json['isCorrect'] as bool?,
    userAnswer: json['userAnswer']?.toString(),
    createdAt: json['createdAt']?.toString(),
    question: json['question'] != null
        ? Question.fromJson(json['question'])
        : null,
  );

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

  @override
  String toString() =>
      'ReviewData(id: $id, userAnswer: $userAnswer, question: $question)';
}

// <-- added field

class Question {
  String? id;
  String? chapterId;
  String? lessonId;
  String? level;
  String? type;
  String? title;
  String? document;
  String? documentType;
  dynamic point;
  String? explanation;
  dynamic order;
  List<Option>? options;
  String? answer;
  String? suggestion;
  int? fixedScore;
  String? createdAt;
  Lesson? lesson;
  final String? lessonImage; // <-- added field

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
    this.lessonImage, // <-- included in constructor
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
    id: json['id']?.toString(),
    chapterId: json['chapterId']?.toString(),
    lessonId: json['lessonId']?.toString(),
    level: json['level']?.toString(),
    type: json['type']?.toString(),
    title: json['title']?.toString(),
    document: json['document']?.toString(),
    documentType: json['documentType']?.toString(),
    point: json['point'],
    explanation: json['explanation']?.toString(),
    order: json['order'],
    options: json['options'] != null
        ? List<Option>.from(
            (json['options'] as List).map((x) => Option.fromJson(x)),
          )
        : null,
    answer: json['answer']?.toString(),
    suggestion: json['suggestion']?.toString(),
    fixedScore: json['fixedScore'] is int
        ? json['fixedScore'] as int
        : int.tryParse(json['fixedScore']?.toString() ?? ''),
    createdAt: json['createdAt']?.toString(),
    lesson: json['lesson'] != null ? Lesson.fromJson(json['lesson']) : null,
    lessonImage: json['lessonImage']?.toString(), // <-- parsing from JSON
  );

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
    'lessonImage': lessonImage, // <-- include in JSON
  };

  @override
  String toString() =>
      'Question(id: $id, title: $title, answer: $answer, options: $options, lessonImage: $lessonImage)';
}

class Option {
  int? id;
  String? text;

  Option({this.id, this.text});

  factory Option.fromJson(Map<String, dynamic> json) => Option(
    id: json['id'] is int
        ? json['id'] as int
        : int.tryParse(json['id']?.toString() ?? ''),
    text: json['text']?.toString(),
  );

  Map<String, dynamic> toJson() => {'id': id, 'text': text};

  @override
  String toString() => text ?? '';
}

class Lesson {
  String? id;
  String? chapterId;
  String? title;
  String? subTitle;
  String? type;
  String? content;
  String? level;
  dynamic order;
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

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
    id: json['id']?.toString(),
    chapterId: json['chapterId']?.toString(),
    title: json['title']?.toString(),
    subTitle: json['subTitle']?.toString(),
    type: json['type']?.toString(),
    content: json['content']?.toString(),
    level: json['level']?.toString(),
    order: json['order'],
    status: json['status']?.toString(),
    image: json['image']?.toString(),
    createdAt: json['createdAt']?.toString(),
  );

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

  @override
  String toString() => 'Lesson(id: $id, title: $title)';
}
