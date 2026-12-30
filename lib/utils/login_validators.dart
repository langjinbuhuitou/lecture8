/// 学号依次校验必填、十位长度、纯数字格式。
String? validateStudentId(String? value) {
  if (value == null || value.isEmpty) {
    return '学号不能为空';
  }
  if (value.length != 10) {
    return '学号必须为10位';
  }
  if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
    return '学号只能包含数字';
  }
  return null;
}

/// 密码依次校验必填、最少六位。
String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return '密码不能为空';
  }
  if (value.length < 6) {
    return '密码长度至少为6位';
  }
  return null;
}
