import 'package:flutter/material.dart';

/// 用于避免在State已dispose后调用setState导致的异常
abstract class SafeState<T extends StatefulWidget> extends State<T> {
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// 安全地调用 setState
  void safeSetState(VoidCallback fn) {
    if (!_disposed && mounted) {
      setState(fn);
    }
  }
}
