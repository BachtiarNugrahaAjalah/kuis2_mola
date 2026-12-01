import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Contoh penggunaan Platform Channel (MethodChannel).
/// Di Android, method 'getPlatformInfo' dijawab oleh MainActivity.kt.
/// Di platform lain (web/desktop) yang tidak punya handler native,
/// service ini memakai fallback agar aplikasi tidak crash.
class PlatformService {
  static const MethodChannel _channel = MethodChannel(
    'com.example.kuis_mola2/platform',
  );

  Future<String> getPlatformInfo() async {
    if (kIsWeb) return 'Web';

    try {
      final result = await _channel.invokeMethod<String>('getPlatformInfo');
      return result ?? _fallback();
    } on PlatformException catch (e) {
      developer.log('PlatformException: ${e.message}', name: 'PlatformService');
      return _fallback();
    } on MissingPluginException {
      return _fallback();
    }
  }

  String _fallback() => defaultTargetPlatform.name;
}
