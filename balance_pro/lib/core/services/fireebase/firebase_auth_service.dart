import 'package:balance_pro/core/models/users.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseAuthService {
  FirebaseAuthService._();
  static final FirebaseAuthService instance = FirebaseAuthService._();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // دالة لإنشاء حساب جديد
  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) {
        throw Exception('User creation failed');
      }

      // تخزين بيانات المستخدم في Firestore
      final appUser = AppUser(
        uid: user.uid,
        email: email,
        name: name,
        balance: 36000, 
        cardNumber: '**** 0000', 
        validThru: '01/30', 
        cvv: '***', 
        address: 'Gaza',
        phone: '+972597340712'
      );

      await FirebaseFirestore.instance.collection('users').doc(user.uid).set(appUser.toMap());

      return appUser;
    } catch (e) {
      throw Exception('Error in sign up: $e');
    }
  }

  // دالة لتسجيل الدخول
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) {
        throw Exception('User not found');
      }

      // استرجاع بيانات المستخدم من Firestore
      final docSnapshot = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();

      if (docSnapshot.exists) {
        return AppUser.fromMap(docSnapshot.data()!, user.uid);
      } else {
        throw Exception('User data not found in Firestore');
      }
    } catch (e) {
      throw Exception('Error in sign in: $e');
    }
  }
}
