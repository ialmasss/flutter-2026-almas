import 'package:flutter_test/flutter_test.dart';
import 'package:warmups/warmup3/validators.dart';

void main() {
  group('validateEmail', () {
    test('empty is an error', () => expect(validateEmail(''), isNotNull));
    test(
      'no @ is an error',
      () => expect(validateEmail('almas.kz'), isNotNull),
    );
    test('valid email passes', () => expect(validateEmail('a@b.kz'), isNull));
  });

  group('validateName', () {
    test(
      'spaces only is an error',
      () => expect(validateName('   '), isNotNull),
    );
    test('normal name passes', () => expect(validateName('Almas'), isNull));
  });
}
