///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/common/event_sink_bean.dart
/// Description: 事件数据封装类，用于原生与Flutter通信的事件数据传递
///
part of jd.mrd_flutter_frameworks;

/// EventSinkBean - 事件数据封装类
///
/// 用于封装从原生平台传递到Flutter的事件数据
/// 提供JSON解析功能，方便数据转换和访问
///
/// 核心功能:
/// - 封装事件数据结构
/// - 提供JSON解析方法
///
/// 使用场景:
/// - 原生与Flutter通信
/// - 事件总线数据传递
/// - 模块间通信
class EventSinkBean {
  /// 模块名称
  ///
  /// 标识事件来源的模块
  String? moduleName;

  /// 事件代码
  ///
  /// 标识事件类型或操作码
  int? code;

  /// 事件数据
  ///
  /// 包含事件的具体内容，可以是任意类型
  dynamic data;

  /// 从JSON构造函数
  ///
  /// 从JSON映射创建EventSinkBean实例
  ///
  /// 参数:
  /// - json: Map<String, dynamic> JSON映射数据
  EventSinkBean.fromJson(Map<String, dynamic> json)
      : moduleName = json['moduleName'],
        code = json['code'],
        data = json['data'];
}
