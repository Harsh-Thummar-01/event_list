class EventModel {
  final String title;
  final String description;
  final int id;
  final int userId;

  EventModel({
    required this.title,
    required this.description,
    required this.id,
    required this.userId,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      title: json['title'] as String,
      description: json['body'] as String,
      id: json['id'] as int,
      userId: json['userId'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'body': description, 'id': id, 'userId': userId};
  }
}
