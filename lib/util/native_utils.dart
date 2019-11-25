part of jd.mrd_flutter_frameworks;



class NativeUtils {
  static void callNum(String phone) async{
    if(ObjectUtil.isEmpty(phone)){
      ToastUtils.openToast("电话号码为空");
      return;
    }


      String url='tel:'+phone;
      if(await canLaunch(url)) {
        await launch(url);
      } else {
        print('不能访问');
      }
  }






}
