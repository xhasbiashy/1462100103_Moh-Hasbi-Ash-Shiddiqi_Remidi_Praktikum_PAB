class AppUserModel {
  final String uid;
  final String name;
  final String email;
  final String instagram;
  final String photoUrl;

  const AppUserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.instagram,
    required this.photoUrl,
  });

  factory AppUserModel.fromMap(Map<String, dynamic> map) {
    return AppUserModel(
      uid: (map['uid'] ?? '').toString(),
      name: (map['name'] ?? 'SpaceNews User').toString(),
      email: (map['email'] ?? '').toString(),
      instagram: (map['instagram'] ?? '@spacenews.core').toString(),
      photoUrl: (map['photoUrl'] ?? '').toString(),
    );
  }
}
