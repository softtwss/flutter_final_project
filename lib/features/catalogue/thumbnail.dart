class Thumbnail {
  const Thumbnail({
    required this.source,
    required this.width,
    required this.height,
  });

  final String source;
  final int width;
  final int height;

  factory Thumbnail.fromJson(Map<String, dynamic> json) {
    return Thumbnail(
      source: json['source'] as String,
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'source': source, 'width': width, 'height': height};
  }

  Thumbnail copyWith({String? source, int? width, int? height}) {
    return Thumbnail(
      source: source ?? this.source,
      width: width ?? this.width,
      height: height ?? this.height,
    );
  }
}
