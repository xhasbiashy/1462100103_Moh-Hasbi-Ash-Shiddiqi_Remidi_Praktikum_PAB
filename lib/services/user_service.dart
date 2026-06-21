import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user_model.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<AppUserModel?> streamActiveUser() {
    final user = _auth.currentUser;
    if (user == null) {
      return Stream<AppUserModel?>.value(null);
    }

    return _firestore.collection('users').doc(user.uid).snapshots().map((doc) {
      if (!doc.exists || doc.data() == null) {
        return AppUserModel(
          uid: user.uid,
          name: user.displayName ?? 'SpaceNews User',
          email: user.email ?? '',
          instagram: '@spacenews.core',
          photoUrl: user.photoURL ?? '',
        );
      }
      return AppUserModel.fromMap(doc.data()!);
    });
  }
}
