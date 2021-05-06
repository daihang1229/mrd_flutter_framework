///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 15:33:51
/// FilePath: /mrd_flutter_framworks/lib/base/widget/jpat_keyboard_destoryer.dart
/// Description: 
///
import 'package:flutter/widgets.dart';

/// 在 [KeyboardDestroyer] 区域内触摸屏幕可以将键盘收起
class KeyboardDestroyer extends StatefulWidget {
  const KeyboardDestroyer({
    Key key,
    this.child,
  });

  final Widget child;

  @override
  _KeyboardDestroyerState createState() => _KeyboardDestroyerState();
}

class _KeyboardDestroyerState extends State<KeyboardDestroyer> {
  /// 在列表开始滚动时收起键盘，后续持续滚动期间不再处理键盘
  bool _isIgnoreNotification = true;

  @override
  Widget build(BuildContext context) {
    return NotificationListener(
      onNotification: (notify) {
        if (notify is ScrollStartNotification) {
          _isIgnoreNotification = false;
        }

        if (notify is UserScrollNotification && !_isIgnoreNotification) {
          _dismissKeyboard(context);
          _isIgnoreNotification = true;
        }

        return false;
      },
      child: GestureDetector(
        onTapDown: (_) => _dismissKeyboard(context),
        behavior: HitTestBehavior.translucent,
        child: widget.child,
      ),
    );
  }

  void _dismissKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }
}