class WeekResponse {
  final bool success;
  final int statusCode;
  final String message;
  final WeekData data;

  WeekResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory WeekResponse.fromJson(Map<String, dynamic> json) {
    return WeekResponse(
      success: json['success'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: WeekData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "success": success,
      "statusCode": statusCode,
      "message": message,
      "data": data.toJson(),
    };
  }
}

class WeekData {
  final List<Week> week;
  final int activeCount;

  WeekData({
    required this.week,
    required this.activeCount,
  });

  factory WeekData.fromJson(Map<String, dynamic> json) {
    return WeekData(
      week: (json['week'] as List)
          .map((e) => Week.fromJson(e))
          .toList(),
      activeCount: json['activeCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "week": week.map((e) => e.toJson()).toList(),
      "activeCount": activeCount,
    };
  }
}

class Week {
  final String id;
  final String name;
  final int order;
  final String userId;
  final bool active;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Week({
    required this.id,
    required this.name,
    required this.order,
    required this.userId,
    required this.active,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Week.fromJson(Map<String, dynamic> json) {
    return Week(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      order: json['order'] ?? 0,
      userId: json['userId'] ?? '',
      active: json['active'] ?? false,
      status: json['status'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "order": order,
      "userId": userId,
      "active": active,
      "status": status,
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
    };
  }
}
