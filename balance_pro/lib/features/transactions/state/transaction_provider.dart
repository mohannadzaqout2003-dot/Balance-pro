import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import '../../../core/models/transaction.dart';
import '../../../core/services/fireebase/firestore_service.dart';

class TransactionProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService.instance;

  final List<TransactionModel> _transactions = [];
  List<TransactionModel> get transactions => List.unmodifiable(_transactions);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  StreamSubscription<List<TransactionModel>>? _subscription;

  void _setLoading(bool value) {
    if (_isLoading == value) return;
    _isLoading = value;
    _safeNotify();
  }

  void _setError(String? message) {
    _errorMessage = message;
    _safeNotify();
  }

  void _safeNotify() {
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      Future.microtask(() {
        if (!hasListeners) return;
        notifyListeners();
      });
      return;
    }
    notifyListeners();
  }

  Future<void> startListening(String uid) async {
    if (uid.isEmpty) return;

    _setLoading(true);
    _setError(null);

    await _subscription?.cancel();

    _subscription = _firestoreService.userTransactionsStream(uid).listen(
      (list) {
        _transactions
          ..clear()
          ..addAll(list);
        _setLoading(false);
      },
      onError: (e) {
        _setError('Failed to load transactions.');
        _setLoading(false);
      },
    );
  }

  Future<void> stopListening() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
