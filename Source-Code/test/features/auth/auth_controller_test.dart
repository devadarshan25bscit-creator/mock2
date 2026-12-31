import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/auth/auth.dart';

void main() {
  group('AuthController', () {
    test('starts unauthenticated and signs in with trimmed email', () async {
      final controller = AuthController();
      addTearDown(controller.dispose);

      expect(controller.isAuthenticated, isFalse);
      expect(controller.userEmail, isNull);

      final result = await controller.signIn(
        email: '  alex@formly.dev ',
        password: 'secret123',
      );

      expect(result, isTrue);
      expect(controller.isAuthenticated, isTrue);
      expect(controller.isGuest, isFalse);
      expect(controller.userEmail, 'alex@formly.dev');
    });

    test('supports guest sign-in and sign-out', () {
      final controller = AuthController();
      addTearDown(controller.dispose);

      controller.signInAsGuest();
      expect(controller.isAuthenticated, isTrue);
      expect(controller.isGuest, isTrue);
      expect(controller.userEmail, isNull);

      controller.signOut();
      expect(controller.isAuthenticated, isFalse);
      expect(controller.isGuest, isFalse);
    });
  });
}
