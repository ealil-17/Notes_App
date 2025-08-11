import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureService {
  static final _storage = FlutterSecureStorage();

  static Future<void> writePasswordHash(String folderId, String hash) async {
    await _storage.write(key: 'pwd_$folderId', value: hash);
  }

  static Future<String?> readPasswordHash(String folderId) async {
    return await _storage.read(key: 'pwd_$folderId');
  }

  static Future<void> deletePasswordHash(String folderId) async {
    await _storage.delete(key: 'pwd_$folderId');
  }
}