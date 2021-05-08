part of jd.mrd_flutter_frameworks;

class ToastUtils{
  static openToast(String content) async{
    logD(content);
    BotToast.showText(text:content); //popup a text toast;
  }
}

