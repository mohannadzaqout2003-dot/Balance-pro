import 'package:balance_pro/core/models/users.dart';
import 'package:balance_pro/core/services/fireebase/firestore_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _fs = FirestoreService.instance;

  AppUser? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  AppUser? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  /// ✅ Get user doc from Firestore or create one if missing
  Future<AppUser> _getOrCreateUserDoc({
    required String uid,
    required String email,
    required String nameFallback,
  }) async {
    final existing = await _fs.getUser(uid);
    if (existing != null) return existing;

    final newUser = AppUser(
      uid: uid,
      email: email,
      name: nameFallback.isNotEmpty ? nameFallback : 'Guest User',
      balance: 150.0,
      phone: '',
      address: '',
      cardNumber: '**** **** **** 1234',
      validThru: '01/30',
      cvv: '***',
    );

    await _fs.saveUser(newUser);
    return newUser;
  }

  Future<void> signUp(String name, String email, String password) async {
    _setLoading(true);
    _setError(null);

    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = userCredential.user;
      if (user == null) {
        _setError('Failed to sign up.');
        return;
      }

      // تحديث displayName في FirebaseAuth (اختياري)
      await user.updateDisplayName(name);
      // ignore: deprecated_member_use
      await user.updateProfile(displayName: name);

      // ✅ إنشاء/حفظ المستخدم في Firestore
      final docUser = await _getOrCreateUserDoc(
        uid: user.uid,
        email: user.email ?? email.trim(),
        nameFallback: name.trim(),
      );

      _currentUser = docUser;
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      _setError(e.message ?? 'Failed to sign up.');
    } catch (e) {
      _setError('Failed to sign up. Error: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> signIn(String email, String password) async {
    _setLoading(true);
    _setError(null);

    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = userCredential.user;
      if (user == null) {
        _setError('Invalid email or password');
        return;
      }

      // ✅ جلب البيانات الحقيقية من Firestore
      final docUser = await _getOrCreateUserDoc(
        uid: user.uid,
        email: user.email ?? email.trim(),
        nameFallback: user.displayName ?? '',
      );

      _currentUser = docUser;
      notifyListeners();
    } on FirebaseAuthException catch (_) {
      _setError('Invalid email or password');
    } catch (e) {
      _setError('Something went wrong. Error: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> signOut() async {
    _setLoading(true);
    try {
      await _auth.signOut();
      _currentUser = null;
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  /// ✅ Refresh from Firestore (the real source of truth)
  Future<void> refreshUser() async {
    try {
      final fb = _auth.currentUser;
      if (fb == null) {
        _currentUser = null;
        notifyListeners();
        return;
      }

      await fb.reload();
      final uid = fb.uid;

      final fromDb = await _fs.getUser(uid);

      // لو الوثيقة مش موجودة (نادر) ننشئها
      _currentUser = fromDb ??
          await _getOrCreateUserDoc(
            uid: uid,
            email: fb.email ?? '',
            nameFallback: fb.displayName ?? '',
          );

      notifyListeners();
    } catch (e) {
      // ما نظهر error كبيرة للمستخدم هنا
      debugPrint('Error refreshing user: $e');
    }
  }
}
