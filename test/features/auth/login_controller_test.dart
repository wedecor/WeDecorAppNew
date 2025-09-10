import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:wedecor_enquiries/features/auth/application/login_controller.dart';

void main() {
  group('LoginController', () {
    test('initial state is idle', () {
      final container = ProviderContainer();
      
      expect(
        container.read(loginControllerProvider),
        const LoginState.idle(),
      );

      container.dispose();
    });

    test('reset changes state to idle', () {
      final container = ProviderContainer();
      
      final controller = container.read(loginControllerProvider.notifier);
      controller.reset();

      expect(
        container.read(loginControllerProvider),
        const LoginState.idle(),
      );

      container.dispose();
    });
  });
}