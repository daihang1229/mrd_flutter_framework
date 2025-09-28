/// 用于存放 京驿的页面 key，别的子项目需要跳转京驿的时候，目前使用 [EventBusPublicKey] 通知跳转的方法。注意严格保证唯一性
/// 对应主项目京驿 会在启动的时候监听 事件，通过此页面键进行区分跳转
class IndividualDriverPageKey {
  // 用于打开一个 flutter 的页面
  static const String myLongTenderOfferPage = 'myLongTenderOfferPage';
}
