/// @author zhuxiaoan1
/// @date 2025/7/30
/// @describe 定位额外信息
/// 对应 Kotlin 的 Builder 类
class LocationExtraInfoBuilder {
  final Map<String, dynamic> _info;

  /// 对应 Kotlin 的 Builder 构造函数
  LocationExtraInfoBuilder([Map<String, dynamic>? info]) : _info = info ?? <String, dynamic>{};

  /// 对应 Kotlin 的 put 方法
  LocationExtraInfoBuilder put(dynamic key, dynamic value) {
    _info[key] = value;
    return this;
  }

  /// 界面
  LocationExtraInfoBuilder page(Type clazz) {
    return page2(clazz.toString());
  }

  /// 界面, 可以传入 String 类型
  LocationExtraInfoBuilder page2(String clazz) {
    _info['page'] = clazz.toString();
    return this;
  }

  /// 司机签到
  LocationExtraInfoBuilder typeDriverSign() {
    _info['type'] = '司机签到';
    return this;
  }

  /// 签到
  LocationExtraInfoBuilder typeSign() {
    _info['type'] = '签到';
    return this;
  }

  /// 发车
  LocationExtraInfoBuilder typeDeparture() {
    _info['type'] = '发车';
    return this;
  }

  /// 到车
  LocationExtraInfoBuilder typeArrive() {
    _info['type'] = '到车';
    return this;
  }

  /// 完成任务
  LocationExtraInfoBuilder typeFinish() {
    _info['type'] = '完成任务';
    return this;
  }

  /// 开始任务
  LocationExtraInfoBuilder typeStart() {
    _info['type'] = '开始任务';
    return this;
  }

  /// 装车
  LocationExtraInfoBuilder typeLoadCar() {
    _info['type'] = '装车';
    return this;
  }

  /// 扫码靠台
  LocationExtraInfoBuilder typeScanNearCounter() {
    _info['type'] = '扫码靠台';
    return this;
  }

  /// 设置派车单号
  LocationExtraInfoBuilder taskTransWorkCode(String? transWorkCode) {
    _info['trans_work_code'] = transWorkCode ?? '';
    return this;
  }

  /// 派车明细单号
  LocationExtraInfoBuilder taskTransWorkItemCode(String? transWorkItemCode) {
    _info['trans_work_item_code'] = transWorkItemCode ?? '';
    return this;
  }

  /// 运输单号
  LocationExtraInfoBuilder taskTransJobCode(String? transJobCode) {
    _info['trans_job_code'] = transJobCode ?? '';
    return this;
  }

  /// 运输明细单号
  LocationExtraInfoBuilder taskTransJobItemCode(String? transJobItemCode) {
    _info['trans_job_item_code'] = transJobItemCode ?? '';
    return this;
  }

  /// 备注
  LocationExtraInfoBuilder comment(String? comment) {
    _info['comment'] = comment ?? '';
    return this;
  }

  /// 对应 Kotlin 的 build() 方法
  Map<String, dynamic> build() {
    return _info;
  }
}
