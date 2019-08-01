part of jd.mrd_flutter_frameworks;

class DriverAppWLWgHttpBuilder extends WLWgHttpBuilder {
  DriverAppWLWgHttpBuilder():super(){

  }

  @override
  void onGWErrorCallBack(int code, String msg) {
//    setGwCallBack(new MyGWCallBack());
  }



}

class MyGWCallBack implements GWCallBack{
  @override
  void onGWErrorCallBack(int code, String msg) {
    if (143 == code) {
      CommonChannel.logout(promptLoginStateInvalid:true);
    }
  }
}
