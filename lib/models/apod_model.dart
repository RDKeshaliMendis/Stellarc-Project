class ApodModel {
  final String title;
  final String explanation;
  final String date;
  final String mediaType;
  final String url;
  final String? copyright; 

  ApodModel({
    required this.title,
    required this.explanation,
    required this.date,
    required this.mediaType,
    required this.url,
    this.copyright,
  });

  factory ApodModel.fromJson(Map<String, dynamic> json) {
    return ApodModel(
      title: json['title'] ?? "",
      explanation: json['explanation'] ?? "",
      date: json['date'] ?? "",
      mediaType: json['media_type'] ?? "image",
      url: json['url'] ?? "",
      copyright: json['copyright'], 
    );
  }
}