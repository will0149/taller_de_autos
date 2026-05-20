import 'package:flutter/foundation.dart';

import '../../../data/datasources/remote/auth/auth_adapter.dart';

enum LoginStatus { idle, loading, success, failure }

class LoginLogic extends ChangeNotifier {
  final AuthAdapter _adapter;

  LoginLogic(this._adapter);

  LoginStatus _status = LoginStatus.idle;
  String? _errorMessage;
  String? _token;

  LoginStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String? get token => _token;
  bool get isLoading => _status == LoginStatus.loading;

  Future<void> login({required String email, required String password}) async {
    _status = LoginStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _adapter.login(email: email, password: password);
      _token = response['token'] as String?;
      _status = LoginStatus.success;
    } on HttpException catch (e) {
      _errorMessage = e.statusCode == 401
          ? 'Credenciales incorrectas'
          : 'Error del servidor. Intenta de nuevo.';
      _status = LoginStatus.failure;
    } catch (_) {
      _errorMessage = 'Sin conexión. Verifica tu red.';
      _status = LoginStatus.failure;
    }

    notifyListeners();
  }

  void reset() {
    _status = LoginStatus.idle;
    _errorMessage = null;
    notifyListeners();
  }
}
