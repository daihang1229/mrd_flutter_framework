package com.jd.mrd.mrd_flutter_framworks;

import android.content.Intent;
import android.text.TextUtils;
import android.util.Log;
import android.widget.Toast;

import com.jd.mrd.jdhelp.base.activity.CommonJDWebViewActivity;
import com.jd.mrd.jdhelp.base.util.CommonBase;
import com.jd.mrd.mrdAndroidlogin.util.LoginUtils;
import com.jd.mrd.mrdframework.core.MrdApplication;
import com.jd.mrd.security.sdk.utils.ToastUtil;

import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.plugin.common.PluginRegistry.Registrar;

/** MrdFlutterFramworksPlugin */
public class MrdFlutterFramworksPlugin implements MethodCallHandler {

  //正式包要改成false
  private static final boolean isTest = true;
  private static Registrar mRegistrar;
  /** Plugin registration. */
  public static void registerWith(Registrar registrar) {
    mRegistrar = registrar;
    final MethodChannel channel = new MethodChannel(registrar.messenger(), "mrd_flutter_framworks");
    channel.setMethodCallHandler(new MrdFlutterFramworksPlugin());
  }

  @Override
  public void onMethodCall(MethodCall call, Result result) {
    String methodName = call.method;
    if (methodName.equals("getPlatformVersion")) {
      result.success("Android " + android.os.Build.VERSION.RELEASE);
    } else if (methodName.equals("getPin")) {
      String pin;
      if (isTest) {
        pin = "tms20181016";
      } else {
        pin = LoginUtils.getHelper(mRegistrar.activity().getApplication()).getPin();
      }
      result.success(pin);
    } else if (methodName.equals("getA2")) {
      String a2;
      if (isTest) {
        a2 = "AAFdLdYpAEB1TxoF4l1ycw_4nS4sqCEK_ypFiXYiZWdQB6YjsdkXfmcF8Hj6NF4rlTxyfL94Mn1KbXHIEkZNw7tjIZfVql66";
      } else {
        a2 = LoginUtils.getHelper(mRegistrar.activity().getApplication()).getA2();
      }
      result.success(a2);
    } else if (methodName.equals("getLoginName")) {
      result.success(CommonBase.getLoginName());
    } else if (methodName.equals("showToast")) {
      String toastContent = call.argument("toastContent");
      Toast.makeText(mRegistrar.context(), toastContent, Toast.LENGTH_SHORT).show();
    } else if (methodName.equals("getAccount")){
      if (isTest) {
        result.success("tms20181016");
      } else {
        result.success(CommonBase.getDriverCode() == null ? "" : CommonBase.getDriverCode());
      }
    } else if (methodName.equals("openWebViewActivity")) {
      Boolean isNeedLogin = call.argument("isNeedLogin");
      CommonJDWebViewActivity.openJDWebView(mRegistrar.activity(),call.argument("url"),call.argument("title"),isNeedLogin != null ? isNeedLogin: false);
      result.success("");
    } else {
      result.notImplemented();
    }
  }
}
