class NoteModel {
  final int id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime timeDate;
  final String timeHour;

  NoteModel({
    required this.id,
    required this.title,
    required this.description,
    required this.timeDate,
    required this.timeHour,
    this.isCompleted = false,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      isCompleted: json['isCompleted'] ?? false,
      timeDate: DateTime.parse(json['timeDate']),
      timeHour: json['timeHour'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'timeDate': timeDate.toIso8601String(),
      'timeHour': timeHour,
    };
  }

  NoteModel copyWith({
    int? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? timeDate,
    String? timeHour,
  }) {
    return NoteModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      timeDate: timeDate ?? this.timeDate,
      timeHour: timeHour ?? this.timeHour,
    );
  }
}
