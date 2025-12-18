import 'package:flutter/foundation.dart';

import '../event_dispatcher.dart';
import '../event_manager.dart';
import '../events/event_definitions.dart';
import 'flexible_event_handler.dart';

/// 通用灵活事件处理器
/// 
/// 允许在多处注册同一事件类型的处理逻辑，并在每个使用处自定义处理逻辑
/// 同时支持处理公共事件和自定义事件
 class CommonFlexibleEventHandler extends FlexibleEventHandler {

  /// 构造函数
  CommonFlexibleEventHandler({
    EventManager? eventManager,
    bool debugMode = false,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        );


  @override
  void registerEventHandlers() {
    //这里需要通过 这个来注册
      //registerCommonEventType(eventType)
  }

  /// 处理公共事件
  ///
  /// 子类应该重写此方法来处理公共事件
  /// [event] 要处理的事件
  /// 返回事件处理结果
  @override
  Future<EventHandlingResult> handleCommonEvent(BaseEvent event)  async{


    // 默认实现，子类应该重写此方法
    if (debugMode) {
      debugPrint('${runtimeType.toString()}: Common event handler not implemented for event type - ${event.eventType}');
    }
    return EventHandlingResult.ignored;
  }

}