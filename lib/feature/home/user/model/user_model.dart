// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';


List<UserModel> recentUserModelFromJson(String str) =>
    List<UserModel>.from(json.decode(str).map((x) => UserModel.fromJson(x)));

String recentUserModelToJson(List<UserModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UserModel {
  String? userId;
  String? name;
  String? email;
  String? photo;
  String? searchName;
  UserModel({
    this.userId,
    this.name,
    this.email,
    this.photo,
    this.searchName
  });

  UserModel copyWith({
    String? userId,
    String? name,
    String? email,
    String? photo,
    String? searchName,

  }) {
    return UserModel(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      photo: photo ?? this.photo,
      searchName: searchName ?? this.searchName,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userId': userId,
      'name': name,
      'email': email,
      'photo': photo,
      'search_name': searchName,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      userId: map['firebaseID'] != null ? map['firebaseID'] as String : null,
      name: map['name'] != null ? map['name'] as String : null,
      email: map['email'] != null ? map['email'] as String : null,
      photo: map['photo'] != null ? map['photo'] as String : null,
      searchName: map['search_name'] != null ? map['search_name'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserModel(userId: $userId, name: $name, email: $email, photo: $photo,searchName: $searchName)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UserModel &&
        other.userId == userId &&
        other.name == name &&
        other.email == email &&
        other.searchName == searchName &&
        other.photo == photo;
  }

  @override
  int get hashCode {
    return userId.hashCode ^ name.hashCode ^ email.hashCode ^ photo.hashCode ^ searchName.hashCode  ;
  }
}
