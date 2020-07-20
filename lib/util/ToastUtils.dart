part of jd.mrd_flutter_frameworks;

class ToastUtils{
  static const platform = const MethodChannel('mrd_flutter_framworks');
  static openToast(String content) async{
    if(content == null || content.isEmpty) {
      return;
    }
    await platform.invokeMethod("showToast",{"toastContent":content});
  }
}

