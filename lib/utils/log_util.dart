import 'dart:convert';

import 'package:material_ui/material_ui.dart';

class LogUtil {
static final List<String> _logs = [];
  static List<String> get logs => List.unmodifiable(_logs);

  // 解析调用信息
  static String _resolveCaller() {
    final stack = StackTrace.current.toString().split('\n');

    String? line;

    for (final l in stack) {
      if (l.contains('package:') && !l.contains('log_util.dart')) {
        line = l;
        break;
      }
    }

    if (line == null) return 'unknown';

    final match = RegExp(r'package:([^/]+)/(.+\.dart):(\d+)').firstMatch(line);

    if (match != null) {
      final filepath = match.group(2) ?? 'unknown';
      final lineNum = match.group(3) ?? 'unknown';
      return '$filepath:$lineNum';
    }

    return 'unknown';
  }

  // 添加日志
  static Future<void> log(String message, {String level = 'INFO'}) async {
    final caller = _resolveCaller();

    debugPrint('[$level] [$caller] $message');

    // 创建日志条目
    final timestamp = DateTime.now().toIso8601String();

    final logEntry = jsonEncode({
      'timestamp': timestamp,
      'level': level,
      'caller': caller,
      'message': message,
    });

    _logs.add(logEntry);
  }
}
