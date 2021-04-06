package com.jd.mrd.mrd_flutter_framworks;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.hardware.Camera;
import android.net.Uri;
import android.os.Build;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;

import androidx.annotation.NonNull;
import androidx.core.app.ActivityCompat;
import androidx.core.app.NotificationManagerCompat;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.FragmentActivity;

import com.alibaba.fastjson.JSON;
import com.google.gson.Gson;
import com.jd.feedback.FeedbackActivity;
import com.jd.feedback.FeedbackSDK;
import com.jd.mrd.jdhelp.base.bean.CarrierDriverBaseInfoDto;
import com.jd.mrd.jdhelp.base.feedback.FeedbackUtils;
import com.jd.mrd.jdhelp.base.uploadLocation.UpLoadLocationUtils;
import com.jd.mrd.jdhelp.base.util.CommonBase;
import com.jd.mrd.jdhelp.base.util.CommonUtil;
import com.jd.mrd.jdhelp.base.util.JDMaUtils;
import com.jd.mrd.jdhelp.base.util.JDUpgradeUtil;

import com.jd.mrd.jdhelp.base.util.TTSUtil;
import com.jd.mrd.jdhelp.base.util.ToastUtil;
import com.jd.mrd.jdhelp.base.util.UserInfoUtils;
import com.jd.mrd.mrdAndroidlogin.util.LoginUtils;
import com.jd.mrd.mrd_flutter_framworks.bean.EventSinkBean;
import com.jd.mrd.mrd_flutter_framworks.utils.MapUtils;
import com.jd.mrd.mrdframework.core.MrdApplication;
import com.jd.mrd.permission.JDPermissionInfos;
import com.jd.mrd.permission.JDPermissionRequest;
import com.jingdong.sdk.jdcrashreport.JdCrashReport;
import com.jingdong.sdk.talos.LogX;
import com.jingdong.sdk.uuid.UUID;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentLocationListener;
import com.tencent.map.geolocation.TencentLocationManager;
import com.yanzhenjie.permission.AndPermission;
import com.yanzhenjie.permission.runtime.Permission;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import io.flutter.Log;
import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.EventChannel;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.plugin.common.PluginRegistry.Registrar;
import jd.mrd.androidfeedback.activity.FeedbackWebActivity;
import jd.mrd.androidfeedback.bean.PassportLoginFeedbackBean;
import jd.wjlogin_sdk.common.WJLoginHelper;

/**
 * MrdFlutterFramworksPlugin
 */
public class MrdFlutterFramworksPlugin implements FlutterPlugin, MethodCallHandler, EventChannel.StreamHandler, ActivityAware {
    private static final String TAG = "MrdFlutterFramworksPlugin";
    private static final String EVENT_CHANNEL = "plugins.flutter.io/mrd_flutter_framworks_event";
    //正式包要改成false
    private static final boolean isTest = false;

    private int testDevelopModeType = 0; //0 测试  1 预发  2正式
    private String testPin = "tms4f";
    private String testA2 = "AAJgNOUDAEDn8UTKZ-XBOmMZnOdCpVx_Jir4sdi9kIHp7NbDgLRERBDC96mj-arLSskDIkj08iTVjoa5MPxO93-ahlvkgGNL";

//    private int testDevelopModeType = 0; //0 测试  1 预发  2正式
//    private String testPin = "hrrtest";
//    private String testA2 = "AAJefeX2AEAleRzJwbx-n0AwMkAx0aGYKBncn9RPBR8TmoCsn5ZWdTR_8WZBBd1ci1KMY6ewpDHMu0OWthgk9K-G3lZXTjgd";

//    private int testDevelopModeType = 1; //0 测试  1 预发  2正式
//    private String testPin = "tkggjatuff1234";
//    private String testA2 = "AAJeuipmAEBuPIEMx0qNH--Cec7xFKzLOeJB4rNSN8lE-R2W-wqqGpG8dc90kqQFUYuiUrZJmZ4IKc6BKYGwzbmgYOEQeOtu";

    private static EventChannel.EventSink globalEventSink;
    private static EventSinkBean eventCache;
    private static MethodChannel channel;

    private static Activity mActivity;

    private final static int SYSTEM_PERMISSION_IS_CLOSE = 1;
    private final static int SYSTEM_PERMISSION_IS_OPEN = 2;

    private final static String UPLOAD_ADDRESS_OPEN = "1";
    private final static String UPLOAD_ADDRESS_CLOSE = "2";

    /**
     * Plugin registration.
     */
    public static void registerWith(Registrar registrar) {
        mActivity = registrar.activity();

        MrdFlutterFramworksPlugin mrdFlutterFramworksPlugin = new MrdFlutterFramworksPlugin();
        channel = new MethodChannel(registrar.messenger(), "mrd_flutter_framworks");
        channel.setMethodCallHandler(mrdFlutterFramworksPlugin);

        new EventChannel(registrar.messenger(), EVENT_CHANNEL).setStreamHandler(mrdFlutterFramworksPlugin);
    }

    /// FlutterPlugin 的两个 方法
    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
        Log.e("onAttachedToEngine", "onAttachedToEngine");
        MrdFlutterFramworksPlugin mrdFlutterFramworksPlugin = new MrdFlutterFramworksPlugin();
        channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), "mrd_flutter_framworks");
        channel.setMethodCallHandler(this);

        new EventChannel(flutterPluginBinding.getBinaryMessenger(), EVENT_CHANNEL).setStreamHandler(mrdFlutterFramworksPlugin);
    }

    ///activity 生命周期
    @Override
    public void onAttachedToActivity(ActivityPluginBinding activityPluginBinding) {
        mActivity = activityPluginBinding.getActivity();
        Log.e("onAttachedToActivity", "onAttachedToActivity");

    }

    @Override
    public void onDetachedFromActivityForConfigChanges() {
        Log.e("onDetachedFromActivityForConfigChanges", "onDetachedFromActivityForConfigChanges");

    }

    @Override
    public void onReattachedToActivityForConfigChanges(ActivityPluginBinding activityPluginBinding) {
        Log.e("onReattachedToActivityForConfigChanges", "onReattachedToActivityForConfigChanges");
    }

    @Override
    public void onDetachedFromActivity() {
        Log.e("onDetachedFromActivity", "onDetachedFromActivity");
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
        Log.e("onDetachedFromEngine", "onDetachedFromEngine");
    }

    @Override
    public void onMethodCall(MethodCall call, Result result) {
        if (result == null) {
            return;
        }
        String methodName = call.method;
        if (methodName.startsWith("get")) {
            switch (methodName) {
                case "getDevelopModeType":
                    result.success(isTest ? testDevelopModeType : CommonBase.getDevelopModeType());
                    break;
                case "getPin":
                    String pin;
                    if (isTest) {
                        pin = testPin;
                    } else {
                        pin = LoginUtils.getHelper(mActivity.getApplication(), UUID.readDeviceUUIDBySync(mActivity)).getPin();
                    }
                    result.success(pin);
                    break;
                case "getVirtualPin":
                    result.success("$12323$");
                    break;
                case "getA2":
                    String a2;
                    if (isTest) {
                        a2 = testA2;
                    } else {
                        a2 = LoginUtils.getHelper(mActivity.getApplication(), UUID.readDeviceUUIDBySync(mActivity)).getA2();
                    }
                    result.success(a2);
                    break;
                case "getLoginName":
                    result.success(CommonBase.getLoginName());
                    break;
                case "getAccount":
                    if (isTest) {
                        result.success(testPin);
                    } else {
                        result.success(CommonBase.getDriverCode() == null ? "" : CommonBase.getDriverCode());
                    }
                    break;
                //获取84坐标系  没有地址名称
                case "getLocationInfoWGS84":
                    requestLocation(TencentLocationManager.COORDINATE_TYPE_WGS84, call, result);
                    break;
                //获取GCJ02坐标系 有地址名称
                case "getLocationInfoGCJ02":
                    requestLocation(TencentLocationManager.COORDINATE_TYPE_GCJ02, call, result);
                    break;
                case "getUserName":
                    String account;
                    if (isTest) {
                        account = testPin;
                    } else {
                        account = LoginUtils.getHelper(mActivity.getApplication(), UUID.readDeviceUUIDBySync(mActivity)).getUserAccount();
                    }
                    result.success(account);
                    break;
                case "getPhoneType":
                    result.success(Build.MODEL);
                    break;
                case "getpersoninfo": {
//                {
////                    balance = "0.4";
////                    bankStatus = 2;
////                    carrierCode = CR190927004861;
////                    dataSource = 9;
////                    headImg = "";
////                    personalIdCard = "130821********0627";
////                    personalMobile = "1368****362";
////                    personalName = "\U7a0b\U6653*";
////                    personalRealMobile = "NxEUM/kmk597M8B76OnzolAonkmQIjU34v5D5XuBl3/CkZsPfwNVSUrm4AYWEii5mNmbmCIlb2Uxj0qy45zRxYS/hhKsWjFWVCHPLnk9EXhIIeOt70
// /+tliXYC8DF9Mq34p87AXc3maswnWe5Hirdias+ZwB2to3VST7edvXAFo=";
////                    personalRealName = "\U7a0b\U6653\U5170";
////                    phoneNumber = 13681470362;
////                    totalPayPrice = 0;
////                    vehicleNumber = "\U8c6bD***011";
////                    vehicleNumberClear = "\U8c6bDM2011";
////                    verifyStatus = 30;
////                }
                    Map<String, Object> map = new HashMap<>();
                    if (isTest) {
                        map.put("carrierCode", "CR190927004861");
                        map.put("carrierType", "CR190927004861");
                        map.put("personalName", "fengtengxiao");
                        map.put("personalIdCard", "130821********0627");
                        map.put("personalMobile", "1368****362");
                        map.put("vehicleNumber", "京B1231");
                        map.put("vehicleNumberClear", "京B1231");
                        map.put("headImg", "");
                        map.put("verifyStatus", 30);
                        map.put("dataSource", 9);
                        map.put("personalRealName", "fengtengxiao");
                        map.put("personalRealMobile", "15117979742");
                        map.put("phoneNumber", "15117979742");
                        map.put("bankStatus", 1);
                        map.put("carrierRole", "1");
                    } else {
                        CarrierDriverBaseInfoDto dto = CommonBase.getLoginInfo();
                        if (dto != null) {
                            map.put("carrierCode", dto.carrierCode);
                            map.put("carrierType", dto.carrierType != null ? dto.carrierType.toString() : "");
                            map.put("personalName", dto.personalName);
                            map.put("personalIdCard", dto.personalIdCard);
                            map.put("personalMobile", dto.personalMobile);
                            map.put("vehicleNumber", dto.vehicleNumber);
                            map.put("vehicleNumberClear", dto.vehicleNumberClear);
                            map.put("headImg", dto.headImg);
                            map.put("verifyStatus", dto.verifyStatus != null ? dto.verifyStatus : -1);
                            map.put("dataSource", dto.dataSource != null ? dto.dataSource : -1);
                            map.put("bankStatus", dto.bankStatus != null ? dto.bankStatus : -1);
                            map.put("personalRealName", dto.personalRealName);
                            map.put("personalRealMobile", dto.personalRealMobile);
                            map.put("phoneNumber", dto.phoneNumber);
                            map.put("carrierRole", dto.carrierRole != null ? dto.carrierRole : "1");
                        }
                    }
                    result.success(map);
                    break;
                }
                case "getOSPrivacySetting": {
                    Map<String, Integer> map = new HashMap<>();
                    map.put("location", getLocationPermissionIsOpen());
                    map.put("camera", getCameraPermissionIsOpen());
                    map.put("photo", getWriteReadPermissionIsOpen());
                    map.put("readPhoneState", getReadPhoneStateIsOpen());
                    map.put("notification", getNotificationIsOpen(mActivity));
                    result.success(map);
                    break;
                }
                case "getInstalledMap": {
                    Map<String, Boolean> map = new HashMap<>();
                    map.put("baidu", MapUtils.checkBaiDuMapIsInstalled(mActivity));
                    map.put("gaode", MapUtils.checkGaoDeMapIsInstalled(mActivity));
                    map.put("tencent", MapUtils.checkTencentMapIsInstalled(mActivity));
                    result.success(map);
                    break;
                }
                case "getDeviceInfo":
                    getDeviceInfo(result);
                    break;
                case "getFeedbackCount":
                    getFeedbackStatistics(result);
                    break;
                case "getFilesPath":
                    String path;
                    if (mActivity != null) {
                        path = mActivity.getFilesDir().getAbsolutePath();
                    } else {
                        path = "";
                    }
                    result.success(path);
                    break;
                case "getVersionName":
                    String versionName;
                    if (mActivity != null) {
                        versionName = CommonUtil.getAppVersionName(mActivity);
                    } else {
                        versionName = "3.1.00";
                    }
                    result.success(versionName);
                    break;
                default:
                    result.notImplemented();
                    break;
            }
        } else if (methodName.startsWith("show")) {
            if (methodName.equals("showToast")) {
                String toastContent = call.argument("toastContent");
                if (MrdApplication.getInstance() != null) {
                    ToastUtil.text(toastContent, 0);
                }
                result.success(true);
            } else result.notImplemented();
        } else if (methodName.startsWith("track")) {
            if (isTest) return;
            switch (methodName) {
                case "track":
                    track(call, result);
                    break;
                case "trackBeginPage":
                    trackPage(call, result, 1);
                    break;
                case "trackEndPage":
                    trackPage(call, result, 2);
                    break;
                default:
                    result.notImplemented();
                    break;
            }
        } else if (methodName.startsWith("logX")) {
            //logX相关
            String tag = call.argument("tag");
            String msg = call.argument("msg");
            switch (methodName) {
                case "logXUploadTodayLog":
                    LogX.uploadLogManually();
                    result.success(true);
                    break;
                case "logXUploadLogManually":
                    String date = call.argument("date");
                    LogX.uploadLogManually(date);
                    result.success(true);
                    break;
                case "logXVerbose":
                    LogX.v(tag, msg);
                    result.success(true);
                    break;
                case "logXDebug":
                    LogX.d(tag, msg);
                    result.success(true);
                    break;
                case "logXWarn":
                    LogX.w(tag, msg);
                    result.success(true);
                    break;
                case "logXInfo":
                    LogX.i(tag, msg);
                    result.success(true);
                    break;
                case "logXError":
                    LogX.e(tag, msg);
                    result.success(true);
                    break;
                default:
                    result.notImplemented();
                    break;
            }
        } else {//不常用的放最后
            switch (methodName) {
                case "router":
                    router(call, result);
                    break;
                case "logout":
                    if (!isTest) {
                        logout(call, result);
                    }
                    break;
                case "openFeedback":
                    openFeedbackPage(result);
                    break;
                case "checkAppVersions":
                    JDUpgradeUtil.checkUpdate();
                    result.success(true);
                    break;
                case "speak":
                    speak(call, result);
                    break;
                case "speakStop":
                    speakStop(call, result);
                    break;
                case "openPdf":
                    String url = call.argument("url");
                    openPdf(url, result);
                    break;
                case "openOSSettingPage":
                    openOSSettingPage(result);
                    break;
                case "openMapPage":
                    openMapPage(call, result);
                    break;
                case "uploadAddress":
                    uploadAddress(call, result);
                    break;
                case "postCatchedException":
                    //线上环境才开启
                    if (!isTest && CommonBase.getDevelopModeType() == CommonBase.environment_online) {
                        String crashMessage = call.argument("crash_message");
                        String crashDetail = call.argument("crash_detail");
                        Map<String, String> map = new HashMap<>();
                        JdCrashReport.postFlutterException(createThrowable(crashMessage, crashDetail), "individual_driver_module", CommonUtil.getAppVersionName(mActivity), map);
                    }
                    break;
                case "requestPermission":
                    requestPermission(result);
                    break;
                default:
                    result.notImplemented();
                    break;
            }
        }

    }

    private void speakStop(MethodCall call, Result result) {
        TTSUtil.stop();
        result.success(true);
    }

    private void speak(MethodCall call, Result result) {
        HashMap<String, Object> arguments = call.arguments();
        String text = (String) arguments.get("text");
        if (!TextUtils.isEmpty(text)) {
            TTSUtil.speak(text);
        }
        result.success(true);
    }

    //页面埋点
    private void trackPage(MethodCall call, Result result, int startOrEnd) {
        try {
            if (!isTest) {
                HashMap<String, Object> arguments = call.arguments();
                String page_name = (String) arguments.get("page_name");
                if (startOrEnd == 1) {
                    JDMaUtils.pageBuryPoint(page_name);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            result.success(false);
            return;
        }
        result.success(true);
    }

    //事件埋点
    private void track(MethodCall call, Result result) {
        try {
            HashMap<String, Object> arguments = call.arguments();
            String track_event_key = (String) arguments.get("track_event_key");

            JDMaUtils.eventBuryPoint(track_event_key);
        } catch (Exception e) {
            e.printStackTrace();
            result.success(false);
            return;
        }
        result.success(true);
    }

    private void openFeedback(Result result) {
        String pin = LoginUtils.getHelper(MrdApplication.getInstance(), UUID.readDeviceUUIDBySync(mActivity)).getPin();
        Intent intent = new Intent();
        PassportLoginFeedbackBean passportLoginFeedbackBean = new PassportLoginFeedbackBean("8167", pin, LoginUtils.getHelper(MrdApplication.getInstance(), UUID.readDeviceUUIDBySync(mActivity)).getA2(), pin);
        intent.putExtra("feedback_bean", passportLoginFeedbackBean);
        intent.setClass(mActivity, FeedbackWebActivity.class);
        mActivity.startActivity(intent);
        result.success(true);
    }

    private void logout(MethodCall call, Result result) {
        HashMap<String, Object> arguments = call.arguments();
        boolean promptLoginStateInvalid = (Boolean) arguments.get("promptLoginStateInvalid");
        UserInfoUtils.clearLoginInfoAndJumpToLogin(promptLoginStateInvalid);
        result.success(true);
    }

    private void router(MethodCall call, Result result) {
        try {
            String actionKey = "router_action";
            HashMap<String, Object> arguments = call.arguments();

            Intent intent = new Intent((String) arguments.get(actionKey));
            for (Map.Entry<String, Object> entry : arguments.entrySet()) {
                String key = entry.getKey();
                if (!actionKey.equals(key)) {
                    Object value = entry.getValue();
                    if (value != null) {
                        if (value instanceof String) {
                            intent.putExtra(key, (String) value);
                        } else if (value instanceof Number) {
                            intent.putExtra(key, ((Number) value).longValue());
                        } else if (value instanceof Boolean) {
                            intent.putExtra(key, ((Boolean) value).booleanValue());
                        } else if (value instanceof List<?>) {
                            try {
                                if (((List<?>) value).size() > 0) {
                                    if (((List<?>) value).get(0) instanceof String) {
                                        intent.putStringArrayListExtra(key, ((ArrayList<String>) value));
                                    }
                                }
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        }
                    }
                }
            }
            intent.addCategory(Intent.CATEGORY_DEFAULT);
            mActivity.startActivity(intent);
        } catch (Exception e) {
            e.printStackTrace();
            result.success(false);
            return;
        }
        result.success(true);
    }

    public static void sendEventToFlutter(EventSinkBean eventSinkBean) {
        if (eventSinkBean == null) {
            return;
        }
        if (globalEventSink != null) {
            globalEventSink.success(JSON.toJSONString(eventSinkBean));
            eventCache = null;
        } else {
            eventCache = eventSinkBean;
        }
    }

    @Override
    public void onListen(Object o, EventChannel.EventSink eventSink) {
        globalEventSink = eventSink;
        if (eventCache != null) {
            globalEventSink.success(JSON.toJSONString(eventCache));
            eventCache = null;
        }
    }

    @Override
    public void onCancel(Object o) {
        globalEventSink = null;
    }

    public void openPdf(String url, Result result) {
        try {
            Uri uri = Uri.parse(url);
            Intent intent = new Intent(Intent.ACTION_VIEW, uri);
            mActivity.startActivity(intent);
        } catch (Exception e) {
            ToastUtil.text("手机系统暂无不支持打开此文件");
        } finally {
            result.success(true);
        }
    }

    public void openOSSettingPage(Result result) {
        try {
            Intent intent = new Intent().setAction("android.settings.APPLICATION_DETAILS_SETTINGS").setData(Uri.fromParts("package", mActivity.getPackageName(), null));
            mActivity.startActivity(intent);
        } catch (Exception e) {
            ToastUtil.text("打开系统界面失败");
        } finally {
            result.success(true);
        }
    }

    //相机权限是否打开
    private int getCameraPermissionIsOpen() {
        if (AndPermission.hasPermissions(mActivity, Permission.CAMERA)) {
            return SYSTEM_PERMISSION_IS_OPEN;
        } else {
            return SYSTEM_PERMISSION_IS_CLOSE;
        }
    }

    //定位权限是否打开
    private int getLocationPermissionIsOpen() {
        if (AndPermission.hasPermissions(mActivity, Permission.Group.LOCATION)) {
            return SYSTEM_PERMISSION_IS_OPEN;
        } else {
            return SYSTEM_PERMISSION_IS_CLOSE;
        }
    }

    //读写权限是否开启
    private int getWriteReadPermissionIsOpen() {
        if (AndPermission.hasPermissions(mActivity, Permission.Group.STORAGE)) {
            return SYSTEM_PERMISSION_IS_OPEN;
        } else {
            return SYSTEM_PERMISSION_IS_CLOSE;
        }
    }

    //读取手机状态是否开启
    private int getReadPhoneStateIsOpen() {
        if (AndPermission.hasPermissions(mActivity, Permission.Group.PHONE)) {
            return SYSTEM_PERMISSION_IS_OPEN;
        } else {
            return SYSTEM_PERMISSION_IS_CLOSE;
        }
    }

    //获取是否开启消息通知   该方法中已经对API19以下，API19-24，API24以上，这三种情况做了判断。直接使用其返回值即可。
    private int getNotificationIsOpen(Context context) {
        try {
            if (NotificationManagerCompat.from(context).areNotificationsEnabled()) {
                return SYSTEM_PERMISSION_IS_OPEN;
            } else {
                return SYSTEM_PERMISSION_IS_CLOSE;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return SYSTEM_PERMISSION_IS_CLOSE;

    }

    private void openMapPage(MethodCall call, Result result) {
        //        {
//            "mapKey":"baidu",
//                "fromLat":120.23,
//                "fromLng":120.23,
//                "toLat":120.23,
//                "toLng":120.23
//        }
        HashMap<String, String> arguments = call.arguments();
        String tag = arguments.get("mapKey");
        String fromLat = arguments.get("fromLat");
        String fromLng = arguments.get("fromLng");
        String toLat = arguments.get("toLat");
        String toLng = arguments.get("toLng");
        String from = arguments.get("from");
        String to = arguments.get("to");
        if (tag != null) {
            switch (tag) {
                case MapUtils.BAIDU_MAP_TAG:
                    MapUtils.openBaiDuMap(mActivity, fromLat, fromLng, toLat, toLng, from, to);
                    break;
                case MapUtils.GAODE_MAP_TAG:
                    MapUtils.openGaoDeMap(mActivity, fromLat, fromLng, toLat, toLng, from, to);
                    break;
                case MapUtils.TENCENT_MAP_TAG:
                    MapUtils.openTencentMap(mActivity, fromLat, fromLng, toLat, toLng, from, to);
                    break;
            }
            result.success(true);
        } else {
            result.success(false);
        }
    }

    private void uploadAddress(MethodCall call, Result result) {
        HashMap<String, String> arguments = call.arguments();
        String isOpen = arguments.get("isOpen");
        if (UPLOAD_ADDRESS_OPEN.equals(isOpen)) {//打开上传定位
            UpLoadLocationUtils.startLocationAndUpload(true);
        } else if (UPLOAD_ADDRESS_CLOSE.equals(isOpen)) {
            UpLoadLocationUtils.startLocationAndUpload(false);
        }
        result.success(true);
    }

    //获取定位--连续定位
    public static void requestLocation(int coordinateType, MethodCall call, Result result) {
        if (isTest) {
            HashMap<String, Object> hashMap = new HashMap<>();
            hashMap.put("code", 1);
            hashMap.put("lat", 39.90);
            hashMap.put("lng", 116.38);
            hashMap.put("address", "北京天安门");
            result.success(hashMap);
            return;
        }
        boolean openDialog = false;
        HashMap<String, Object> arguments = call.arguments();
        if (arguments != null && arguments.size() > 0 && arguments.containsKey("openDialog")) {
            openDialog = (boolean) arguments.get("openDialog");
        }
        TencentLocationManager mLocationManager = TencentLocationManager.getInstance(MrdApplication.getInstance().getApplicationContext());
        // 设置坐标系为 gcj-02, 缺省坐标为 gcj-02
        mLocationManager.setCoordinateType(coordinateType);
        mLocationManager.triggerCodeGuarder(true);

        final HashMap<String, Object> hashMap = new HashMap<>();
        TencentLocationListener tencentLocationListener = new TencentLocationListener() {
            @Override
            public void onLocationChanged(TencentLocation location, int error, String s) {
                if (error == TencentLocation.ERROR_OK) {
                    double latitude = location.getLatitude();
                    double longitude = location.getLongitude();
                    // 定位成功
                    if (latitude == 0 || longitude == 0) {
                        hashMap.put("code", 0);
                    } else {
                        hashMap.put("code", 1);
                        hashMap.put("lat", latitude);
                        hashMap.put("lng", longitude);
                        hashMap.put("address", location.getAddress());
                    }
                } else {
                    hashMap.put("code", 0);
                }
                mLocationManager.removeUpdates(this);
                result.success(hashMap);
            }

            @Override
            public void onStatusUpdate(String s, int i, String s1) {
                if (TencentLocationListener.CELL.equals(s)) {
                    if (i == TencentLocationListener.STATUS_DENIED) {
                        mLocationManager.removeUpdates(this);
                        hashMap.put("code", 0);
                        result.success(hashMap);
                    }
                } else if (TencentLocationListener.GPS.equals(s)) {
                    if (i == TencentLocationListener.STATUS_DISABLED) {
                        mLocationManager.removeUpdates(this);
                        hashMap.put("code", 0);
                        result.success(hashMap);
                    }
                } else if (TencentLocationListener.WIFI.equals(s)) {
                    if (i == TencentLocationListener.STATUS_LOCATION_SWITCH_OFF) {
                        mLocationManager.removeUpdates(this);
                        hashMap.put("code", 0);
                        result.success(hashMap);
                    }
                } else {
                    mLocationManager.removeUpdates(this);
                    hashMap.put("code", 0);
                    result.success(hashMap);
                }
            }
        };
        if (openDialog) {
            ToastUtil.text("请打开定位，不然会对执行任务有影响哦~");
        }
        mLocationManager.requestSingleFreshLocation(null, tencentLocationListener, Looper.getMainLooper());
    }

    //获取权限
    private void requestPermission(Result result) {
        if (CommonBase.isFirstRequestPermission() && !AndPermission.hasPermissions(mActivity, Permission.Group.STORAGE,
                Permission.Group.LOCATION) && !AndPermission.hasPermissions(mActivity, Permission.READ_PHONE_STATE)) {
            AlertDialog.Builder builder = new AlertDialog.Builder(mActivity)
                    .setMessage("1.京驿想访问您的定位权限，为您推荐附近合适的货源以及校验必要的在途节点；\n" +
                            "2.京驿想访问您的设备信息，为您提供升级检测、数据推送的服务以及必要节点的埋点统计服务；\n" +
                            "3.京驿想访问您的存储权限，帮助您完成图片上传、数据推送操作。")
                    .setPositiveButton("确认", (dialog, which) ->
                            AndPermission.with(mActivity)
                                    .runtime()
                                    .permission(Permission.Group.STORAGE,
                                            Permission.Group.LOCATION)
                                    .onGranted(permissions -> {
                                        AndPermission.with(mActivity)
                                                .runtime()
                                                .permission(Permission.READ_PHONE_STATE)
                                                .onGranted(p1 -> {
                                                    AndPermission.with(mActivity)
                                                            .runtime()
                                                            .permission(Permission.ACCESS_BACKGROUND_LOCATION)
                                                            .onGranted(p2 -> {
                                                                result.success(true);
                                                            })
                                                            .onDenied(p2 -> {
                                                                result.success(true);
                                                            })
                                                            .start();
                                                })
                                                .onDenied(p -> {
                                                    AndPermission.with(mActivity)
                                                            .runtime()
                                                            .permission(Permission.ACCESS_BACKGROUND_LOCATION)
                                                            .onGranted(p2 -> {
                                                                result.success(true);
                                                            })
                                                            .onDenied(p2 -> {
                                                                result.success(true);
                                                            })
                                                            .start();
                                                })
                                                .start();
                                        result.success(true);
                                    })
                                    .onDenied(permissions -> {
                                        AndPermission.with(mActivity)
                                                .runtime()
                                                .permission(Permission.READ_PHONE_STATE)
                                                .onGranted(p1 -> {
                                                    AndPermission.with(mActivity)
                                                            .runtime()
                                                            .permission(Permission.ACCESS_BACKGROUND_LOCATION)
                                                            .onGranted(p2 -> {
                                                                result.success(true);
                                                            })
                                                            .onDenied(p2 -> {
                                                                result.success(true);
                                                            })
                                                            .start();
                                                })
                                                .onDenied(p1 -> {
                                                    AndPermission.with(mActivity)
                                                            .runtime()
                                                            .permission(Permission.ACCESS_BACKGROUND_LOCATION)
                                                            .onGranted(p2 -> {
                                                                result.success(true);
                                                            })
                                                            .onDenied(p2 -> {
                                                                result.success(true);
                                                            })
                                                            .start();
                                                })
                                                .start();
                                    })
                                    .start());
            //解决 Unable to add window -- token android.os.BinderProxy@a879c03 is not valid; is your activity running?
            if (!mActivity.isFinishing()) {
                builder.show();
            }
            CommonBase.setFirstRequestPermission();
        }
    }


    private void openFeedbackPage(Result result) {
        mActivity.startActivity(new Intent(mActivity, FeedbackActivity.class));
        result.success(true);
    }

    private void getFeedbackStatistics(Result result) {
        //为测试环境时，或者phoneNumber为空
        //说明进入页面的时候 没有设置userid 这样执行下面 会报错  再次拦截
        // Unhandled Exception: PlatformException(error, Param 'userId' is necessary., null, java.lang.IllegalStateException: Param 'userId' is necessary.
        if (isTest || CommonBase.getPhoneNumber().isEmpty()) {
            Map<String, Object> mapResult = new HashMap<>();
            mapResult.put("code", 1);
            mapResult.put("unreadReplyCount", "0");
            result.success(mapResult);
            return;
        }
        WJLoginHelper wjLoginHelper = LoginUtils.getHelper(MrdApplication.getInstance(), UUID.readDeviceUUIDBySync(MrdApplication.getInstance()));
        boolean hasLogin = wjLoginHelper.hasLogin();
        if (hasLogin) {
            String pin = wjLoginHelper.getPin();
            FeedbackUtils.setUserNameAndPhoen(TextUtils.isEmpty(CommonBase.getPhoneNumber()) ? "" : CommonBase.getPhoneNumber(), pin);
        }
        FeedbackSDK.api_getFeedbackStatistics(new FeedbackSDK.FeedbackRequestListener() {
            @Override
            public void onSuccess(String s) {
                Gson gson = new Gson();
                Map<String, Object> map = gson.fromJson(s, Map.class);
                Map<String, Object> datamap = (Map) map.get("data");
                String unreadReplyCount = "0";
                if (datamap.containsKey("unreadReplyCount")) {
                    Integer integer = new Integer(0);
                    try {
                        unreadReplyCount = ((Double) datamap.get("unreadReplyCount")).intValue() + "";
                    } catch (Exception e) {
                        unreadReplyCount = "0";
                        e.printStackTrace();
                    }
                }
                Map<String, Object> mapResult = new HashMap<>();
                mapResult.put("code", 1);
                mapResult.put("unreadReplyCount", unreadReplyCount);
                result.success(mapResult);
            }

            @Override
            public void onFailure(Throwable throwable) {
                Map<String, Object> mapResult = new HashMap<>();
                mapResult.put("code", 0);
                mapResult.put("unreadReplyCount", "");
                result.success(mapResult);
            }
        });
    }

    private void getDeviceInfo(Result result) {
        Map<String, Object> map = new HashMap<>();
        map.put("deviceId", isTest ? "" : TextUtils.isEmpty(UUID.readDeviceUUIDBySync(mActivity)) ? CommonBase.getPhoneNumber() : UUID.readDeviceUUIDBySync(mActivity));
        result.success(map);
    }

    private final Pattern TRACE_PATTERN = Pattern.compile("(#[0-9]+ +[\\S]+)\\.(.+ )\\((package:[\\S]+):([0-9]+)\\)");

    private Throwable createThrowable(String crashMessage, String crashStack) {
        Matcher matcher = TRACE_PATTERN.matcher(crashStack);
        List<StackTraceElement> elementList = new ArrayList<>();

        String className, methodName, fileName;
        int lineNum;
        while (matcher.find()) {
            className = matcher.group(1);
            methodName = matcher.group(2);
            fileName = matcher.group(3);
            lineNum = Integer.parseInt(matcher.group(4));
            StackTraceElement element = new StackTraceElement(className, methodName, fileName, lineNum);
            elementList.add(element);
        }
        Throwable throwable = new Throwable(crashMessage);
        StackTraceElement[] elements = new StackTraceElement[elementList.size()];
        throwable.setStackTrace(elementList.toArray(elements));
        return throwable;
    }
}