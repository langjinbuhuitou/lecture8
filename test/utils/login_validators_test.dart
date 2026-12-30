import 'package:flutter_test/flutter_test.dart';
import 'package:lecture8/utils/login_validators.dart';

void main() {
  group('学号校验', () {
    test('必填校验', () {
      expect(validateStudentId(null), '学号不能为空');
      expect(validateStudentId(''), '学号不能为空');
    });

    test('必须为10位', () {
      expect(validateStudentId('123'), '学号必须为10位');
      expect(validateStudentId('12345678901'), '学号必须为10位');
    });

    test('10位内容仍须为纯数字', () {
      expect(validateStudentId('12345abcde'), '学号只能包含数字');
      expect(validateStudentId('123456789 '), '学号只能包含数字');
    });

    test('合法学号通过校验', () {
      expect(validateStudentId('2026123401'), isNull);
    });
  });

  group('密码校验', () {
    test('必填且至少6位', () {
      expect(validatePassword(null), '密码不能为空');
      expect(validatePassword(''), '密码不能为空');
      expect(validatePassword('12345'), '密码长度至少为6位');
    });

    test('6位及以上密码通过校验', () {
      expect(validatePassword('123456'), isNull);
      expect(validatePassword('abc12345'), isNull);
    });
  });
}
