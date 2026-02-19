class PracticeModel {
  String id;
  String title;
  String audioUrl;
  String time;

  PracticeModel({
    required this.id,
    required this.title,
    required this.audioUrl,
    required this.time,
  });

  factory PracticeModel.fromJson(Map<String, dynamic> json, String docId) {
    return PracticeModel(
      id: docId,
      title: json['title'] ?? '',
      audioUrl: json['audioUrl'] ?? '',
      time: json['time'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "audioUrl": audioUrl,
      "time": time,
      "createdAt": DateTime.now(),
    };
  }
}
