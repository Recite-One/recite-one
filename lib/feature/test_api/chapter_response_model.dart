/// Top-level API response model
library;

import 'dart:convert';

class ChapterResponse {
  final bool? success;
  final int? statusCode;
  final String? message;
  final List<Chapter>? data;

  ChapterResponse({this.success, this.statusCode, this.message, this.data});

  factory ChapterResponse.fromJson(Map<String, dynamic> json) {
    return ChapterResponse(
      success: json['success'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: json['data'] == null
          ? []
          : List<Chapter>.from(json['data'].map((x) => Chapter.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'statusCode': statusCode,
    'message': message,
    'data': data == null ? [] : data!.map((x) => x.toJson()).toList(),
  };

  static ChapterResponse fromRawJson(String str) =>
      ChapterResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  @override
  String toString() {
    return 'TestAppModel(success: $success, statusCode: $statusCode, message: $message, data: $data)';
  }
}

class Chapter {
  final String? chapterId;
  final String? title;
  final String? level;
  final int? order;
  final String? type;
  final List<Lesson>? lessons;
  final int? totalLessons;
  final int? completedLessons;
  final bool? chapterLock;
  final bool? chapterComplete;

  Chapter({
    this.chapterId,
    this.title,
    this.level,
    this.order,
    this.type,
    this.lessons,
    this.totalLessons,
    this.completedLessons,
    this.chapterLock,
    this.chapterComplete,
  });

  factory Chapter.fromJson(Map<String, dynamic> json) {
    return Chapter(
      chapterId: json['chapterId'],
      title: json['title'],
      level: json['level'],
      order: json['order'],
      type: json['type'],
      lessons: json['lessons'] == null
          ? []
          : List<Lesson>.from(json['lessons'].map((x) => Lesson.fromJson(x))),
      totalLessons: json['totalLessons'],
      completedLessons: json['completedLessons'],
      chapterLock: json['chapterLock'],
      chapterComplete: json['chapterComplete'],
    );
  }

  Map<String, dynamic> toJson() => {
    'chapterId': chapterId,
    'title': title,
    'level': level,
    'order': order,
    'type': type,
    'lessons': lessons == null ? [] : lessons!.map((x) => x.toJson()).toList(),
    'totalLessons': totalLessons,
    'completedLessons': completedLessons,
    'chapterLock': chapterLock,
    'chapterComplete': chapterComplete,
  };

  @override
  String toString() {
    return 'Chapter(chapterId: $chapterId, title: $title, level: $level, order: $order, type: $type, totalLessons: $totalLessons, completedLessons: $completedLessons, chapterLock: $chapterLock, chapterComplete: $chapterComplete, lessons: $lessons)';
  }
}

class Lesson {
  final String? lessonId;
  final String? title;
  final int? order;
  final String? image;
  final String? subTitle;
  final String? type;
  final String? content;
  final bool? unlocked;
  final bool? completed;
  final int? score;
  final List<Question>? questions;

  final int completedWithPercentage;
  final bool completelyWithPercentageStatus;

  Lesson({
    this.lessonId,
    this.title,
    this.order,
    this.image,
    this.subTitle,
    this.type,
    this.content,
    this.unlocked,
    this.completed,
    this.score,
    this.questions,
    this.completedWithPercentage = 0,
    this.completelyWithPercentageStatus = false,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      lessonId: json['lessonId'],
      title: json['title'],
      order: json['order'],
      image: json['image'],
      subTitle: json['subTitle'],
      type: json['type'],
      content: json['content'],
      unlocked: json['unlocked'],
      completed: json['completed'],
      score: json['score'],
      questions: json['questions'] == null
          ? []
          : List<Question>.from(
              json['questions'].map((x) => Question.fromJson(x)),
            ),
      completedWithPercentage: json['completedWithPercentage'] ?? 0,
      completelyWithPercentageStatus:
          json['completelyWithPercentageStatus'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'lessonId': lessonId,
    'title': title,
    'order': order,
    'image': image,
    'subTitle': subTitle,
    'type': type,
    'content': content,
    'unlocked': unlocked,
    'completed': completed,
    'score': score,
    'questions': questions == null
        ? []
        : questions!.map((x) => x.toJson()).toList(),
    'completedWithPercentage': completedWithPercentage,
    'completelyWithPercentageStatus': completelyWithPercentageStatus,
  };

  @override
  String toString() {
    return 'Lesson(lessonId: $lessonId, title: $title, order: $order, unlocked: $unlocked, completed: $completed, score: $score, completedWithPercentage: $completedWithPercentage, completelyWithPercentageStatus: $completelyWithPercentageStatus, questions: $questions)';
  }
}


class Question {
  String? questionId;

  final String? id;
  final String? type;
  final String? title;
  final String? answerId;
  final String? document;
  final String? documentType;
  final int? point;
  final int? order;
  final dynamic options;
  final dynamic answer;
  final String? suggestion;
  final int? fixedScore;
  final String? level;
  final String? createdAt;
  final bool? isSaved;
  final String? explanation;
  final String? lessonImage;

  Question({
    this.questionId,
    this.id,
    this.type,
    this.title,
    this.document,
    this.documentType,
    this.point,
    this.order,
    this.answerId,
    this.options,
    this.answer,
    this.suggestion,
    this.fixedScore,
    this.level,
    this.createdAt,
    this.isSaved,
    this.explanation,
    this.lessonImage,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      // ✅ questionId add kora hoyeche
      questionId: json['questionId'],
      id: json['id'],
      type: json['type'],
      title: json['title'],
      document: json['document'],
      documentType: json['documentType'],
      point: json['point'],
      order: json['order'],
      answerId: json['answerId'],
      options: json['options'],
      answer: json['answer'],
      suggestion: json['suggestion'],
      fixedScore: json['fixedScore'],
      level: json['level'],
      createdAt: json['createdAt'],

      // ✅ Safe conversion for isSaved
      isSaved: (json['isSaved'] is bool)
          ? json['isSaved']
          : (json['isSaved']?.toString().toLowerCase() == 'true'),

      explanation: json['explanation'],
      lessonImage: json['lessonImage'],
    );
  }

  Map<String, dynamic> toJson() => {
    // ✅ questionId add kora hoyeche
    'questionId': questionId,
    'id': id,
    'type': type,
    'title': title,
    'document': document,
    'documentType': documentType,
    'point': point,
    'order': order,
    'answerId': answerId,
    'options': options,
    'answer': answer,
    'suggestion': suggestion,
    'fixedScore': fixedScore,
    'level': level,
    'createdAt': createdAt,
    'isSaved': isSaved,
    'explanation': explanation,
    'lessonImage': lessonImage,
  };

  /// ✅ Helper method: Convert options into 2D List
  List<List<String>> get convertedOptions {
    if (options == null || options is! List) return [];

    List<String> leftList = [];
    List<String> rightList = [];

    for (var item in options) {
      leftList.add(item['left']?.toString() ?? "");
      rightList.add(item['right']?.toString() ?? "");
    }

    return [leftList, rightList];
  }

  @override
  String toString() {
    // ✅ toString-eo questionId add kora hoyeche tracking-er jonno
    return 'Question(questionId: $questionId, id: $id, type: $type, title: $title, point: $point, order: $order, options: $options, answer: $answer, answerId: $answerId, explanation: $explanation, lessonImage: $lessonImage, isSaved: $isSaved)';
  }
}
