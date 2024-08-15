package com.jd.mrd.mrd_flutter_framworks;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.ContentUris;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.provider.MediaStore;
import android.provider.Settings;
import android.text.TextUtils;
import android.widget.Toast;

import androidx.annotation.NonNull;
import androidx.core.app.NotificationManagerCompat;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;

import com.alibaba.fastjson.JSON;
import com.google.gson.Gson;
import com.hdgq.locationlib.LocationOpenApi;
import com.hdgq.locationlib.entity.ShippingNoteInfo;
import com.hdgq.locationlib.listener.OnResultListener;
import com.hdgq.locationlib.listener.OnSendResultListener;
import com.jd.feedback.FeedbackSDK;
import com.jd.mrd.jdhelp.base.bean.CarrierDriverBaseInfoDto;
import com.jd.mrd.jdhelp.base.dialog.MRDDialog;
import com.jd.mrd.jdhelp.base.dialog.MRDDialogFactory;
import com.jd.mrd.jdhelp.base.login.util.LoginUtils;
import com.jd.mrd.jdhelp.base.manager.UploadLocationManager;
import com.jd.mrd.jdhelp.base.util.BaseConstants;
import com.jd.lib.mediamaker.picker.MediaPicker;
import com.jd.lib.mediamaker.picker.entity.LocalMedia;
import com.jd.lib.mediamaker.pub.Constants;
import com.jd.lib.mediamaker.pub.MmType;
import com.jd.lib.mediamaker.pub.Size;
import com.jd.mrd.jdhelp.base.util.CommonBase;
import com.jd.mrd.jdhelp.base.util.CommonUtil;
import com.jd.mrd.jdhelp.base.util.JDLToastUtils;
import com.jd.mrd.jdhelp.base.util.JDMaUtils;
import com.jd.mrd.jdhelp.base.util.JDUpgradeUtil;
import com.jd.mrd.jdhelp.base.util.LogUtils;
import com.jd.mrd.jdhelp.base.util.TTSUtil;
import com.jd.mrd.jdhelp.base.util.UUIDUtil;
import com.jd.mrd.jdhelp.base.util.UserInfoUtils;
import com.jd.mrd.jdhelp.base.util.WxShareUtils;
import com.jd.mrd.jdhelp.base.util.feedback.FeedbackUtils;
import com.jd.mrd.jdhelp.lib.keepalive.activity.AutoStartGuideActivity;
import com.jd.mrd.jdhelp.lib.keepalive.activity.BgLocationGuideActivity;
import com.jd.mrd.jdhelp.lib.keepalive.manaager.AutoStartManager;
import com.jd.mrd.jdhelp.lib.keepalive.manaager.DormantManager;
import com.jd.mrd.jdhelp.lib.keepalive.manaager.SysBatteryOptimizeManager;
import com.jd.mrd.jdhelp.lib.keepalive.utils.DevicesUtils;
import com.jd.mrd.location.JDLocation;
import com.jd.mrd.location.JdLocationListener;
import com.jd.mrd.mrd_flutter_framworks.bean.EventSinkBean;
import com.jd.mrd.mrd_flutter_framworks.utils.MapUtils;
import com.jd.mrd.mrd_flutter_framworks.view.MapMarkerViewFactory;
import com.jd.mrd.mrdframework.core.MrdApplication;
import com.jd.sentry.Sentry;
import com.jingdong.jdma.JDMA;
import com.jingdong.jdma.minterface.ClickInterfaceParam;
import com.jingdong.jdma.minterface.PvInterfaceParam;
import com.jingdong.app.mall.bundle.mobileConfig.JDMobileConfig;
import com.jingdong.lib.userAnalysis.UserAnalysis;
import com.jingdong.sdk.jdcrashreport.JdCrashReport;
import com.jingdong.sdk.uuid.UUID;
import com.jpat.facediscern.FaceVerifyPage;
import com.jpat.facediscern.test.LoadAccessTokenApi;
import com.tencent.lbssearch.HttpResponseListener;
import com.tencent.lbssearch.TencentSearch;
import com.tencent.lbssearch.httpresponse.BaseObject;
import com.tencent.lbssearch.object.param.Geo2AddressParam;
import com.tencent.lbssearch.object.result.Geo2AddressResultObject;
import com.tencent.mm.opensdk.modelbiz.WXLaunchMiniProgram;
import com.tencent.mm.opensdk.openapi.IWXAPI;
import com.tencent.mm.opensdk.openapi.WXAPIFactory;
import com.tencent.tencentmap.mapsdk.maps.model.LatLng;
import com.yanzhenjie.permission.AndPermission;
import com.yanzhenjie.permission.runtime.Permission;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.Objects;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.EventChannel;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.plugin.common.PluginRegistry.Registrar;
import io.flutter.plugin.common.PluginRegistry;
import jd.wjlogin_sdk.common.WJLoginHelper;

/**
 * MrdFlutterFramworksPlugin
 */
public class MrdFlutterFramworksPlugin implements FlutterPlugin, MethodCallHandler, EventChannel.StreamHandler, ActivityAware,
        PluginRegistry.ActivityResultListener {
    private static final String TAG = "MrdFlutterFramworksPlugin";
    private static final String EVENT_CHANNEL = "plugins.flutter.io/mrd_flutter_framworks_event";
    //正式包要改成false
    private static final boolean isTest = false;

    private int testDevelopModeType = 0; //0 测试  1 预发  2正式
    private String testPin = "tms4f";
    private String testA2 = "AAJhzqw3AEAWBhEY5lEPEUyYJt3Yt2k1wxPMBmANo-lyb26FT7Alpaiplz4R7sLp94aUWJgXYtybL-Hh3IU-SvioR3qC0KF8";//tms4f
//    private String testA2 = "AAJh3SLaAEBiglO5flpmTVxC8HI1NCcuVJTAoheyE1ePvCdYOI5hOuBwgPb5GMkUMThoRDFY5dRse-ttRfU5fAPRvQ7ynjl1";//faping

    private static EventChannel.EventSink globalEventSink;
    private static EventSinkBean eventCache;
    private static MethodChannel channel;

    private static Activity mActivity;

    private final static int SYSTEM_PERMISSION_IS_CLOSE = 1;
    private final static int SYSTEM_PERMISSION_IS_OPEN = 2;

    private final static String UPLOAD_ADDRESS_OPEN = "1";
    private final static String UPLOAD_ADDRESS_CLOSE = "2";

    private static final int REQUEST_CODE_LOCATION_SETTINGS = 100;

    //GPS坐标系
    public static final int COORDINATE_TYPE_WGS84 = 0;
    //火星坐标系
    public static final int COORDINATE_TYPE_GCJ02 = 1;
    //获取定位地址
    public static final int COORDINATE_TYPE_ADDRESS = 2;

    private FlutterPluginBinding flutterPluginBinding;

    /**
     * 安全码-天津通联
     */
    private static final String appSecurityTianjin = "a760684998994b94a32e52dd50d4bbe2a773cc5bf9794e418e7b3526ccbc9e8cGbDGKRlfUdIXXeY6";
    /**
     * 发送码-天津通联
     */
    private static final String enterpriseSenderCodeTianjin = "12sCG6r4iM1U3pUjA3E0";
    /**
     * 安全码-宿迁通联
     */
    private static final String appSecuritySuqian = "1f4c2fc8229e43619904984a67ac67f31f4c2fc8229e43619904984a67ac67f3";

    /**
     * 发送码-宿迁通联
     */
    private static final String enterpriseSenderCodeSuqian = "32104";

    private ActivityPluginBinding mActivityPluginBinding;
    private Result mediaResult;

    /**
     * Plugin registration.
     */
    public static void registerWith(Registrar registrar) {
        mActivity = registrar.activity();
        //platView
        registrar.platformViewRegistry().registerViewFactory("mrd_anchor_points_map", new MapMarkerViewFactory(mActivity));

        MrdFlutterFramworksPlugin mrdFlutterFramworksPlugin = new MrdFlutterFramworksPlugin();
        channel = new MethodChannel(registrar.messenger(), "mrd_flutter_framworks");
        channel.setMethodCallHandler(mrdFlutterFramworksPlugin);

        new EventChannel(registrar.messenger(), EVENT_CHANNEL).setStreamHandler(mrdFlutterFramworksPlugin);
    }

    /// FlutterPlugin 的两个 方法
    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding binding) {
        flutterPluginBinding = binding;
        MrdFlutterFramworksPlugin mrdFlutterFramworksPlugin = new MrdFlutterFramworksPlugin();
        channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), "mrd_flutter_framworks");
        channel.setMethodCallHandler(this);

        new EventChannel(flutterPluginBinding.getBinaryMessenger(), EVENT_CHANNEL).setStreamHandler(mrdFlutterFramworksPlugin);
    }

    ///activity 生命周期
    @Override
    public void onAttachedToActivity(ActivityPluginBinding activityPluginBinding) {
        mActivity = activityPluginBinding.getActivity();
        mActivityPluginBinding = activityPluginBinding;
        mActivityPluginBinding.addActivityResultListener(this);
        //platView
        flutterPluginBinding.getPlatformViewRegistry().registerViewFactory("mrd_anchor_points_map",
                new MapMarkerViewFactory(mActivity));
    }

    @Override
    public void onDetachedFromActivityForConfigChanges() {
    }

    @Override
    public void onReattachedToActivityForConfigChanges(ActivityPluginBinding activityPluginBinding) {
    }

    @Override
    public void onDetachedFromActivity() {
        mActivity = null;
        mActivityPluginBinding.removeActivityResultListener(this);
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    }

    @Override
    public void onMethodCall(MethodCall call, Result result) {
        if (result == null) {
            return;
        }
        String methodName = call.method;

        //logX相关
        if (methodName.startsWith("logX")) {
            String tag = call.argument("tag");
            String msg = call.argument("msg");
            switch (methodName) {
                case "logXVerbose":
                    LogUtils.vWithTag(tag, msg);
                    result.success(true);
                    return;
                case "logXDebug":
                    LogUtils.dWithTag(tag, msg);
                    result.success(true);
                    return;
                case "logXInfo":
                    LogUtils.iWithTag(tag, msg);
                    result.success(true);
                    return;
                case "logXWarn":
                    LogUtils.wWithTag(tag, msg);
                    result.success(true);
                    return;
                case "logXError":
                    LogUtils.eWithTag(tag, msg);
                    result.success(true);
                    return;
            }
        }

        //埋点
        if (methodName.startsWith("track")) {
            if (isTest) return;
            switch (methodName) {
                case "track":
                    track(call, result);
                    return;
                case "trackCustom":
                    trackCustom(call, result);
                    return;
                case "trackBeginPage":
                    trackPage(call, result, 1);
                    return;
                case "trackEndPage":
                    result.success(true);
                    return;
            }
        }

        switch (methodName) {
            case "getDevelopModeType":
                if (CommonBase.isReturnTest()) {
                    result.success(0);
                } else {
                    result.success(CommonBase.getDevelopMode() ? 0 : (CommonBase.isPreOnline()
                            ? 1 : 2));
                }
                return;
            case "getReturnTest":
                result.success(CommonBase.isReturnTest() ? 1 : 0);
                return;
            case "getPin":
                String pin = LoginUtils.getHelper(MrdApplication.getInstance()).getPin();
                if (TextUtils.isEmpty(pin)) {
                    result.error("pin is empty or null!", null, null);
                } else {
                    result.success(pin);
                }
                return;
            case "getKeyPin":
                result.success(CommonBase.getKeyPin(true));
                return;
            case "getVirtualPin":
                result.success("$12323$");
                return;
            case "getA2":
                String a2 = LoginUtils.getHelper(MrdApplication.getInstance()).getA2();
                if (TextUtils.isEmpty(a2)) {
                    result.error("a2 is empty or null!", null, null);
                } else {
                    result.success(a2);
                }
                return;
            case "getLoginName":
                result.success(CommonBase.getLoginName());
                return;
            case "getAccount":
                result.success(CommonBase.getDriverCode() == null ? "" : CommonBase.getDriverCode());
                return;
            case "getCarrierCode":
                result.success(CommonBase.getCarrierCode());
                return;
            case "getCarrierName":
                result.success(CommonBase.getCarrierName());
                return;
            case "getAccountName":
                result.success(CommonBase.getAccountName());
                return;
            case "getCid":
                result.success(UUIDUtil.getUUID());
                return;
            case "isMyDriver": // 是否是自营司机
                result.success(CommonBase.getCarrierType() == 1);
                return;
            case "getOrgList":
                result.success(CommonBase.getAuthorityData());
                return;
            case "getCommonLineJson":
                result.success(CommonBase.getMatchManageCommonLineJson());
                return;
            case "putCommonLineJson":
                CommonBase.putMatchManageCommonLineJson(call.argument("json"));
                result.success(0);
                return;
            //获取84坐标系  没有地址名称  gps定位
            case "getLocationInfoWGS84":
                requestLocation(COORDINATE_TYPE_WGS84, call, result);
                return;
            //获取GCJ02坐标系 有地址名称   火星坐标
            case "getLocationInfoGCJ02":
                requestLocation(COORDINATE_TYPE_GCJ02, call, result);
                return;
            //获取定位的地址
            case "getLocationInfoWithAddress":
                requestLocation(COORDINATE_TYPE_ADDRESS, call, result);
                return;
            //后台定时上传定位，开启或者关闭
            case "uploadAddress":
                if (isTest) return;
                uploadAddress(call, result);
                return;
            case "getUserName":
                result.success(isTest ? testPin : LoginUtils.getHelper(mActivity.getApplication(), UUID.readDeviceUUIDBySync(mActivity)).getUserAccount());
                return;
            case "getPhoneType":
                result.success(Build.MODEL);
                return;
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
                return;
            }
            case "getOSPrivacySetting": {
                Map<String, Integer> map = new HashMap<>();
                map.put("location", getLocationPermissionIsOpen());
                map.put("camera", getCameraPermissionIsOpen());
                map.put("photo", getWriteReadPermissionIsOpen());
                map.put("readPhoneState", getReadPhoneStateIsOpen());
                map.put("notification", getNotificationIsOpen());
                result.success(map);
                return;
            }
            //gps权限是否打开
            case "getGPSPermission": {
                Map<String, Boolean> map = new HashMap<>();
                map.put("gps", isOPenGPS());
                result.success(map);
                return;
            }
            case "getInstalledMap": {
                Map<String, Boolean> map = new HashMap<>();
                map.put("baidu", MapUtils.checkBaiDuMapIsInstalled(mActivity));
                map.put("gaode", MapUtils.checkGaoDeMapIsInstalled(mActivity));
                map.put("tencent", MapUtils.checkTencentMapIsInstalled(mActivity));
                result.success(map);
                return;
            }
            case "getDeviceInfo":
                getDeviceInfo(result);
                return;
            case "getFeedbackCount":
                getFeedbackStatistics(result);
                return;
            case "getFilesPath":
                result.success(mActivity == null ? "" : mActivity.getFilesDir().getAbsolutePath());
                return;
            case "getVersionName":
                result.success(mActivity == null ? "3.9.0.0" : CommonUtil.getAppVersionName(mActivity));
                return;
            case "router":
                router(call, result);
                return;
            case "logout":
                if (isTest) return;
                logout(call, result);
                return;
            case "openFeedback":
                openFeedbackPage((String) (call.argument("imagePath")), result);
                return;
            case "checkAppVersions":
                JDUpgradeUtil.checkUpdate();
                result.success(true);
                return;
            case "speak":
                speak(call, result);
                return;
            case "speakStop":
                speakStop(call, result);
                return;
            case "openPdf":
                String url = call.argument("url");
                openPdf(url, result);
                return;
            case "openOSSettingPage":
                openOSSettingPage(result);
                return;
            case "openMapPage":
                openMapPage(call, result);
                return;
            case "postCatchedException":
                //线上环境才开启
                if (isTest || CommonBase.getDevelopModeType() != CommonBase.environment_online || mActivity == null) {
                    return;
                }
                String packageName = mActivity.getPackageName();
                // 京驿
                if ("com.jd.mrd.driver".equals(packageName) || "com.jd.mrd.individual_driver_example".equals(packageName)) {
                    String crashMessage = call.argument("crash_message");
                    String crashDetail = call.argument("crash_detail");
                    Map<String, String> map = new HashMap<>();
                    JdCrashReport.postFlutterException(createThrowable(crashMessage, crashDetail),
                            "individual_driver_module", CommonUtil.getAppVersionName(mActivity), map);
                }
                // 京管家
                else {
                    String crashDetail = call.argument("crash_detail");
                    Map<String, String> map = new HashMap<>();
                    JdCrashReport.postFlutterException(new Throwable(crashDetail),
                            "jdhelp_flutter_module", CommonUtil.getAppVersion(mActivity), map);
                }
                return;
            case "ongoingPage":
                try {
                    Intent ongoingPageIntent = new Intent(mActivity,
                            Class.forName("com.jd.mrd.jdhelp.deliveryfleet.function.task.view.TaskOngoingDetailActivity"));
                    ongoingPageIntent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    mActivity.startActivity(ongoingPageIntent);
                } catch (ClassNotFoundException e) {
                    e.printStackTrace();
                }
                return;
            case "callPhone":
                try {
                    String phoneNumber = call.argument("phoneNo");
                    Intent Intent = new Intent(android.content.Intent.ACTION_DIAL, Uri.parse("tel:" + phoneNumber));
                    mActivity.startActivity(Intent);
                } catch (Exception e) {
                    e.printStackTrace();
                }
                return;
            case "requestLocationPermission":
                requestLocationPermission(result);
                return;
            case "requestPhoneStatePermission":
                //目前target>=29，安卓10及以上，READ_PHONE_STATE不用申请了，反正拿不到设备信息
                if (Build.VERSION.SDK_INT >= 29) {
                    result.success(true);
                    return;
                }
                requestPhoneStatePermission(result);
                return;
            case "isShowMenuAutoStartGuide":
                result.success(CommonBase.isShowMenuAutoStartGuide());
                return;
            case "setShowedMenuAutoStartGuide":
                CommonBase.setShowedMenuAutoStartGuide();
                result.success(true);
                return;
            case "isShowSendCarAutoStartGuide":
                result.success(CommonBase.isShowSendCarAutoStartGuide());
                return;
            case "setShowedSendCarAutoStartGuide":
                CommonBase.setShowedSendCarAutoStartGuide();
                result.success(true);
                return;
            case "shareToOtherApp":
                //分享
                String image = call.argument("imagePath");
                Intent intent = new Intent(Intent.ACTION_SEND);
                intent.setType("image/png");
                intent.putExtra(Intent.EXTRA_STREAM, getMediaUriFromPath(mActivity, image == null ? "" : image));
                mActivity.startActivity(Intent.createChooser(intent, "分享图片"));
                result.success(true);
                return;
            case "restartApp":
                Intent i = mActivity.getPackageManager().getLaunchIntentForPackage(mActivity.getPackageName());
                if (i == null) {
                    result.success(false);
                    return;
                }
                i.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP);
                mActivity.startActivity(i);
                System.exit(0);
                result.success(true);
                return;
            //获取是否是否开启推送声音
            case "spGetOpenPushVoice":
                Map<String, Integer> m = new HashMap<>();
                m.put("isOpenPushVoice", CommonBase.isOpenPushVoice() ? SYSTEM_PERMISSION_IS_OPEN : SYSTEM_PERMISSION_IS_CLOSE);
                result.success(m);
                return;
            //设置是否开启推送声音
            case "spSetOpenPushVoice":
                int isOpenPushVoice = call.argument("isOpenPushVoice");
                CommonBase.setOpenPushVoice(isOpenPushVoice == SYSTEM_PERMISSION_IS_OPEN);
                result.success(true);
                return;
            // 忽略电池优化是否开启
            case "getBatteryOptimizeRes":
                Map<String, Integer> batteryOptimizeMap = new HashMap<>();
                batteryOptimizeMap.put("batteryOptimizeType",
                        SysBatteryOptimizeManager.INSTANCE.isIgnoringBatteryOptimizations(mActivity)
                                ? SYSTEM_PERMISSION_IS_OPEN : SYSTEM_PERMISSION_IS_CLOSE);
                result.success(batteryOptimizeMap);
                return;
            // 忽略电池优化是否开启
            case "isBatteryOptimizeOpen":
                result.success(SysBatteryOptimizeManager.INSTANCE.isIgnoringBatteryOptimizations(mActivity));
                return;
            // 设置忽略电池优化
            case "setBatteryOptimize":
                openBatteryOptimizePage();
                result.success(true);
                return;
            case "getBatteryOptimizeGuideText":
                result.success(getBatteryOptimizeGuideText());
                return;
            // 设置自启动权限
            case "setAutoStart":
                AutoStartManager.INSTANCE.guideOpenSwitch(mActivity);
                result.success(true);
                return;
            // 展示自启动权限引导页面
            case "showAutoStartGuide":
                AutoStartGuideActivity.Companion.start(mActivity);
                result.success(true);
                return;
            // 跳转到自启动设置页面
            case "jumpToAutoStartSetPage":
                AutoStartGuideActivity.Companion.jumpToSetPage(mActivity);
                result.success(true);
                return;
            // 是否缺少后台定位权限
            case "lackBgLocationPermission":
                result.success(lackBgLocationPermission());
                return;
            // 展示后台定位权限引导页面
            case "showBgLocationGuide":
                BgLocationGuideActivity.Companion.start(mActivity);
                result.success(true);
                return;
            // 跳转到后台定位权限设置页面
            case "jumpToBgLocationSetPage":
                BgLocationGuideActivity.Companion.jumpToSetPage(mActivity);
                result.success(true);
                return;
            case "beginTransWork":
                CommonBase.setHasRunningTask(true);
                if (MrdApplication.getInstance() != null) {
                    DormantManager.INSTANCE.acquire(MrdApplication.getInstance());
                }
                UploadLocationManager.getInstance().continueLocation();
                return;
            case "endTransWork":
                CommonBase.setHasRunningTask(false);
                DormantManager.INSTANCE.release();
                return;
            case "sendBossPackaging":
                String event = call.argument("result");
                Intent sendBossPackagingIntent = new Intent();
                sendBossPackagingIntent.putExtra("result", event);
                mActivity.setResult(Activity.RESULT_OK, sendBossPackagingIntent);
                mActivity.finish();
                return;
            //分享网页
            case "weChatShareWebpageUrl":
                HashMap<String, Object> arguments = call.arguments();
                String webpageUrl = (String) arguments.get("webpageUrl");
                String title = (String) arguments.get("title");
                String description = (String) arguments.get("description");
                String scene = (String) arguments.get("scene");
                WxShareUtils.shareWeb(webpageUrl, title, description, Integer.parseInt(scene != null ? scene : "0"));
                result.success(true);
                return;
            //分享网页
            case "jumpGPSSetting":
                jumpGPSSetting();
                result.success(true);
                return;
            case "showToast":
                String toastContent = call.argument("toastContent");
                if (MrdApplication.getInstance() != null) {
                    JDLToastUtils.show(toastContent);
                }
                result.success(true);
                return;
            case "closeApp":
                UserAnalysis.onAppExiting(mActivity);
                result.success(true);
                return;
            case "faceDoubleCheck":
                doFaceVerity(result, call.argument("token"));
                return;
            case "getTestFaceVerifyToken":
                getTestFaceVerifyToken(result, call.argument("pin"));
                return;
            case "openWXMiniProgram":
                openWXMiniProgram(call, result);
                return;
            case "startUploadLocation":
                Integer platformType = call.argument("platformType");
                String vehicleNumber = call.argument("vehicleNumber");
                String driverName = call.argument("driverName");
                //运单号
                String shippingNoteNumber = call.argument("shippingNoteNumber");
                //运单规划的起点位置行政区
                //划代码（到区县级），调用
                //start/stop/pause/restart 时必
                //填，调用 send 非必填
                String startCountrySubdivisionCode = call.argument("startCountrySubdivisionCode");
                //运单规划的到达位置行政区
                //划代码（到区县级），调用
                //start/stop/pause/restart 时必
                //填，调用 send 非必填
                String endCountrySubdivisionCode = call.argument("endCountrySubdivisionCode");
                //运单规划的起点位置经度，
                //调用 start/stop/pause/restart
                //时必填，调用 send 非必
                //填，WGS-84 坐标系
                Double startLongitude = call.argument("startLongitude");
                //运单规划的起点位置纬度，
                //调用 start/stop/pause/restart
                //时必填，调用 send 非必
                //填，WGS-84 坐标系
                Double startLatitude = call.argument("startLatitude");
                //运单规划的到达位置经度，
                //调用 start/stop/pause/restart
                //时必填，调用 send 非必
                //填，WGS-84 坐标系
                Double endLongitude = call.argument("endLongitude");
                //运单规划的到达位置纬度，
                //调用 start/stop/pause/restart
                //时必填，调用 send 非必
                //填，WGS-84 坐标系
                Double endLatitude = call.argument("endLatitude");
                //运单规划的起点地址文字描
                //述，调用
                //start/stop/pause/restart 时必
                //填，调用 send 非必填
                String startLocationText = call.argument("startLocationText");
                //运单规划的到达地址文字描
                //述，调用
                //start/stop/pause/restart 时必
                //填，调用 send 非必填
                String endLocationText = call.argument("endLocationText");

                ShippingNoteInfo shippingNoteInfo = new ShippingNoteInfo();
                shippingNoteInfo.setShippingNoteNumber(shippingNoteNumber);
                shippingNoteInfo.setSerialNumber("0000");
                shippingNoteInfo.setStartCountrySubdivisionCode(startCountrySubdivisionCode);
                shippingNoteInfo.setEndCountrySubdivisionCode(endCountrySubdivisionCode);
                shippingNoteInfo.setStartLongitude(startLongitude);
                shippingNoteInfo.setStartLatitude(startLatitude);
                shippingNoteInfo.setEndLongitude(endLongitude);
                shippingNoteInfo.setEndLatitude(endLatitude);
                shippingNoteInfo.setStartLocationText(startLocationText);
                shippingNoteInfo.setEndLocationText(endLocationText);

                if (platformType != null) {
                    String appSecurity;
                    String enterpriseSenderCode;
                    if (platformType == 3) {
                        //天津
                        appSecurity = appSecurityTianjin;
                        enterpriseSenderCode = enterpriseSenderCodeTianjin;
                    } else {
                        //宿迁
                        appSecurity = appSecuritySuqian;
                        enterpriseSenderCode = enterpriseSenderCodeSuqian;
                    }
                    LocationOpenApi.auth(mActivity.getApplicationContext(), "com.jd.mrd.driver", appSecurity, enterpriseSenderCode, "release", new OnResultListener() {
                        @Override
                        public void onFailure(String s, String s1) {
                            if (CommonBase.isPreOnline()) {
                                Toast.makeText(mActivity, "auth error" + s + s1, Toast.LENGTH_SHORT).show();
                            }
                        }

                        @Override
                        public void onSuccess(List<ShippingNoteInfo> list) {
                            if (CommonBase.isPreOnline()) {
                                Toast.makeText(mActivity, "auth succ", Toast.LENGTH_SHORT).show();
                            }
                            doUploadLocation(vehicleNumber, driverName, shippingNoteNumber, startCountrySubdivisionCode, endCountrySubdivisionCode, startLongitude, startLatitude, endLongitude, endLatitude, startLocationText, endLocationText);
                        }
                    });

                }

                result.success(true);
                return;

            case "stopUploadLocation":
                String vehicleNum = call.argument("vehicleNumber");
                String driverN = call.argument("driverName");
                //运单号
                shippingNoteNumber = call.argument("shippingNoteNumber");
                //运单规划的起点位置行政区
                //划代码（到区县级），调用
                //start/stop/pause/restart 时必
                //填，调用 send 非必填
                startCountrySubdivisionCode = call.argument("startCountrySubdivisionCode");
                //运单规划的到达位置行政区
                //划代码（到区县级），调用
                //start/stop/pause/restart 时必
                //填，调用 send 非必填
                endCountrySubdivisionCode = call.argument("endCountrySubdivisionCode");
                //运单规划的起点位置经度，
                //调用 start/stop/pause/restart
                //时必填，调用 send 非必
                //填，WGS-84 坐标系
                startLongitude = call.argument("startLongitude");
                //运单规划的起点位置纬度，
                //调用 start/stop/pause/restart
                //时必填，调用 send 非必
                //填，WGS-84 坐标系
                startLatitude = call.argument("startLatitude");
                //运单规划的到达位置经度，
                //调用 start/stop/pause/restart
                //时必填，调用 send 非必
                //填，WGS-84 坐标系
                endLongitude = call.argument("endLongitude");
                //运单规划的到达位置纬度，
                //调用 start/stop/pause/restart
                //时必填，调用 send 非必
                //填，WGS-84 坐标系
                endLatitude = call.argument("endLatitude");
                //运单规划的起点地址文字描
                //述，调用
                //start/stop/pause/restart 时必
                //填，调用 send 非必填
                startLocationText = call.argument("startLocationText");
                //运单规划的到达地址文字描
                //述，调用
                //start/stop/pause/restart 时必
                //填，调用 send 非必填
                endLocationText = call.argument("endLocationText");
                doStopUploadLocation(vehicleNum, driverN, shippingNoteNumber, startCountrySubdivisionCode, endCountrySubdivisionCode, startLongitude, startLatitude, endLongitude, endLatitude, startLocationText, endLocationText);
                result.success(true);
                return;
            case "mcUploadImageWithOnlyCamera":
                String onlyCamera = JDMobileConfig.getInstance()
                        .getConfig(
                                "business-base",
                                "uploadImageWithOnlyCamera",
                                "onlyCamera",
                                "1"
                        );
                result.success(onlyCamera);
                return;
            case "openMedia":
                mediaResult = result;
                Integer type = call.argument("type");
                Integer minSecond = call.argument("minSecond");
                Integer maxSecond = call.argument("maxSecond");
                Integer maxSize = call.argument("maxSize");
                type = type == null ? 0 : type;
                minSecond = minSecond == null ? 1 : minSecond;
                maxSecond = maxSecond == null ? 60 * 3 : maxSecond;
                maxSize = maxSize == null ? 100 : maxSize;
                if (type == 1) {
                    //录制
                    getBaseMediaPickerBuilder()
                            .needEditorMedia(false)
                            .enableSaveToAlbum(true, true)
                            .openPageType(MmType.OPEN.RECORD_VIDEO)
                            .maxVideoTimeS(maxSecond)
                            .minVideoTimeS(minSecond)
                            .maxVideoFileSizeMB(maxSize)
                            .showAlbum(false)
                            .videoRecordMaxTime(maxSecond)
                            .videoRecordMinTime(minSecond)
                            .start(mActivity, Constants.REQUEST_CODE_MEDIA);
                } else {
                    getBaseMediaPickerBuilder().allowMediaType(MmType.ALBUM.VIDEO_ONLY_HIDE_IMAGE)
                            .defaultSelectItem(MmType.ALBUM.VIDEO)
                            .needEditorMedia(true)
                            .enableSaveToAlbum(false, false)
                            //视频设置也无效
                            .canSelectMediaCount(1)
                            .maxVideoTimeS(maxSecond)
                            .minVideoTimeS(minSecond)
                            .maxVideoFileSizeMB(maxSize)
                            .start(mActivity, Constants.REQUEST_CODE_MEDIA);
                }
                break;
            case "jumpCommonWebView":
                String jumpUrl = call.argument("url");
                jumpWebActivity(jumpUrl);
                break;
            default:
                result.notImplemented();
        }
    }

    //后面用router吧。。
    private void jumpWebActivity(String url) {
        try {
            Intent intent = new Intent(mActivity, Class.forName("com.jd.mrd.jdhelp.deliveryfleet.h5.CommonMrdWebActivity"));
            intent.putExtra("url", url);
            mActivity.startActivity(intent);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void openWXMiniProgram(MethodCall call, Result result) {
        HashMap<String, Object> arguments = call.arguments();
        String userName = (String) arguments.get("userName");
        String path = (String) arguments.get("path");
        Integer miniProgramType = (Integer) arguments.get("miniProgramType");

        IWXAPI wxApi = WXAPIFactory.createWXAPI(MrdApplication.getInstance(), BaseConstants.WEI_XIN_APP_ID);
        // 检查手机或者模拟器是否安装了微信
        if (!wxApi.isWXAppInstalled()) {
            JDLToastUtils.show("您还没有安装微信");
            result.success(false);
            return;
        }
        WXLaunchMiniProgram.Req req = new WXLaunchMiniProgram.Req();
        req.userName = userName;
        req.path = path;
        int type = WXLaunchMiniProgram.Req.MINIPTOGRAM_TYPE_RELEASE;
        if (miniProgramType != null) {
            switch (miniProgramType) {
                case 0:
                    type = WXLaunchMiniProgram.Req.MINIPTOGRAM_TYPE_RELEASE;
                    break;
                case 1:
                    type = WXLaunchMiniProgram.Req.MINIPROGRAM_TYPE_TEST;
                    break;
                case 2:
                    type = WXLaunchMiniProgram.Req.MINIPROGRAM_TYPE_PREVIEW;
                    break;
            }
        }

        req.miniprogramType = type;
        wxApi.sendReq(req);
        result.success(true);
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

    /**
     * 语音播报
     */
    private void speak(@NonNull MethodCall call, @NonNull Result result) {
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
            if (mActivity != null) {
                try {
                    PvInterfaceParam pvInterfaceParam = new PvInterfaceParam();
                    pvInterfaceParam.page_name = call.argument("page_name");
                    pvInterfaceParam.map = call.argument("page_args");
                    pvInterfaceParam.pin = CommonBase.getKeyPin();
                    JDMA.sendPvData(mActivity.getApplicationContext(), pvInterfaceParam);
                } catch (Exception e) {
                    e.printStackTrace();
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
            String key = call.argument("track_event_key");
            ClickInterfaceParam clickInterfaceParam = new ClickInterfaceParam();
            clickInterfaceParam.event_id = key;
            clickInterfaceParam.pin = CommonBase.getKeyPin();
            clickInterfaceParam.page_name = call.argument("page_name");
            clickInterfaceParam.map = call.argument("page_args");
            JDMA.sendClickData(mActivity.getApplicationContext(), clickInterfaceParam);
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
                arguments.remove("page_name");
                //子午线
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
        if (mActivity == null) {
            result.success(true);
            return;
        }
        String packageName = mActivity.getPackageName();
        // 京驿
        if ("com.jd.mrd.driver".equals(packageName) || "com.jd.mrd.individual_driver_example".equals(packageName)) {
            HashMap<String, Object> arguments = call.arguments();
            boolean promptLoginStateInvalid = (Boolean) arguments.get("promptLoginStateInvalid");
            UserInfoUtils.clearLoginInfoAndJumpToLogin(promptLoginStateInvalid);
            JdCrashReport.updateUserId("");
            com.jd.mrd.location.LocationManager.setupUserId("");
            Sentry.updateAccountId("");
            result.success(true);
        }
        // 京管家
        else {
            LocalBroadcastManager.getInstance(mActivity).sendBroadcast(new Intent(CommonBase.FLUTTER_EXIT_APP));
            mActivity.finish();
        }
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
            intent.setPackage(MrdApplication.getInstance().getPackageName());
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
            //连续定位 并上传定位
            if (UploadLocationManager.getInstance() != null) {
                UploadLocationManager.getInstance().continueLocation();
            }
        } else if (UPLOAD_ADDRESS_CLOSE.equals(isOpen)) {
            // 停止连续定位
            if (UploadLocationManager.getInstance() != null) {
                UploadLocationManager.getInstance().cancelContinueLocation();
            }
        }
        result.success(true);
    }

    private MRDDialog requestPermissionDialog;
    private MRDDialog grantDialog;
    private JdLocationListener locationListener;

    //单次定位
    public void requestLocation(int coordinateType, MethodCall call, Result result) {
        HashMap<String, Object> hashMap = new HashMap<>();
        if (isTest) {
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
        locationListener = new JdLocationListener() {
            @Override
            public void locationSuccess(@NonNull JDLocation jdLocation) {
                //定位成功
                if (coordinateType == COORDINATE_TYPE_WGS84) {
                    jdLocation.setupGpsType();
                }
                double latitude = jdLocation.getLatitude();
                double longitude = jdLocation.getLongitude();
                // 定位成功
                if (latitude == 0 || longitude == 0) {
                    reportLocationError("jdl no data");
                    startLocationWithSystem(hashMap, result);
                    return;
                } else {
                    hashMap.put("code", 1);
                    hashMap.put("lat", latitude);
                    hashMap.put("lng", longitude);
                    hashMap.put("address", jdLocation.getAddress());
                    hashMap.put("name", jdLocation.getName());
                }
                try {
                    result.success(hashMap);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }

            @Override
            public void locationFailed() {
                //定位失败
                reportLocationError("jdl locationFailed");
                startLocationWithSystem(hashMap, result);
            }
        };
        if (AndPermission.hasPermissions(mActivity, Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION)) {
            startLocation(coordinateType);
            return;
        }
        if (!openDialog) {
            hashMap.put("code", 0);
            result.success(hashMap);
            reportLocationError("openDialog");
            return;
        }
        //如果dialog还在显示，就不再重复显示
        if (requestPermissionDialog != null && requestPermissionDialog.isShowing()) {
            hashMap.put("code", 0);
            result.success(hashMap);
            reportLocationError("requestPermissionDialog isShowing");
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
                    .onGranted(p1 -> startLocation(coordinateType))
                    .onDenied(p1 -> {
                        // 判断用户是不是不再显示权限弹窗了，若不再显示的话进入权限设置页
                        if (AndPermission.hasAlwaysDeniedPermission(mActivity, Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION)) {
                            // 打开权限设置页
                            //如果dialog还在显示，就不再重复显示
                            if (grantDialog != null && grantDialog.isShowing()) {
                                hashMap.put("code", 0);
                                result.success(hashMap);
                                reportLocationError("grantDialog isShowing");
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
                        } else {
                            hashMap.put("code", 0);
                            result.success(hashMap);
                            reportLocationError("onDenied");
                        }
                    })
                    .start();
        });
        //解决 Unable to add window -- token android.os.BinderProxy@a879c03 is not valid; is your activity running?
        if (!mActivity.isFinishing()) {
            requestPermissionDialog.show();
        }
    }

    private LocationListener mSystemLocationListener;

    private void startLocationWithSystem(HashMap<String, Object> hashMap, MethodChannel.Result result) {
        if (mActivity == null) {
            hashMap.put("code", 0);
            reportLocationError("mActivity null");
            try {
                result.success(hashMap);
            } catch (Exception e) {
                e.printStackTrace();
            }
            return;
        }
        LocationManager locationManager = (LocationManager) mActivity.getSystemService(Context.LOCATION_SERVICE);
        mSystemLocationListener = new LocationListener() {
            @Override
            public void onLocationChanged(@NonNull Location location) {
                android.util.Log.i(TAG, "startLocationWithSystem: " + location);
                locationManager.removeUpdates(this);
                mSystemLocationListener = null;
                double latitude = location.getLatitude();
                double longitude = location.getLongitude();
                TencentSearch tencentSearch = new TencentSearch(mActivity);
                Geo2AddressParam geo2AddressParam = new Geo2AddressParam(new LatLng(latitude, longitude));
                tencentSearch.geo2address(geo2AddressParam, new HttpResponseListener<BaseObject>() {
                    @Override
                    public void onSuccess(int i, BaseObject arg1) {
                        Geo2AddressResultObject obj = (Geo2AddressResultObject) arg1;

                        if (latitude == 0 || longitude == 0) {
                            hashMap.put("code", 0);
                            reportLocationError("system no data");
                        } else {
                            hashMap.put("code", 1);
                            hashMap.put("lat", latitude);
                            hashMap.put("lng", longitude);
                            hashMap.put("address", obj.result.address);
                        }
                        try {
                            android.util.Log.i(TAG, "result: " + result.hashCode());
                            result.success(hashMap);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }

                    @Override
                    public void onFailure(int i, String s, Throwable throwable) {
                        hashMap.put("code", 0);
                        reportLocationError("system onFailure");
                        try {
                            result.success(hashMap);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });

            }

            @Override
            public void onStatusChanged(String provider, int status, Bundle extras) {
            }

            @Override
            public void onProviderEnabled(String provider) {
            }

            @Override
            public void onProviderDisabled(String provider) {
            }
        };
        locationManager.requestLocationUpdates(LocationManager.GPS_PROVIDER, 0, 0, mSystemLocationListener);
    }

    private void reportLocationError(String reason) {
        try {
            HashMap<String, String> arguments = new HashMap<>();
            arguments.put("deviceId", UUIDUtil.getUUID());
            arguments.put("reason", reason);
            JDMaUtils.customEventBuryPoint("location_error", arguments);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void startLocation(int coordinateType) {
        //单次定位
        if (coordinateType == COORDINATE_TYPE_ADDRESS) {
            com.jd.mrd.location.LocationManager.INSTANCE.startSingleLocationWithAddress(locationListener);
        } else {
            com.jd.mrd.location.LocationManager.startSingleLocationWithDriverApp(locationListener);
        }
    }

    private void requestLocationPermission(Result result) {
        if (!AndPermission.hasPermissions(mActivity, Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION)) {
            if (CommonBase.isLocationApplyDeny()) {
                EventSinkBean eventSinkBean = new EventSinkBean();
                eventSinkBean.moduleName = "locationApplyDenied";
                sendEventToFlutter(eventSinkBean);
                return;
            }
            final MRDDialog dialog = MRDDialogFactory.getInstance().createJdDialogWithStyle1(
                    mActivity, "京驿货车APP想要访问您的一些权限，为您提供更好的体验服务",
                    "京驿想访问您的定位权限，为您推荐附近合适的货源以及在任务执行过程中校验必要的在途节点", "拒绝",
                    "同意");
            dialog.setOnLeftButtonClickListener(v -> {
                CommonBase.setDenyLocationApply(true);
                EventSinkBean eventSinkBean = new EventSinkBean();
                eventSinkBean.moduleName = "locationApplyDenied";
                sendEventToFlutter(eventSinkBean);
                dialog.dismiss();
            });
            dialog.setOnRightButtonClickListener(v -> {
                dialog.dismiss();
                requestPermissionInternal(result, "定位", Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION);
            });
            if (!mActivity.isFinishing()) {
                dialog.show();
            }
        }
    }

    private void requestPhoneStatePermission(Result result) {
        if (!AndPermission.hasPermissions(mActivity, Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION)) {
            final MRDDialog dialog = MRDDialogFactory.getInstance().createJdDialogWithStyle1(
                    mActivity, "京驿货车APP想要访问您的一些权限，为您提供更好的体验服务",
                    "京驿想访问您的设备信息，以便完成安全风控、进行统计和服务推送", "拒绝",
                    "同意");
            dialog.setOnLeftButtonClickListener(v -> {
                dialog.dismiss();
            });
            dialog.setOnRightButtonClickListener(v -> {
                dialog.dismiss();
                requestPermissionInternal(result, "电话", Permission.READ_PHONE_STATE);
            });
            if (!mActivity.isFinishing()) {
                dialog.show();
            }
        }
    }

    @SuppressLint("WrongConstant")
    private void requestPermissionInternal(Result result, String permissionName, String... permissions) {
        AndPermission.with(mActivity)
                .runtime()
                .permission(permissions)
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
                .onDenied(p1 -> {
                    if (AndPermission.hasAlwaysDeniedPermission(mActivity, permissions)) {
                        // 打开权限设置页
                        MRDDialog grantDialog = MRDDialogFactory.getInstance().createJdDialogWithStyle1(
                                mActivity, "",
                                "请前往设置页面打开" + permissionName + "权限，不然会对执行任务有影响哦~",
                                "取消", "确定");
                        grantDialog.setOnLeftButtonClickListener(v -> {
                            grantDialog.dismiss();
                        });
                        grantDialog.setOnRightButtonClickListener(v1 -> {
                            grantDialog.dismiss();
                            try {
                                Intent intent = new Intent().setAction(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                                        .setData(Uri.fromParts("package", mActivity.getPackageName(), null));
                                mActivity.startActivity(intent);
                            } catch (Exception e) {
                                JDLToastUtils.show("打开系统界面失败");
                            }
                        });
                        if (!mActivity.isFinishing()) {
                            grantDialog.show();
                        }
                    }
                    result.success(true);
                })
                .start();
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

    //跳转定位设置页面
    public static void jumpGPSSetting() {
        //跳转到设置页面让用户自己手动开启
        Intent locationIntent = new Intent(Settings.ACTION_LOCATION_SOURCE_SETTINGS);
        mActivity.startActivityForResult(locationIntent, REQUEST_CODE_LOCATION_SETTINGS);
    }

    private Handler mHandler = new Handler() {
        @Override
        public void handleMessage(@NonNull Message msg) {
            super.handleMessage(msg);
            HashMap<String, Object> map = (HashMap<String, Object>) msg.obj;
            ShippingNoteInfo shippingNoteInfo = new ShippingNoteInfo();
            shippingNoteInfo.setShippingNoteNumber(map.get("shippingNoteNumber").toString());
            shippingNoteInfo.setSerialNumber("0000");
            LocationOpenApi.send(mActivity, map.get("vehicleNumber").toString(), map.get("driverName").toString(), null, new ShippingNoteInfo[]{shippingNoteInfo}, new OnSendResultListener() {
                @Override
                public void onFailure(String s, String s1, List<ShippingNoteInfo> list) {
                    msg.obj = map;
                    mHandler.sendMessageDelayed(msg, (Long) map.get("interval"));
                    if (CommonBase.isPreOnline()) {
                        Toast.makeText(mActivity, "send error" + s + s1, Toast.LENGTH_SHORT).show();
                    }
                }

                @Override
                public void onSuccess(List<ShippingNoteInfo> list) {
                    msg.obj = map;
                    mHandler.sendMessageDelayed(msg, (Long) map.get("interval"));
                    if (CommonBase.isPreOnline()) {
                        Toast.makeText(mActivity, "send succ", Toast.LENGTH_SHORT).show();
                    }
                }
            });
        }
    };

    private void doUploadLocation(String vehicleNumber, String driverName, String shippingNoteNumber,
                                  String startCountrySubdivisionCode, String endCountrySubdivisionCode, Double startLongitude,
                                  Double startLatitude, Double endLongitude, Double endLatitude, String startLocationText, String endLocationText) {

        ShippingNoteInfo shippingNoteInfo = new ShippingNoteInfo();
        shippingNoteInfo.setShippingNoteNumber(shippingNoteNumber);
        shippingNoteInfo.setSerialNumber("0000");
        shippingNoteInfo.setStartCountrySubdivisionCode(startCountrySubdivisionCode);
        shippingNoteInfo.setEndCountrySubdivisionCode(endCountrySubdivisionCode);
        shippingNoteInfo.setStartLongitude(startLongitude);
        shippingNoteInfo.setStartLatitude(startLatitude);
        shippingNoteInfo.setEndLongitude(endLongitude);
        shippingNoteInfo.setEndLatitude(endLatitude);
        shippingNoteInfo.setStartLocationText(startLocationText);
        shippingNoteInfo.setEndLocationText(endLocationText);

        LocationOpenApi.start(mActivity, vehicleNumber, driverName, null, new ShippingNoteInfo[]{shippingNoteInfo}, new OnResultListener() {
            @Override
            public void onFailure(String s, String s1) {
                if (CommonBase.isPreOnline()) {
                    Toast.makeText(mActivity, "start error" + s + s1, Toast.LENGTH_SHORT).show();
                }
            }

            @Override
            public void onSuccess(List<ShippingNoteInfo> list) {
                Message message = new Message();
                HashMap<String, Object> map = new HashMap<>();
                map.put("vehicleNumber", vehicleNumber);
                map.put("driverName", driverName);
                map.put("shippingNoteNumber", shippingNoteNumber);
                map.put("interval", list.get(0).getInterval());
                message.obj = map;
                message.what = 789;
                mHandler.sendMessage(message);
                if (CommonBase.isPreOnline()) {
                    Toast.makeText(mActivity, "start succ", Toast.LENGTH_SHORT).show();
                }
            }
        });


    }

    private void doStopUploadLocation(String vehicleNumber, String driverName, String shippingNoteNumber,
                                      String startCountrySubdivisionCode, String endCountrySubdivisionCode, Double startLongitude,
                                      Double startLatitude, Double endLongitude, Double endLatitude, String startLocationText, String endLocationText) {
        mHandler.removeMessages(789);
        ShippingNoteInfo shippingNoteInfo = new ShippingNoteInfo();
        shippingNoteInfo.setShippingNoteNumber(shippingNoteNumber);
        shippingNoteInfo.setSerialNumber("0000");
        shippingNoteInfo.setStartCountrySubdivisionCode(startCountrySubdivisionCode);
        shippingNoteInfo.setEndCountrySubdivisionCode(endCountrySubdivisionCode);
        shippingNoteInfo.setStartLongitude(startLongitude);
        shippingNoteInfo.setStartLatitude(startLatitude);
        shippingNoteInfo.setEndLongitude(endLongitude);
        shippingNoteInfo.setEndLatitude(endLatitude);
        shippingNoteInfo.setStartLocationText(startLocationText);
        shippingNoteInfo.setEndLocationText(endLocationText);
        LocationOpenApi.stop(mActivity, vehicleNumber, driverName, null, new ShippingNoteInfo[]{shippingNoteInfo}, new OnResultListener() {
            @Override
            public void onFailure(String s, String s1) {
                if (CommonBase.isPreOnline()) {
                    Toast.makeText(mActivity, "stop error" + s + s1, Toast.LENGTH_SHORT).show();
                }
            }

            @Override
            public void onSuccess(List<ShippingNoteInfo> list) {
                if (CommonBase.isPreOnline()) {
                    Toast.makeText(mActivity, "stop succ", Toast.LENGTH_SHORT).show();
                }
            }
        });
    }

    /**
     * 打开电池优化页面
     */
    private void openBatteryOptimizePage() {
        if (SysBatteryOptimizeManager.INSTANCE.isIgnoringBatteryOptimizations(mActivity)) {
            Toast.makeText(mActivity, "已关闭电池优化功能，无需再次设置", Toast.LENGTH_SHORT).show();
            return;
        }
        SysBatteryOptimizeManager.INSTANCE.requestIgnoreBatteryOptimizations(mActivity);
    }

    /**
     * 获取忽略电池优化引导文案
     */
    private String getBatteryOptimizeGuideText() {
        if (DevicesUtils.INSTANCE.isXiaomi()) {
            return "请将省电模式选为无限制 ，以保证轨迹记录完整";
        } else if (DevicesUtils.INSTANCE.isOppo() || DevicesUtils.INSTANCE.isVivo()) {
            return "请允许应用在后台运行，以保证轨迹记录完整";
        } else {
            return "请关闭电池优化，以保证轨迹记录完整";
        }
    }

    /**
     * 缺少后台定位权限
     */
    private boolean lackBgLocationPermission() {
        return !AndPermission.hasPermissions(mActivity, Permission.ACCESS_FINE_LOCATION,
                Permission.ACCESS_COARSE_LOCATION, Permission.ACCESS_BACKGROUND_LOCATION)
                && Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q;
    }

    /**
     * 人脸识别
     */
    private void doFaceVerity(Result result, String accessToken) {
        FaceVerifyPage faceVerifyPage = new FaceVerifyPage();
        try {
            faceVerifyPage.doVerify(mActivity, accessToken, false,
                    (code, message, resToken, extra, resultJson) -> {
                        if (code == FaceVerifyPage.VERIFY_RESULT_SUCCESS) {
                            result.success(true);
                        } else {
                            result.success(false);
                        }
                        return null;
                    });
        } catch (Exception e) {
            result.success(false);
            faceVerifyPage.onDestroy();
        }
    }

    private void getTestFaceVerifyToken(Result result, String pin) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                String accessToken = LoadAccessTokenApi.loadAccessToken(pin);
                result.success(accessToken);
            }
        }).start();
    }

    private MediaPicker.MediaPickerBuilder getBaseMediaPickerBuilder() {
        return MediaPicker.builder() //
                .cameraOrVideoAction(0)
                .allowMediaType(MmType.ALBUM.VIDEO_ONLY_HIDE_IMAGE)
                .needEditorMedia(false)
                .enableSaveToAlbum(true, false)
                .showFollowTake(false)
                .showProps(false)
                .showMusic(false)
                .showFilter(false)
                .showFont(false)
                .showClip(false)
                .showCut(false)
                .showDecals(false)
                .showCover(false)
                .isUseSystemAlbum(false)
                .canSelectMediaCount(9)
                .minVideoTimeS(1)
                .maxVideoTimeS(60 * 3)
                .needImageCut(false) //是否开启单张图片裁剪功能，需要保证 canSelectMediaCount（）数量为1 且 needEditorMedia（）传true
                .cutImageRectDrag(false) //图片裁剪功能，是否可拖裁剪线框。 true 可手动线框，false 线框不可操作
                .cutImageMinPx(new Size(100, 100)) //限制图片裁剪生成的最小像素，也作为选择图片尺寸进入编辑与裁剪限定的条件。需要与所设置裁剪比例保持比例一致。
                .showCutImageReset(false) //图片裁剪是否开启"重置功能"即显示"还原"按钮
                .showCutImageRotate(false) //图片裁剪是否开启"旋转图片功能"即显示"旋转"按钮。
                .videoRecordMaxTime(60 * 3);
    }

    @Override
    public boolean onActivityResult(int requestCode, int resultCode, Intent data) {
        if (requestCode == Constants.REQUEST_CODE_MEDIA) {
            if (mediaResult == null) {
                return false;
            }
            if (data == null) {
                return false;
            }
            ArrayList<LocalMedia> list = data.getParcelableArrayListExtra(Constants.KEY_PARAM);
            if (list == null || list.isEmpty()) {
                return false;
            }
            mediaResult.success(list.get(0).getPath());
            return false;
        }
        return false;
    }
}