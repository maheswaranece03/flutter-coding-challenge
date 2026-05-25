class GithubRepoModel {
  final String name;
  final String description;
  final int stars;
  final String ownerName;
  final String ownerAvatar;

  GithubRepoModel({
    required this.name,
    required this.description,
    required this.stars,
    required this.ownerName,
    required this.ownerAvatar,
  });

  factory GithubRepoModel.fromJson(Map<String, dynamic> json) {
    return GithubRepoModel(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      stars: json['stargazers_count'] ?? 0,
      ownerName: json['owner']['login'] ?? '',
      ownerAvatar: json['owner']['avatar_url'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'stars': stars,
      'ownerName': ownerName,
      'ownerAvatar': ownerAvatar,
    };
  }

  factory GithubRepoModel.fromMap(Map<String, dynamic> map) {
    return GithubRepoModel(
      name: map['name'],
      description: map['description'],
      stars: map['stars'],
      ownerName: map['ownerName'],
      ownerAvatar: map['ownerAvatar'],
    );
  }
}
