part of jd.mrd_flutter_frameworks;

///
/// Author: xufan65@jd.com
/// Date: 2019-11-29 18:20:46
/// FilePath: /mrd_flutter_framworks/lib/common/event_bus_key.dart
/// Description:
///
///存放所有的eventBus的key值，防止重复注册
class EventBusKey {
  //跳转到找货tab界面
  static final String goToFindGoodsListTab = 'goToFindGoodsListTab';

  //刷新任务列表
  static final String refreshTaskListTab = 'refreshTaskListTab';

  //找货标题显示与隐藏
  static final String changeFindGoodsTitleShowState = 'changeFindGoodsTitleShowState';

  //结算标题显示与隐藏
  static final String changeSettleAccountsTitleShowState = 'changeSettleAccountsTitleShowState';

  //点击去找货切换到找货列表页
  static final String goToFindGoodsListKey = 'goToFindGoodsListKey';

  //切换到任务列表页
  static final String goToTaskListKey = 'goToTaskListKey';

  //切换到结算列表页
  static final String goToSettleListKey = 'goToSettleListKey';

  //刷新首页
  static final String refreshFirstPage = 'refreshFirstPage';

  //刷新首页吸顶title文字
  static final String refreshFirstPageTitleTextStyle = 'refreshFirstPageTitleTextStyle';

  //刷新首页新手引导按钮的显示与否
  static final String refreshSimulateStatus = 'refreshSimulateStatus';

  //更新任务tabBar红点数
  static final String updateTaskTabRedCounttKey = 'updateTaskTabRedCounttKey';

  //更新结算tabBar红点数
  static final String updateSettleTabRedCounttKey = 'updateSettleTabRedCounttKey';

  //更新结算tabBar红点数
  static final String updateSettlingRedPointCounttKey = 'updateSettlingRedPointCounttKey';

  //更新我的tabBar红点数
  static final String updateMineTabRedCounttKey = 'updateMineTabRedCounttKey';

  //更换银行卡后刷新页面
  static final String updateBankInfo = 'updateBankInfo';

  //登录态失效退出登录
  static final String outLogin = 'outLogin';

  //路线选择切换的event_key
  static final String selectPathListChange = 'selectPathListChange';

  //消息全部已读
  static final String messageChangetoAllReaded = 'messageChangetoAllReaded';

  //单个类型消息已读
  static final String messageChangetoTypeReaded = 'messageChangetoTypeReaded';

  //原生给flutter发消息接收后中转的key
  static final String driverappNativeToFlutter = 'driverappNativeToFlutter';

  // 全国货源提货距离、招投记录全部的弹窗是否展示
  static final String meunDialogShowState = 'meunDialogShowState';

  // 车老板筛选
  static final String carOwnerChangeQuoting = 'carOwnerChangeQuoting';

  //车老板车队关系列表刷新
  static final String fleetRelationListRefresh = 'fleetRelationListRefresh';

  //车老板车认证首页刷新
  static final String carOwnerAttestationRefresh = 'carOwnerAttestationRefresh';

  // 刷新消息未读数
  static final String refreshMessageUnReadCount = 'refreshMessageUnReadCount';

  // 刷新任务列表
  static final String refreshTaskList = 'resfreshTaskList';

  //刷新结算列表
  static final String refreshSettleList = 'resfreshSettleList';

  //车老板-我的钱包数据刷新
  static final String refreshCarOwnerWalletList = 'refreshCarOwnerWalletList';

  //开启定时上传定位
  static final String startUploadAddress = 'startUploadAddress';
}
