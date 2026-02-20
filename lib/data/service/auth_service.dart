import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'auth_token';

  static Future<void> login(String token) async {
    print('\n' + '═' * 60);
    print('🔐 [TOKEN CREATE] Сохраняем токен в защищенное хранилище');
    print('📝 Token: $token');
    print('💾 Storage: FlutterSecureStorage (зашифровано в ОС)');
    
    await _storage.write(key: _tokenKey, value: token);
    
    print('✅ Токен успешно сохранен!');
    print('═' * 60 + '\n');
  }

  static Future<void> logout() async {
    print('\n' + '═' * 60);
    print('🗑️ [TOKEN DELETE] Удаляем токен из защищенного хранилища');
    
    final tokenBefore = await _storage.read(key: _tokenKey);
    print('📝 Token before delete: ${tokenBefore != null ? '${tokenBefore.substring(0, 20)}...' : '[NO TOKEN]'}');
    
    await _storage.delete(key: _tokenKey);
    
    final tokenAfter = await _storage.read(key: _tokenKey);
    print('📝 Token after delete: ${tokenAfter ?? '[DELETED]'}');
    print('✅ Токен успешно удален!');
    print('═' * 60 + '\n');
  }

  static Future<bool> isLoggedIn() async {
    String? token = await _storage.read(key: _tokenKey);
    return token != null;
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }
}
