import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/remote_config_models.dart';

class RemoteConfigService {
  RemoteConfigService._();
  static final instance = RemoteConfigService._();

  static const String endpoint =
      'https://api.npoint.io/9fbee4d2127743aac21a';

  Future<RemoteConfigData> fetchConfig() async {
    final res = await http.get(Uri.parse(endpoint));
    if (res.statusCode != 200) {
      throw Exception('Remote config failed: ${res.statusCode}');
    }
    final json = jsonDecode(res.body) as Map<String, dynamic>;
    return RemoteConfigData.fromMap(json);
  }
}
