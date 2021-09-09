package com.jd.mrd.mrd_flutter_framworks;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.ContentUris;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.location.LocationManager;
import android.net.Uri;
import android.os.Build;
import android.os.Looper;
import android.provider.MediaStore;
import android.provider.Settings;
import android.text.TextUtils;

import androidx.annotation.NonNull;
import androidx.core.app.NotificationManagerCompat;

import com.alibaba.fastjson.JSON;
import com.google.gson.Gson;
import com.jd.feedback.FeedbackSDK;
import com.jd.mrd.jdhelp.base.bean.CarrierDriverBaseInfoDto;
import com.jd.mrd.jdhelp.base.dialog.MRDDialog;
import com.jd.mrd.jdhelp.base.dialog.MRDDialogFactory;
import com.jd.mrd.jdhelp.base.feedback.FeedbackUtils;
import com.jd.mrd.jdhelp.base.uploadLocation.UpLoadLocationUtils;
import com.jd.mrd.jdhelp.base.util.CommonBase;
import com.jd.mrd.jdhelp.base.util.CommonUtil;
import com.jd.mrd.jdhelp.base.util.JDLToastUtils;
import com.jd.mrd.jdhelp.base.util.JDMaUtils;
import com.jd.mrd.jdhelp.base.util.JDUpgradeUtil;
import com.jd.mrd.jdhelp.base.util.LogUtils;
import com.jd.mrd.jdhelp.base.util.TTSUtil;
import com.jd.mrd.jdhelp.base.util.UserInfoUtils;
import com.jd.mrd.jdhelp.base.util.WxShareUtils;
import com.jd.mrd.mrdAndroidlogin.util.LoginUtils;
import com.jd.mrd.mrd_flutter_framworks.bean.EventSinkBean;
import com.jd.mrd.mrd_flutter_framworks.utils.MapUtils;
import com.jd.mrd.mrdframework.core.MrdApplication;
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
import jd.wjlogin_sdk.common.WJLoginHelper;

/**
 * MrdFlutterFramworksPlugin
 */
public class MrdFlutterFramworksPlugin implements FlutterPlugin, MethodCallHandler, EventChannel.StreamHandler, ActivityAware {
    private static final String EVENT_CHANNEL = "plugins.flutter.io/mrd_flutter_framworks_event";
    //正式包要改成false
    private static final boolean isTest = false;

    private int testDevelopModeType = 0; //0 测试  1 预发  2正式
    private String testPin = "tms4f";
    private String testA2 = "AAJg2r-SAEDK7WtWA9q5QD0cCmSCx3gGWCtDrQ1ZYcBiUzI865JC7dl8NlxtII7oh0ecARKkCZcsEcxAZ7vz8FqndDMqfpAx";

    private static EventChannel.EventSink globalEventSink;
    private static EventSinkBean eventCache;
    private static MethodChannel channel;

    private static Activity mActivity;

    private final static int SYSTEM_PERMISSION_IS_CLOSE = 1;
    private final static int SYSTEM_PERMISSION_IS_OPEN = 2;

    private final static String UPLOAD_ADDRESS_OPEN = "1";
    private final static String UPLOAD_ADDRESS_CLOSE = "2";

    private static final int REQUEST_CODE_LOCATION_SETTINGS = 100;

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
                    result.success(isTest ? "" : CommonBase.getLoginName());
                    break;
                case "getAccount":
                    result.success(isTest ? testPin : CommonBase.getDriverCode() == null ? "" : CommonBase.getDriverCode());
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
                    map.put("notification", getNotificationIsOpen());
                    result.success(map);
                    break;
                }
                //gps权限是否打开
                case "getGPSPermission": {
                    Map<String, Boolean> map = new HashMap<>();
                    map.put("gps", isOPenGPS());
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
                    JDLToastUtils.show(toastContent);
                }
                result.success(true);
            } else result.notImplemented();
        } else if (methodName.startsWith("track")) {
            if (isTest) return;
            switch (methodName) {
                case "track":
                    track(call, result);
                    break;
                case "trackCustom":
                    trackCustom(call, result);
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
                    LogUtils.vWithTag(tag, msg);
                    result.success(true);
                    break;
                case "logXDebug":
                    LogUtils.dWithTag(tag, msg);
                    result.success(true);
                    break;
                case "logXInfo":
                    LogUtils.iWithTag(tag, msg);
                    result.success(true);
                    break;
                case "logXWarn":
                    LogUtils.wWithTag(tag, msg);
                    result.success(true);
                    break;
                case "logXError":
                    LogUtils.eWithTag(tag, msg);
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
                    String path = call.argument("imagePath");
                    openFeedbackPage(path, result);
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
                    if (isTest) return;
                    uploadAddress(call, result);
                    break;
                case "postCatchedException":
                    //线上环境才开启
                    if (isTest || CommonBase.getDevelopModeType() != CommonBase.environment_online)
                        return;
                    String crashMessage = call.argument("crash_message");
                    String crashDetail = call.argument("crash_detail");
                    Map<String, String> map = new HashMap<>();
                    JdCrashReport.postFlutterException(createThrowable(crashMessage, crashDetail), "individual_driver_module", CommonUtil.getAppVersionName(mActivity), map);
                    break;
                case "requestPermission":
                    if (isTest) return;
                    requestPermission(result);
                    break;
                case "shareToOtherApp":
                    //分享
                    //获取参数
                    String image = call.argument("imagePath");
                    Intent intent = new Intent(Intent.ACTION_SEND);
                    intent.setType("image/png");
                    intent.putExtra(Intent.EXTRA_STREAM, getMediaUriFromPath(mActivity, image == null ? "" : image));
                    mActivity.startActivity(Intent.createChooser(intent, "分享图片"));
                    result.success(true);
                    break;
                case "restartApp":
                    Intent i = mActivity.getPackageManager().getLaunchIntentForPackage(mActivity.getPackageName());
                    if (i == null) {
                        result.success(false);
                    } else {
                        i.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP);
                        mActivity.startActivity(i);
                        System.exit(0);
                        result.success(true);
                    }
                    break;
                //获取是否是否开启推送声音
                case "spGetOpenPushVoice":
                    Map<String, Integer> m = new HashMap<>();
                    m.put("isOpenPushVoice", CommonBase.isOpenPushVoice() ? SYSTEM_PERMISSION_IS_OPEN : SYSTEM_PERMISSION_IS_CLOSE);
                    result.success(m);
                    break;
                //设置是否开启推送声音
                case "spSetOpenPushVoice":
                    int isOpenPushVoice = call.argument("isOpenPushVoice");
                    CommonBase.setOpenPushVoice(isOpenPushVoice == SYSTEM_PERMISSION_IS_OPEN);
                    result.success(true);
                    break;
                //分享网页
                case "weChatShareWebpageUrl":
                    HashMap<String, Object> arguments = call.arguments();
                    String webpageUrl = (String) arguments.get("webpageUrl");
                    String title = (String) arguments.get("title");
                    String description = (String) arguments.get("description");
                    String scene = (String) arguments.get("scene");
                    WxShareUtils.shareWeb(webpageUrl, title, description, Integer.parseInt(scene != null ? scene : "0"));
                    result.success(true);
                    break;
                //分享网页
                case "jumpGPSSetting":
                    jumpGPSSetting();
                    result.success(true);
                    break;
                default:
                    result.notImplemented();
                    break;
            }
        }

    }

    /***
     * 将指定路径的图片转uri
     * @param context
     * @param path ，指定图片(或文件)的路径
     * @return
     */
    private Uri getMediaUriFromPath(Context context, String path) {
        Uri mediaUri = MediaStore.Images.Media.EXTERNAL_CONTENT_URI;
        Cursor cursor = context.getContentResolver().query(mediaUri,
                null,
                MediaStore.Images.Media.DISPLAY_NAME + "= ?",
                new String[]{path.substring(path.lastIndexOf("/") + 1)},
                null);

        Uri uri = null;
        if (cursor == null) {
            return null;
        }
        if (cursor.moveToFirst()) {
            uri = ContentUris.withAppendedId(mediaUri,
                    cursor.getLong(cursor.getColumnIndex(MediaStore.Images.Media._ID)));
        }
        cursor.close();
        return uri;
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

    //自定义事件埋点
    private void trackCustom(MethodCall call, Result result) {
        try {
            HashMap<String, String> arguments = call.arguments();
            if (arguments.containsKey("track_event_key")) {
                String track_event_key = arguments.get("track_event_key");
                arguments.remove("track_event_key");
                JDMaUtils.customEventBuryPoint(track_event_key, arguments);
            }
        } catch (Exception e) {
            e.printStackTrace();
            result.success(false);
            return;
        }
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
            JDLToastUtils.show("手机系统暂无不支持打开此文件");
        } finally {
            result.success(true);
        }
    }

    public void openOSSettingPage(Result result) {
        try {
            Intent intent = new Intent().setAction("android.settings.APPLICATION_DETAILS_SETTINGS").setData(Uri.fromParts("package", mActivity.getPackageName(), null));
            mActivity.startActivity(intent);
        } catch (Exception e) {
            JDLToastUtils.show("打开系统界面失败");
        } finally {
            result.success(true);
        }
    }

    //相机权限是否打开
    private int getCameraPermissionIsOpen() {
        return AndPermission.hasPermissions(mActivity, Permission.CAMERA) ? SYSTEM_PERMISSION_IS_OPEN : SYSTEM_PERMISSION_IS_CLOSE;
    }

    //定位权限是否打开
    private int getLocationPermissionIsOpen() {
        return AndPermission.hasPermissions(mActivity, Permission.Group.LOCATION) ? SYSTEM_PERMISSION_IS_OPEN : SYSTEM_PERMISSION_IS_CLOSE;
    }

    //读写权限是否开启
    private int getWriteReadPermissionIsOpen() {
        return AndPermission.hasPermissions(mActivity, Permission.Group.STORAGE) ? SYSTEM_PERMISSION_IS_OPEN : SYSTEM_PERMISSION_IS_CLOSE;
    }

    //读取手机状态是否开启
    private int getReadPhoneStateIsOpen() {
        return AndPermission.hasPermissions(mActivity, Permission.READ_PHONE_STATE) ? SYSTEM_PERMISSION_IS_OPEN : SYSTEM_PERMISSION_IS_CLOSE;
    }

    //获取是否开启消息通知   该方法中已经对API19以下，API19-24，API24以上，这三种情况做了判断。直接使用其返回值即可。
    private int getNotificationIsOpen() {
        try {
            if (NotificationManagerCompat.from(mActivity).areNotificationsEnabled()) {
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

    private static MRDDialog requestPermissionDialog;
    private static MRDDialog grantDialog;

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
            if (AndPermission.hasPermissions(mActivity, Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION)) {
                mLocationManager.requestSingleFreshLocation(null, tencentLocationListener, Looper.getMainLooper());
                return;
            }
            //如果dialog还在显示，就不再重复显示
            if (requestPermissionDialog != null && requestPermissionDialog.isShowing()) {
                return;
            }
            requestPermissionDialog = MRDDialogFactory.getInstance().createJdDialogWithStyle1(
                    mActivity,
                    "",
                    "京驿想访问您的定位权限，为您推荐附近合适的货源以及在任务执行过程中校验必要的在途节点",
                    "",
                    "我知道了");
            requestPermissionDialog.setOnRightButtonClickListener(v -> {
                requestPermissionDialog.dismiss();
                AndPermission.with(mActivity)
                        .runtime()
                        .permission(Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION)
                        .onGranted(p1 -> mLocationManager.requestSingleFreshLocation(null, tencentLocationListener, Looper.getMainLooper()))
                        .onDenied(p1 -> {
                            // 判断用户是不是不再显示权限弹窗了，若不再显示的话进入权限设置页
                            if (AndPermission.hasAlwaysDeniedPermission(mActivity, Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION)) {
                                // 打开权限设置页
                                //如果dialog还在显示，就不再重复显示
                                if (grantDialog != null && grantDialog.isShowing()) {
                                    return;
                                }
                                grantDialog = MRDDialogFactory.getInstance().createJdDialogWithStyle1(
                                        mActivity,
                                        "",
                                        "请前往设置页面打开定位，不然会对执行任务有影响哦~",
                                        "",
                                        "我知道了");
                                grantDialog.setOnRightButtonClickListener(v1 -> {
                                    grantDialog.dismiss();
                                    try {
                                        Intent intent = new Intent().setAction("android.settings.APPLICATION_DETAILS_SETTINGS").setData(Uri.fromParts("package", mActivity.getPackageName(), null));
                                        mActivity.startActivity(intent);
                                    } catch (Exception e) {
                                        JDLToastUtils.show("打开系统界面失败");
                                    }
                                });
                                //解决 Unable to add window -- token android.os.BinderProxy@a879c03 is not valid; is your activity running?
                                if (!mActivity.isFinishing()) {
                                    grantDialog.show();
                                }
                            }
                            hashMap.put("code", 0);
                            result.success(hashMap);
                        })
                        .start();
            });
            //解决 Unable to add window -- token android.os.BinderProxy@a879c03 is not valid; is your activity running?
            if (!mActivity.isFinishing()) {
                requestPermissionDialog.show();
            }
        } else {
            mLocationManager.requestSingleFreshLocation(null, tencentLocationListener, Looper.getMainLooper());
        }
    }

    //获取权限
    private void requestPermission(Result result) {
        if (CommonBase.isFirstRequestPermission() && (!AndPermission.hasPermissions(mActivity, Permission.Group.STORAGE,
                Permission.Group.LOCATION) || !AndPermission.hasPermissions(mActivity, Permission.READ_PHONE_STATE))) {
            final MRDDialog dialog = MRDDialogFactory.getInstance().createJdDialogWithStyle1(
                    mActivity,
                    "京驿货车APP想要访问您的一些权限，为您提供更好的体验服务",
                    "1.京驿想访问您的存储权限，帮助您在司机认证、意见反馈、任务执行、结算绑卡时完成所需证明材料上传；\n" +
                            "2.京驿想访问您的定位权限，为您推荐附近合适的货源以及在任务执行过程中校验必要的在途节点；\n" +
                            "3.京驿想访问您的设备信息，以便完成安全风控、进行统计和服务推送。\n",
                    "",
                    "我知道了");
            dialog.setOnRightButtonClickListener(v -> {
                dialog.dismiss();
                AndPermission.with(mActivity)
                        .runtime()
                        .permission(Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION,
                                Permission.WRITE_EXTERNAL_STORAGE, Permission.READ_EXTERNAL_STORAGE, Permission.READ_PHONE_STATE)
                        .onGranted(p1 -> {
                            if (p1.contains(Permission.ACCESS_FINE_LOCATION) && p1.contains(Permission.ACCESS_COARSE_LOCATION)) {
                                AndPermission.with(mActivity)
                                        .runtime()
                                        .permission(Permission.ACCESS_BACKGROUND_LOCATION)
                                        .onGranted(p3 -> result.success(true))
                                        .onDenied(p3 -> result.success(true))
                                        .start();
                            } else {
                                result.success(true);
                            }
                        })
                        .onDenied(p1 -> result.success(true))
                        .start();
            });
            //解决 Unable to add window -- token android.os.BinderProxy@a879c03 is not valid; is your activity running?
            if (!mActivity.isFinishing()) {
                dialog.show();
            }
            CommonBase.setFirstRequestPermission();
        }
    }


    private void openFeedbackPage(String imagePath, Result result) {
        ArrayList<String> list = new ArrayList<>();
        if (TextUtils.isEmpty(imagePath)) {
            list = null;
        } else {
            list.add(imagePath);
        }
        FeedbackSDK.launch(mActivity, list);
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

    /**
     * 判断GPS是否开启，GPS或者AGPS开启一个就认为是开启的
     *
     * @return true 表示开启
     */
    public static boolean isOPenGPS() {
        LocationManager locationManager
                = (LocationManager) mActivity.getSystemService(Context.LOCATION_SERVICE);
        // 通过GPS卫星定位，定位级别可以精确到街（通过24颗卫星定位，在室外和空旷的地方定位准确、速度快）
        boolean gps = locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER);
        // 通过WLAN或移动网络(3G/2G)确定的位置（也称作AGPS，辅助GPS定位。主要用于在室内或遮盖物（建筑群或茂密的深林等）密集的地方定位）
        boolean network = locationManager.isProviderEnabled(LocationManager.NETWORK_PROVIDER);
        return gps || network;
    }

    /**
     * 强制帮用户打开GPS
     */
    public static void openGPS() {
        Intent GPSIntent = new Intent();
        GPSIntent.setClassName("com.android.settings",
                "com.android.settings.widget.SettingsAppWidgetProvider");
        GPSIntent.addCategory("android.intent.category.ALTERNATIVE");
        GPSIntent.setData(Uri.parse("custom:3"));
        try {
            PendingIntent.getBroadcast(mActivity, 0, GPSIntent, 0).send();
        } catch (PendingIntent.CanceledException e) {
            e.printStackTrace();
        }
    }

    //跳转定位设置页面
    public static void jumpGPSSetting() {
        //跳转到设置页面让用户自己手动开启
        Intent locationIntent = new Intent(Settings.ACTION_LOCATION_SOURCE_SETTINGS);
        mActivity.startActivityForResult(locationIntent, REQUEST_CODE_LOCATION_SETTINGS);
    }

}