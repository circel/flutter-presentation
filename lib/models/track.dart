class Track {
  final String id;
  final String title;
  final String artist;
  final String image;
  final String previewUrl;

  Track({
    required this.id,
    required this.title,
    required this.artist,
    required this.image,
    required this.previewUrl,
  });

  factory Track.fromJson(Map<String, dynamic> json) {
    return Track(
      id: json['id'] ?? '',
      title: json['name'] ?? 'Unknown',
      artist: (json['artists'] as List).map((a) => a['name']).join(', '),
      image: (json['album']['images'] as List).isEmpty
          ? ''
          : json['album']['images'][0]['url'],
      previewUrl: json['preview_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'artist': artist,
        'image': image,
        'previewUrl': previewUrl,
      };
}
