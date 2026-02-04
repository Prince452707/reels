class ReelModel {
  final String id;
  final String videoUrl;
  final String userName;
  final String profileImg;
  final String description;
  final int likes;
  final int comments;
  final bool isLiked;

  ReelModel({
    required this.id,
    required this.videoUrl,
    required this.userName,
    required this.profileImg,
    required this.description,
    this.likes = 0,
    this.comments = 0,
    this.isLiked = false,
  });

  factory ReelModel.fromJson(Map<String, dynamic> json) {
    return ReelModel(
      id: json['id'],
      videoUrl: json['videoUrl'],
      userName: json['userName'],
      profileImg: json['profileImg'],
      description: json['description'],
      likes: json['likes'] ?? 0,
      comments: json['comments'] ?? 0,
      isLiked: json['isLiked'] ?? false,
    );
  }
}
