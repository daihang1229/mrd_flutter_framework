import 'package:flutter/material.dart';

abstract class SafeState<T extends StatefulWidget> extends State<T> {
  void safeSetState(VoidCallback fn) {
    if (mounted) {
      setState(fn);
    }
  }
}