import 'thumbnail.dart';

class Place {
  const Place({
    required this.id,
    required this.title,
    required this.description,
    required this.articleUrl,
    this.thumbnail,
    this.imageName,
  });

  final int id;
  final String title;
  final String description;
  final String articleUrl;
  final Thumbnail? thumbnail;
  final String? imageName;

  String? get imageUrl => thumbnail?.source;

  factory Place.fromJson(Map<String, dynamic> json) {
    final image = json['thumbnail'];

    return Place(
      id: (json['pageid'] as num).toInt(),
      title: json['title'] as String,
      description: json['extract'] as String? ?? '',
      articleUrl: json['fullurl'] as String,
      imageName: json['pageimage'] as String?,
      thumbnail: image == null
          ? null
          : Thumbnail.fromJson(image as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pageid': id,
      'title': title,
      'extract': description,
      'fullurl': articleUrl,
      'pageimage': imageName,
      'thumbnail': thumbnail?.toJson(),
    };
  }

  Place copyWith({
    int? id,
    String? title,
    String? description,
    String? articleUrl,
    Thumbnail? thumbnail,
    String? imageName,
    bool clearThumbnail = false,
    bool clearImageName = false,
  }) {
    return Place(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      articleUrl: articleUrl ?? this.articleUrl,
      thumbnail: clearThumbnail ? null : thumbnail ?? this.thumbnail,
      imageName: clearImageName ? null : imageName ?? this.imageName,
    );
  }
}
