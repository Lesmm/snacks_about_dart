import 'dart:async';

import 'package:snacks_about_dart/util/snack_logger.dart';

void main() async {
  print(testFinallyOverride());

  test();
}

String testFinallyOverride() {
  try {
    print("body 执行");
    throw Exception("出错了");
  } catch (e) {
    print("catch 执行");
    return "catch 的返回值";
  } finally {
    print("finally 执行");
    return "finally 的返回值"; // 覆盖 catch 的 return
  }
}

void test() {
  try {
    print("body 执行");
    throw Exception("出错了");
  } catch (e) {
    print("catch 执行");
    return;
  } finally {
    print("finally 执行");
  }
}
