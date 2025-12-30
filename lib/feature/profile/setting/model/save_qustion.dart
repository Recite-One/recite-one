import 'dart:convert';

/// Top-level API response model
class SavedQuestionsResponse {
  final bool? success;
  final int? statusCode;
  final String? message;
  final List<SavedQuestion>? data;

  SavedQuestionsResponse({
    this.success,
    this.statusCode,
    this.message,
    this.data,
  });

  factory SavedQuestionsResponse.fromJson(Map<String, dynamic> json) {
    return SavedQuestionsResponse(
      success: json['success'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: json['data'] == null
          ? []
          : List<SavedQuestion>.from(
        json['data'].map((x) => SavedQuestion.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'statusCode': statusCode,
    'message': message,
    'data': data == null ? [] : data!.map((x) => x.toJson()).toList(),
  };

  static SavedQuestionsResponse fromRawJson(String str) =>
      SavedQuestionsResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());
}

/// Saved Question wrapper
class SavedQuestion {
  final String? id;
  final String? userId;
  final String? questionId;
  final String? savedAt;
  final Question? question;

  SavedQuestion({
    this.id,
    this.userId,
    this.questionId,
    this.savedAt,
    this.question,
  });

  factory SavedQuestion.fromJson(Map<String, dynamic> json) {
    return SavedQuestion(
      id: json['id'],
      userId: json['userId'],
      questionId: json['questionId'],
      savedAt: json['savedAt'],
      question:
      json['question'] == null ? null : Question.fromJson(json['question']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'questionId': questionId,
    'savedAt': savedAt,
    'question': question?.toJson(),
  };
}

/// Question Model
class Question {
  final String? id;
  final String? chapterId;
  final String? lessonId;
  final String? level;
  final String? type;
  final String? title;
  final String? document;
  final String? documentType;
  final int? point;
  final String? explanation;
  final int? order;
  final List<Option>? options;
  final dynamic answer; // could be String OR List
  final String? suggestion;
  final int? fixedScore;
  final String? createdAt;
  final Lesson? lesson;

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
      options: json['options'] == null
          ? []
          : List<Option>.from(
        json['options'].map((x) => Option.fromJson(x)),
      ),
      answer: json['answer'],
      suggestion: json['suggestion'],
      fixedScore: json['fixedScore'],
      createdAt: json['createdAt'],
      lesson: json['lesson'] == null ? null : Lesson.fromJson(json['lesson']),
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
    'options':
    options == null ? [] : options!.map((x) => x.toJson()).toList(),
    'answer': answer,
    'suggestion': suggestion,
    'fixedScore': fixedScore,
    'createdAt': createdAt,
    'lesson': lesson?.toJson(),
  };
}

/// Option Model
class Option {
  final String? id;
  final String? text;

  Option({
    this.id,
    this.text,
  });

  factory Option.fromJson(Map<String, dynamic> json) {
    return Option(
      id: json['id'].toString(), // safe cast to String
      text: json['text'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
  };
}

/// Lesson Model inside Question
class Lesson {
  final String? id;
  final String? chapterId;
  final String? title;
  final String? subTitle;
  final String? type;
  final String? content;
  final String? level;
  final int? order;
  final String? status;
  final String? image;
  final String? createdAt;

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
