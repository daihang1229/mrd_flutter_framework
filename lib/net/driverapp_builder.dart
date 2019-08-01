part of jd.mrd_flutter_frameworks;

class DriverAppWLWgHttpBuilder extends WLWgHttpBuilder implements GWCallBack{
  DriverAppWLWgHttpBuilder():super(){
    setGwCallBack(this);
  }

  @override
  void onGWErrorCallBack(int code, String msg) {
    // TODO: implement onGWErrorCallBack
    if (143 == code) {
      CommonChannel.logout(promptLoginStateInvalid:true);
    }
  }
}
