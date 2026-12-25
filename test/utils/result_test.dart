import 'package:base_mvvm_riverpod/utils/result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Result', () {
    test('Ok exposes value and folds to ok branch', () {
      const result = Result.ok(42);
      expect(result.isOk, isTrue);
      expect(result.isError, isFalse);
      expect(
        result.fold(ok: (v) => 'ok:$v', error: (e) => 'err:$e'),
        'ok:42',
      );
    });

    test('Error exposes exception and folds to error branch', () {
      final result = Result<int>.error(Exception('boom'));
      expect(result.isOk, isFalse);
      expect(result.isError, isTrue);
      expect(
        result.fold(ok: (v) => 'ok:$v', error: (e) => 'err:$e'),
        contains('boom'),
      );
    });
  });
}
