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
      expect(controller.displayName, 'alex');
    });

    test('sets and clears errorMessage on invalid sign-in', () async {
      final controller = AuthController();
      addTearDown(controller.dispose);

      final result = await controller.signIn(email: '', password: '123');
      expect(result, isFalse);
      expect(controller.errorMessage, isNotNull);

      controller.clearError();
      expect(controller.errorMessage, isNull);
    });

    test('registers a new account with full name and email', () async {
      final controller = AuthController();
      addTearDown(controller.dispose);

      final result = await controller.register(
        fullName: '  Alex Morgan ',
        email: 'alex@formly.dev',
        password: 'password123',
      );

      expect(result, isTrue);
      expect(controller.isAuthenticated, isTrue);
      expect(controller.displayName, 'Alex Morgan');
      expect(controller.userEmail, 'alex@formly.dev');
    });

    test('supports guest sign-in with optional display name and sign-out', () {
      final controller = AuthController();
      addTearDown(controller.dispose);

      controller.signInAsGuest(displayName: '  Sam  ');
      expect(controller.isAuthenticated, isTrue);
      expect(controller.isGuest, isTrue);
      expect(controller.displayName, 'Sam');
      expect(controller.userEmail, isNull);

      controller.signOut();
      expect(controller.isAuthenticated, isFalse);
      expect(controller.isGuest, isFalse);
      expect(controller.displayName, isNull);
    });
  });
}
