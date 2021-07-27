part of jd.mrd_flutter_frameworks;

///
/// Author: caoyipeng@jd.com
/// Date: 2020-05-20 18:24:56
/// FilePath: /mrd_flutter_framworks/lib/common/event_bus_event.dart
/// Description:
///
class EventBusEvent<T> {
  String id;
  T data;

  EventBusEvent(this.id, this.data);
}

///找货任务的报价或抢单或价格或议价状态发生变更
class QuoteStateOrDisucussStateChangeEvent extends EventBusEvent<dynamic> {
  QuoteStateOrDisucussStateChangeEvent({String id, dynamic data}) : super(id, data);
}

///找货标题显示与隐藏
class HangeFindGoodsTitleShowStateEvent extends EventBusEvent<dynamic> {
  static bool titleOffStage = false;

  HangeFindGoodsTitleShowStateEvent({String id, dynamic data}) : super(id, data);
}

///结算标题显示与隐藏
class SettleAccountTitleShowStateEvent extends EventBusEvent<dynamic> {
  static bool titleOffStage = false;

  SettleAccountTitleShowStateEvent({String id, dynamic data}) : super(id, data);
}

/// 消息标题显示与隐藏
class MessageListTitleShowStateEvent extends EventBusEvent<dynamic> {
  static bool titleOffStage = false;

  MessageListTitleShowStateEvent({String id, dynamic data}) : super(id, data);
}

/// 消息全部已读
class MessageAllReadShowStateEvent extends EventBusEvent<dynamic> {
  MessageAllReadShowStateEvent({String id, dynamic data}) : super(id, data);
}

/// 消息单个类型已读
class MessageTypeReadShowStateEvent extends EventBusEvent<dynamic> {
  MessageTypeReadShowStateEvent({String id, dynamic data}) : super(id, data);
}

///点击去找货切换到找货列表页
class GoToFindGoodsListEvent extends EventBusEvent<dynamic> {
  GoToFindGoodsListEvent({String id, dynamic data}) : super(id, data);
}

///刷新首页任务列表
class RefreshHomeTaskListEvent extends EventBusEvent<dynamic> {
  RefreshHomeTaskListEvent({String id, dynamic data}) : super(id, data);
}

///刷新首页
class RefreshFirstPageListEvent extends EventBusEvent<dynamic> {
  RefreshFirstPageListEvent({String id, dynamic data}) : super(id, data);
}

///招投记录三个子tab更新未读数
class UpdateOfferRecordUnreadCountEvent extends EventBusEvent<dynamic> {
  UpdateOfferRecordUnreadCountEvent({String id, dynamic data}) : super(id, data);
}

///我的订阅更新订阅列表
class UpdateMySubscriptionPathListEvent extends EventBusEvent<dynamic> {
  UpdateMySubscriptionPathListEvent({String id, dynamic data}) : super(id, data);
}

///修改筛选头部文字颜色变红
class DropDownHeaderTitleColorChangeEvent extends EventBusEvent<dynamic> {
  DropDownHeaderTitleColorChangeEvent({String id, dynamic data}) : super(id, data);
}

///app底部tabBar更新红点气泡
class UpdateTabBarRedDotEvent extends EventBusEvent<dynamic> {
  UpdateTabBarRedDotEvent({String id, int data}) : super(id, data);
}

///刷新我的界页
class RefreshMinePageListEvent extends EventBusEvent<dynamic> {
  RefreshMinePageListEvent({String id, dynamic data}) : super(id, data);
}

///更新银行卡后 刷新页面
class UpdateBankInfoListEvent extends EventBusEvent<dynamic> {
  UpdateBankInfoListEvent({String id, dynamic data}) : super(id, data);
}

/// 上传图片库里使用，如果上传图片报登录态失效则通知individual_driver退出登录
class LoginOutEvent extends EventBusEvent<dynamic> {
  LoginOutEvent({String id, dynamic data}) : super(id, data);
}

///选择路线的三个tab切换时 数据的通知
class UpdateSelectPathListEvent extends EventBusEvent<dynamic> {
  UpdateSelectPathListEvent({String id, dynamic data}) : super(id, data);
}

//原生给flutter发消息接收后中 转发的通知
class DriverAppNativeToFlutterEvent extends EventBusEvent<EventSinkBean> {
  DriverAppNativeToFlutterEvent({String id, EventSinkBean data}) : super(id, data);
}

///招投记录标题显示与隐藏
class RecommendGoodsListTopShowStateEvent extends EventBusEvent<dynamic> {
  static bool titleOffStage = false;

  RecommendGoodsListTopShowStateEvent({String id, dynamic data}) : super(id, data);
}

/// 全国货源提货距离、招投记录全部的弹窗是否展示
class UpdateMeunDialogShowStateEvent extends EventBusEvent<dynamic> {
  UpdateMeunDialogShowStateEvent({String id, dynamic data}) : super(id, data);
}

class CarOwnerChangeQuotingEvent extends EventBusEvent<EventSinkBean> {
  CarOwnerChangeQuotingEvent({String id, EventSinkBean data}) : super(id, data);
}

///车老板车队关系列表刷新
class CarOwnerFleetRelationsEvent extends EventBusEvent<EventSinkBean> {
  CarOwnerFleetRelationsEvent({String id, EventSinkBean data}) : super(id, data);
}

/// 车老板认证首页loaddata
class CarOwnerAttestationEvent extends EventBusEvent<EventSinkBean> {
  CarOwnerAttestationEvent({String id, EventSinkBean data}) : super(id, data);
}

// 消息未读数
class RefreshMessageUnReadCountEvent extends EventBusEvent<EventSinkBean> {
  RefreshMessageUnReadCountEvent({EventSinkBean data}) : super(EventBusKey.refreshMessageUnReadCount, data);
}

//刷新任务列表
class RefreshTaskListEvent extends EventBusEvent<EventSinkBean> {
  RefreshTaskListEvent({EventSinkBean data}) : super(EventBusKey.refreshTaskList, data);
}

//刷新结算列表
class RefreshSettleListEvent extends EventBusEvent<EventSinkBean> {
  RefreshSettleListEvent({EventSinkBean data}) : super(EventBusKey.refreshSettleList, data);
}

///车老板-我的钱包数据刷新
class CarOwnerWalletEvent extends EventBusEvent<EventSinkBean> {
  CarOwnerWalletEvent({String id, EventSinkBean data}) : super(id, data);
}

///上传定位监听
class UploadAddressEvent extends EventBusEvent<EventSinkBean> {
  UploadAddressEvent({String id, EventSinkBean data}) : super(id, data);
}

