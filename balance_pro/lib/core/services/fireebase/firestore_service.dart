import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/transaction.dart';
import '../../models/users.dart';

class FirestoreService {
  FirestoreService._();
  static final FirestoreService instance = FirestoreService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _usersCol =>
      _db.collection('users');

  Future<AppUser?> getUser(String uid) async {
    final doc = await _usersCol.doc(uid).get();
    if (!doc.exists) return null;
    final data = doc.data();
    if (data == null) return null;
    return AppUser.fromMap(data, doc.id);
  }

  Future<void> saveUser(AppUser user) async {
    await _usersCol.doc(user.uid).set(user.toMap(), SetOptions(merge: true));
  }

  Stream<List<TransactionModel>> userTransactionsStream(String uid) {
    return _usersCol
        .doc(uid)
        .collection('transactions')
        .orderBy('date', descending: true)
        .withConverter<TransactionModel>(
          fromFirestore: (snap, _) => TransactionModel.fromFirestore(snap),
          toFirestore: (tx, _) => tx.toMap(),
        )
        .snapshots()
        .map((snapshot) => snapshot.docs.map((d) => d.data()).toList());
  }

  Future<void> addTransaction(String uid, TransactionModel tx) async {
    await _usersCol.doc(uid).collection('transactions').add(tx.toMap());
  }

  Future<void> deleteTransaction(String uid, String transactionId) async {
    await _usersCol
        .doc(uid)
        .collection('transactions')
        .doc(transactionId)
        .delete();
  }

  Future<void> updateCard({
  required String uid,
  required String cardNumber,
  required String validThru,
  required String cvv,
}) async {
  await _usersCol.doc(uid).update({
    'cardNumber': cardNumber,
    'validThru': validThru,
    'cvv': cvv,
    'updatedAt': FieldValue.serverTimestamp(),
  });
}
  /// ✅ تحديث بيانات البروفايل (name/phone/address) في users/{uid}
  Future<void> updateProfile({
    required String uid,
    required String name,
    required String phone,
    required String address,
  }) async {
    await _usersCol.doc(uid).set(
      {
        'name': name,
        'phone': phone,
        'address': address,
      },
      SetOptions(merge: true),
    );
  }

  

}
