import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:slay_queen/features/register/data/models/user_model.dart';

class AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSource({required this.firebaseAuth, required this.firestore});

  Future<UserModel> register({
    required String email,
    required String password,
  }) async {

    final credential = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user!;
    try {
      await firestore
          .collection('users')
          .doc(user.uid)
          .set({
            'uid': user.uid,
            'email': email,
            'createdAt': FieldValue.serverTimestamp(),
          })
          .timeout(const Duration(seconds: 15));
    } catch (firestoreError) {
      print('Firestore write failed: $firestoreError');

    }
    return UserModel(uid: user.uid, email: user.email ?? '');
  }
}
