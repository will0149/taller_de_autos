import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../data/datasources/remote/auth/auth_adapter.dart';
import '../../logics/auth/login_logic.dart';

final loginLogicProvider =
    NotifierProvider<_LoginLogicNotifier, LoginLogic>(_LoginLogicNotifier.new);

class _LoginLogicNotifier extends Notifier<LoginLogic> {
  static LoginLogic? _instance;

  @override
  LoginLogic build() {
    // TODO: replace baseUrl with environment config from core/constants
    final adapter = AuthAdapter(http.Client(), 'https://api.harpyregistry.com');

    _instance ??= LoginLogic(adapter);

    _instance!.addListener(() {
      state = _instance!;
    });

    return _instance!;
  }
}
