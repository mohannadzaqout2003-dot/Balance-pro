import 'package:flutter/material.dart';
import '../../core/models/remote_config_models.dart';
import '../../core/services/remote_config/remote_config_service.dart';

class RemoteConfigProvider extends ChangeNotifier {
  RemoteConfigData? _data;
  bool _loading = false;
  String? _error;
  DateTime? _lastFetch;

  RemoteConfigData? get data => _data;
  bool get loading => _loading;
  String? get error => _error;

  bool get hasData => _data != null;

  /// Prevent excessive network calls
  bool get _isCacheValid {
    if (_lastFetch == null) return false;
    return DateTime.now().difference(_lastFetch!) <
        const Duration(minutes: 10);
  }

  Future<void> load({bool force = false}) async {
    if (_loading) return;
    if (!force && _isCacheValid && _data != null) return;

    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await RemoteConfigService.instance.fetchConfig();
      _data = result;
      _lastFetch = DateTime.now();
    } catch (e) {
      _error = 'Failed to load remote configuration';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void clear() {
    _data = null;
    _lastFetch = null;
    notifyListeners();
  }
}
