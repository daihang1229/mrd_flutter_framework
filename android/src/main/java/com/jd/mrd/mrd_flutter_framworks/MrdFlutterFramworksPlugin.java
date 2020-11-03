package com.jd.mrd.mrd_flutter_framworks;

import android.Manifest;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.hardware.Camera;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.widget.Toast;

import androidx.annotation.NonNull;
import androidx.core.app.ActivityCompat;
import androidx.core.app.NotificationManagerCompat;
import androidx.core.content.ContextCompat;

import com.alibaba.fastjson.JSON;
import com.google.gson.Gson;
import com.jd.feedback.FeedbackActivity;
import com.jd.feedback.FeedbackSDK;
import com.jd.mrd.jdhelp.base.bean.CarrierDriverBaseInfoDto;
import com.jd.mrd.jdhelp.base.uploadLocation.UpLoadLocationUtils;
import com.jd.mrd.jdhelp.base.util.BaseConstants;
import com.jd.mrd.jdhelp.base.util.CommonBase;
import com.jd.mrd.jdhelp.base.util.CommonUtil;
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
import com.jingdong.jdma.JDMaInterface;
import com.jingdong.jdma.minterface.ClickInterfaceParam;
import com.jingdong.jdma.minterface.MaInitCommonInfo;
import com.jingdong.jdma.minterface.PvInterfaceParam;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentLocationListener;
import com.tencent.map.geolocation.TencentLocationManager;
import com.tencent.map.geolocation.TencentLocationRequest;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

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

/**
 * MrdFlutterFramworksPlugin
 */
public class MrdFlutterFramworksPlugin implements FlutterPlugin, MethodCallHandler, EventChannel.StreamHandler, ActivityAware {
    private static final String TAG = "MrdFlutterFramworksPlugin";
    private static final String EVENT_CHANNEL = "plugins.flutter.io/mrd_flutter_framworks_event";
    //正式包要改成false
    private static final boolean isTest = false;

    private int testDevelopModeType = 0; //0 测试  1 预发  2正式
    private String testPin = "fengtengxiao";
    private String testA2 = "AAJdQo4JAEAJPq4iS5S0dwn2Ud3zENgAxiSMNY4rIzV3VFp3DKDSHlCz9k5JknlxUOx2l2ruvXAAGDhDpHIgErcxoa-W4B5O";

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

    //读写权限
    private static String[] PERMISSIONS_STORAGE = {Manifest.permission.READ_EXTERNAL_STORAGE, Manifest.permission.WRITE_EXTERNAL_STORAGE};
    //是否是第一次弹出提示申请定位权限框
    private static boolean IS_FIRST_HINT_LOCATION_DIALOG = true;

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
        IS_FIRST_HINT_LOCATION_DIALOG = true;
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
            if (methodName.equals("getDevelopModeType")) {
                result.success(isTest ? testDevelopModeType : CommonBase.getDevelopModeType());
            } else if (methodName.equals("getPin")) {
                String pin;
                if (isTest) {
                    pin = testPin;
                } else {
                    pin = LoginUtils.getHelper(mActivity.getApplication()).getPin();
                }
                result.success(pin);
            } else if (methodName.equals("getVirtualPin")) {
                result.success("$12323$");
            } else if (methodName.equals("getA2")) {
                String a2;
                if (isTest) {
                    a2 = testA2;
                } else {
                    a2 = LoginUtils.getHelper(mActivity.getApplication()).getA2();
                }
                result.success(a2);
            } else if (methodName.equals("getLoginName")) {
                result.success(CommonBase.getLoginName());
            } else if (methodName.equals("getAccount")) {
                if (isTest) {
                    result.success(testPin);
                } else {
                    result.success(CommonBase.getDriverCode() == null ? "" : CommonBase.getDriverCode());
                }
            } else if (methodName.equals("getLocationInfo")) {
                requestLocation(call, result);
            } else if (methodName.equals("getUserName")) {
                String account;
                if (isTest) {
                    account = testPin;
                } else {
                    account = LoginUtils.getHelper(mActivity.getApplication()).getUserAccount();
                }
                result.success(account);
            } else if (methodName.equals("getPhoneType")) {
                result.success(android.os.Build.MODEL);
            } else if (methodName.equals("getpersoninfo")) {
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
                } else {
                    CarrierDriverBaseInfoDto dto = CommonBase.getLoginInfo();
                    if (dto != null) {
                        map.put("carrierCode", dto.carrierCode);
                        if (dto.carrierType != null) {
                            map.put("carrierType", dto.carrierType.toString());
                        } else {
                            map.put("carrierType", "");
                        }
                        map.put("personalName", dto.personalName);
                        map.put("personalIdCard", dto.personalIdCard);
                        map.put("personalMobile", dto.personalMobile);
                        map.put("vehicleNumber", dto.vehicleNumber);
                        map.put("vehicleNumberClear", dto.vehicleNumberClear);
                        map.put("headImg", dto.headImg);
                        if (dto.verifyStatus != null) {
                            map.put("verifyStatus", dto.verifyStatus);
                        } else {
                            map.put("verifyStatus", -1);
                        }
                        if (dto.dataSource != null) {
                            map.put("dataSource", dto.dataSource);
                        } else {
                            map.put("dataSource", -1);
                        }
                        if (dto.bankStatus != null) {
                            map.put("bankStatus", dto.bankStatus);
                        } else {
                            map.put("bankStatus", -1);
                        }
                        map.put("personalRealName", dto.personalRealName);
                        map.put("personalRealMobile", dto.personalRealMobile);
                        map.put("phoneNumber", dto.phoneNumber);
                    }
                }
                result.success(map);
            } else if (methodName.equals("getOSPrivacySetting")) {
                Map<String, Integer> map = new HashMap<>();
                map.put("location", getLocationJurisdictionIsOpen());
                map.put("camera", getCameraJurisdictionIsOpen());
                map.put("photo", getGalleryJurisdictionIsOpen());
                map.put("notification", getNotificationIsOpen(mActivity));
                result.success(map);
            } else if (methodName.equals("getInstalledMap")) {
                Map<String, Boolean> map = new HashMap<>();
                map.put("baidu", MapUtils.checkBaiDuMapIsInstalled(mActivity));
                map.put("gaode", MapUtils.checkGaoDeMapIsInstalled(mActivity));
                map.put("tencent", MapUtils.checkTencentMapIsInstalled(mActivity));
                result.success(map);
            } else if (methodName.equals("getDeviceInfo")) {
                getDeviceInfo(result);
            } else if (methodName.equals("getFeedbackCount")) {
                getFeedbackStatistics(result);
            } else {
                result.notImplemented();
            }
        } else if (methodName.startsWith("show")) {
            if (methodName.equals("showToast")) {
                String toastContent = call.argument("toastContent");
                Toast.makeText(mActivity, toastContent, Toast.LENGTH_SHORT).show();
                result.success(true);
            } else result.notImplemented();
        } else if (methodName.startsWith("track")) {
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
        } else {//不常用的放最后
            switch (methodName) {
                case "router":
                    router(call, result);
                    break;
                case "logout":
                    logout(call, result);
                    break;
                case "openFeedback":
//                openFeedback(result);
                    openFeedbackPage(result);
                    break;
                case "checkAppVersions":
                    JDUpgradeUtil.checkUpdate(mActivity);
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
            HashMap<String, Object> arguments = call.arguments();
            String page_name = (String) arguments.get("page_name");

            MaInitCommonInfo maInitCommonInfo = new MaInitCommonInfo();
            maInitCommonInfo.site_id = BaseConstants.EASY_ANALYTICS_SITE_ID;
            maInitCommonInfo.app_device = BaseConstants.EASY_ANALYTICS_APP_DEVICE;
            maInitCommonInfo.appv = CommonUtil.getAppVersion(MrdApplication.getInstance());
            maInitCommonInfo.channel = BaseConstants.EASY_ANALYTICS_CHANNEL;
            maInitCommonInfo.guid = CommonUtil.getRsn();
            PvInterfaceParam pvInterfaceParam = new PvInterfaceParam();
            pvInterfaceParam.page_id = page_name;
            pvInterfaceParam.page_name = page_name;
            pvInterfaceParam.pin = LoginUtils.getHelper(mActivity.getApplication()).getPin();
            JDMaInterface.sendPvData(MrdApplication.getInstance(), maInitCommonInfo, pvInterfaceParam);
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

            MaInitCommonInfo maInitCommonInfo = new MaInitCommonInfo();
            maInitCommonInfo.site_id = BaseConstants.EASY_ANALYTICS_SITE_ID;
            maInitCommonInfo.app_device = BaseConstants.EASY_ANALYTICS_APP_DEVICE;
            maInitCommonInfo.appv = CommonUtil.getAppVersion(MrdApplication.getInstance());
            maInitCommonInfo.channel = BaseConstants.EASY_ANALYTICS_CHANNEL;
            maInitCommonInfo.guid = CommonUtil.getRsn();
            ClickInterfaceParam clickInterfaceParam = new ClickInterfaceParam();
            clickInterfaceParam.event_id = track_event_key;
            clickInterfaceParam.pin = LoginUtils.getHelper(mActivity.getApplication()).getPin();
            JDMaInterface.sendClickData(MrdApplication.getInstance(), maInitCommonInfo, clickInterfaceParam);
        } catch (Exception e) {
            e.printStackTrace();
            result.success(false);
            return;
        }
        result.success(true);
    }

    private void openFeedback(Result result) {
        String pin = LoginUtils.getHelper(MrdApplication.getInstance()).getPin();
        Intent intent = new Intent();
        PassportLoginFeedbackBean passportLoginFeedbackBean = new PassportLoginFeedbackBean("8167", pin, LoginUtils.getHelper(MrdApplication.getInstance()).getA2(), pin);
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
            Iterator<Map.Entry<String, Object>> iter = arguments.entrySet().iterator();
            while (iter.hasNext()) {
                Map.Entry<String, Object> entry = iter.next();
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
                                if (value != null && ((List<?>) value).size() > 0) {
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
            Toast.makeText(mActivity, "手机系统暂无不支持打开此文件", Toast.LENGTH_SHORT).show();
        } finally {
            result.success(true);
        }
    }

    public void openOSSettingPage(Result result) {
        try {
            Intent intent = new Intent().setAction("android.settings.APPLICATION_DETAILS_SETTINGS").setData(Uri.fromParts("package", mActivity.getPackageName(), null));
            mActivity.startActivity(intent);
        } catch (Exception e) {
            Toast.makeText(mActivity, "打开系统界面失败", Toast.LENGTH_SHORT).show();
        } finally {
            result.success(true);
        }
    }

    private int getCameraJurisdictionIsOpen() {
        if (android.os.Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            PackageManager packageManager = mActivity.getPackageManager();
            int permission = packageManager.checkPermission("android.permission.CAMERA", mActivity.getPackageName());
            if (PackageManager.PERMISSION_GRANTED == permission) {
                return SYSTEM_PERMISSION_IS_OPEN;
            } else {
                return SYSTEM_PERMISSION_IS_CLOSE;
            }
        } else {
            Camera mCamera = null;
            try {
                mCamera = Camera.open();
                Camera.Parameters mParameters = mCamera.getParameters(); //针对魅族手机
                mCamera.setParameters(mParameters);
            } catch (Exception e) {
                e.printStackTrace();
                return SYSTEM_PERMISSION_IS_CLOSE;
            } finally {
                if (mCamera != null) {
                    mCamera.release();
                }
            }
        }
        return SYSTEM_PERMISSION_IS_OPEN;
    }

    //0 询问 1 未开启 2已打开
    private int getLocationJurisdictionIsOpen() {
        if (ContextCompat.checkSelfPermission(mActivity, Manifest.permission.ACCESS_FINE_LOCATION) != PackageManager.PERMISSION_GRANTED || ActivityCompat.checkSelfPermission(mActivity,
                Manifest.permission.ACCESS_COARSE_LOCATION) != PackageManager.PERMISSION_GRANTED) {
            return SYSTEM_PERMISSION_IS_CLOSE;
        }
        return SYSTEM_PERMISSION_IS_OPEN;
    }

    private int getGalleryJurisdictionIsOpen() {
        if (Build.VERSION.SDK_INT > Build.VERSION_CODES.LOLLIPOP) {
            if (ActivityCompat.checkSelfPermission(mActivity, Manifest.permission.WRITE_EXTERNAL_STORAGE) != PackageManager.PERMISSION_GRANTED) {
                return SYSTEM_PERMISSION_IS_CLOSE;
            }
        }
        return SYSTEM_PERMISSION_IS_OPEN;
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
    }

    /**
     * 返回坐标系名称
     */
    public static String toString(int coordinateType) {
        if (coordinateType == TencentLocationManager.COORDINATE_TYPE_GCJ02) {
            return "国测局坐标(火星坐标)";
        } else if (coordinateType == TencentLocationManager.COORDINATE_TYPE_WGS84) {
            return "WGS84坐标(GPS坐标, 地球坐标)";
        } else {
            return "非法坐标";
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

//    //获取定位-单次定位
//    private void requestLocation(MethodCall call, Result result) {
//        new LocationUtils(mActivity).setShowLoading(false).location(new TencentLocationUtils.MyLocationInter() {
//            @Override
//            public void locationSuccess(TencentLocation tencentLocation) {
//                tencentLocationResult(call, result, tencentLocation);
//            }
//
//            @Override
//            public void locationError() {
//                tencentLocationResult(call, result, null);
//            }
//        });
//    }
//
//    public void tencentLocationResult(MethodCall call, Result result, TencentLocation tencentLocation) {
//        final HashMap<String, Object> hashMap = new HashMap<>();
//        if (tencentLocation != null) {
//            JDLog.d("location", tencentLocation.toString());
//            if (tencentLocation.getPoiList().size() > 0) {
//                TencentPoi tencentPoi = tencentLocation.getPoiList().get(0);
//                double latitude = tencentPoi.getLatitude();
//                double longitude = tencentPoi.getLongitude();
//                // 定位成功
//                if (latitude == 0 || longitude == 0) {
//                    hashMap.put("code", 0);
//                } else {
//                    hashMap.put("code", 1);
//                    hashMap.put("lat", latitude);
//                    hashMap.put("lng", longitude);
//                    hashMap.put("address", tencentPoi.getAddress());
//                }
//            } else {
//                hashMap.put("code", 0);
//            }
//        } else {
//            hashMap.put("code", 0);
//        }
//        result.success(hashMap);
//    }


    //获取定位--连续定位
    public static void requestLocation(MethodCall call, Result result) {
        if (isTest) {
            HashMap<String, Object> hashMap = new HashMap<>();
            hashMap.put("code", 1);
            hashMap.put("lat", 39.90);
            hashMap.put("lng", 116.38);
            hashMap.put("address", "北京天安门");
            result.success(hashMap);
            return;
        }
        HashMap<String, Object> arguments = call.arguments();
        if (arguments != null && arguments.size() > 0 && arguments.containsKey("openDialog")) {
            IS_FIRST_HINT_LOCATION_DIALOG = (boolean) arguments.get("openDialog");
        }
        TencentLocationManager mLocationManager = TencentLocationManager.getInstance(MrdApplication.getInstance().getApplicationContext());
        // 设置坐标系为 gcj-02, 缺省坐标为 gcj-02, 所以通常不必进行如下调用
        mLocationManager.setCoordinateType(TencentLocationManager.COORDINATE_TYPE_GCJ02);
        mLocationManager.triggerCodeGuarder(true);

        // 创建定位请求
        TencentLocationRequest request = TencentLocationRequest
                .create()
                .setAllowGPS(true)
                .setRequestLevel(TencentLocationRequest.REQUEST_LEVEL_NAME)
                .setInterval(TimeUnit.SECONDS.toMillis(1000)); // 设置定位周期, 建议值为 1s-20s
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
        if (IS_FIRST_HINT_LOCATION_DIALOG) {
            IS_FIRST_HINT_LOCATION_DIALOG = false;
            JDPermissionRequest.getInstance().setActivity(mActivity).setPermissions(JDPermissionInfos.PERMISSIONS_LOCATION)
                    .setDeniedAction(o -> {
                        ToastUtil.text(mActivity, "请打开定位，不然会对执行任务有影响哦~", Toast.LENGTH_SHORT);
                        hashMap.put("code", 0);
                        result.success(hashMap);
                    })
                    .setGrantedAction(o -> {
                        mLocationManager.requestLocationUpdates(request, tencentLocationListener);
                    }).start();
        } else {
            mLocationManager.requestLocationUpdates(request, tencentLocationListener);
        }
    }


    private void openFeedbackPage(Result result) {
        mActivity.startActivity(new Intent(mActivity, FeedbackActivity.class));
        result.success(true);
    }

    private void getFeedbackStatistics(Result result) {
        if (isTest) {
            Map<String, Object> mapResult = new HashMap<>();
            mapResult.put("code", 1);
            mapResult.put("unreadReplyCount", "0");
            result.success(mapResult);
            return;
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
        map.put("deviceId", TextUtils.isEmpty(CommonBase.getRsn()) ? CommonBase.getPhoneNumber() : CommonBase.getRsn());
        result.success(map);
    }
}
