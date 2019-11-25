part of jd.mrd_flutter_frameworks;
class EventBusEvent<T> {
  String id;
  T data;

  EventBusEvent(this.id, this.data);
}
///找货任务的报价或报名或价格或议价状态发生变更
//class QuoteStateOrDisucussStateChangeEvent extends EventBusEvent<dynamic> {
//  QuoteStateOrDisucussStateChangeEvent({String id,dynamic data}) : super(id, data);
//}

