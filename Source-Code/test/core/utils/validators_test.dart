import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('required fails on null, empty, or whitespace', () {
      expect(Validators.required(null), isNotNull);
      expect(Validators.required(''), isNotNull);
      expect(Validators.required('   '), isNotNull);
      expect(Validators.required('hello', fieldName: 'Name'), isNull);
    });

    test('minLength validates trimmed length', () {
      expect(Validators.minLength('ab', 3, fieldName: 'Title'), isNotNull);
      expect(Validators.minLength('  ab ', 3, fieldName: 'Title'), isNotNull);
      expect(Validators.minLength('abc', 3, fieldName: 'Title'), isNull);
    });

    test('maxLength allows null and short strings', () {
      expect(Validators.maxLength(null, 5), isNull);
      expect(Validators.maxLength('hello', 5), isNull);
      expect(Validators.maxLength('hello!', 5, fieldName: 'Notes'), isNotNull);
    });

    test('email validates basic email format', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('invalid-email'), isNotNull);
      expect(Validators.email('user@example.com'), isNull);
    });

    test('compose returns the first validation error', () {
      final result = Validators.compose('a', [
        (v) => Validators.required(v, fieldName: 'Title'),
        (v) => Validators.minLength(v, 3, fieldName: 'Title'),
      ]);
      expect(result, 'Title must be at least 3 characters.');
    });
  });
}
