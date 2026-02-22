

import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/user_entity.dart';

class UserModel {
  final String uid;
  final String email;

  const UserModel({
    required this.uid,
    required this.email,
  });

  /// 🔥 Mapping dari Firebase / JSON ke Model
  factory UserModel.fromFirebase(User user) {
    return UserModel(
      uid: user.uid,
      email: user.email ?? '',
    );
  }

  /// 🔥 Mapping Model → Entity (Clean Architecture)
  UserEntity toEntity() {
    return UserEntity(
      uid: uid,
      email: email,
    );
  }
}