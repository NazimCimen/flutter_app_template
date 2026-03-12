import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel extends Equatable {
  @JsonKey(name: 'id')
  final String? userId;
  @JsonKey(name: 'full_name')
  final String? nameSurname;
  @JsonKey(name: 'email_address')
  final String? email;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;


  const UserModel({
    this.userId,
    this.nameSurname,
    this.email,
    this.createdAt,
  });

  UserModel copyWith({
    String? userId,
    String? nameSurname,
    String? email,
    DateTime? createdAt,
    bool? isPremium,
  }) => UserModel(
    userId: userId ?? this.userId,
    nameSurname: nameSurname ?? this.nameSurname,
    email: email ?? this.email,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [userId, nameSurname, email, createdAt];

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
