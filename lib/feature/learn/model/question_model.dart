class QuestionModel {
  String? id;
  String? type;
  String? title;
  String? document;
  String? documentType;
  int? point;
  int? order;
  List<Option>? options;
  String? answer;
  String? suggestion;
  int? fixedScore;
  String? level;
  String? createdAt;
  bool? isSaved;

  QuestionModel({
    this.id,
    this.type,
    this.title,
    this.document,
    this.documentType,
    this.point,
    this.order,
    this.options,
    this.answer,
    this.suggestion,
    this.fixedScore,
    this.level,
    this.createdAt,
    this.isSaved,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'],
      type: json['type'],
      title: json['title'],
      document: json['document'],
      documentType: json['documentType'],
      point: json['point'],
      order: json['order'],
      options: (json['options'] as List<dynamic>?)
          ?.map((e) => Option.fromJson(e))
          .toList(),
      answer: json['answer'],
      suggestion: json['suggestion'],
      fixedScore: json['fixedScore'],
      level: json['level'],
      createdAt: json['createdAt'],
      isSaved: json['isSaved'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'document': document,
      'documentType': documentType,
      'point': point,
      'order': order,
      'options': options?.map((e) => e.toJson()).toList(),
      'answer': answer,
      'suggestion': suggestion,
      'fixedScore': fixedScore,
      'level': level,
      'createdAt': createdAt,
      'isSaved': isSaved,
    };
  }
}

class Option {
  int? id;
  String? text;

  Option({this.id, this.text});

  factory Option.fromJson(Map<String, dynamic> json) {
    return Option(
      id: json['id'],
      text: json['text'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
    };
  }
}
