import 'package:flutter/material.dart';

abstract class AppLogger {
  void warn(String message);
  void error(String message);
}

class DebugPrintLogger implements AppLogger {
  @override
  void warn(String message) => debugPrint(message);
  @override
  void error(String message) => debugPrint(message);
}
