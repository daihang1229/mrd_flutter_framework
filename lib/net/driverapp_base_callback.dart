///
/// Author: liyanjun43@jd.com
/// Date: 2021-10-25 14:25:21
/// FilePath: /mrd_flutter_framworks/lib/net/driverapp_base_callback.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class DriverAppBaseHttpCallBack implements HttpCallBack {
  HttpCallBack subCallback;
  DriverAppBaseHttpCallBack(this.subCallback);

  @override
  void onComplete(bool isSuccess, String tag) {
    subCallback.onComplete(isSuccess, tag);
  }

  @override
  void onError(Exception? exception, String msg, String tag) {
    subCallback.onError(exception, NetWorkString.NETWORK_LOG_OVERFLOW, tag);
  }

  @override
  void onFailureCallBack(String failureMsg, String tag) {
    subCallback.onFailureCallBack(NetWorkString.fixOverflowChar(failureMsg), tag);
  }

  @override
  void onStartCallBack(String tag) {
    subCallback.onStartCallBack(tag);
  }

  @override
  void onSuccessCallBack(BaseResponse? response, String tag) {
    subCallback.onSuccessCallBack(response!, tag);
  }
}
