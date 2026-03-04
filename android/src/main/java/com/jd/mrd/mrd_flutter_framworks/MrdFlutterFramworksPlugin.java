package com.jd.mrd.mrd_flutter_framworks;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.ContentUris;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.database.Cursor;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.HandlerThread;
import android.provider.MediaStore;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;

import androidx.annotation.CallSuper;
import androidx.annotation.NonNull;
import androidx.core.app.NotificationManagerCompat;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.google.gson.Gson;
import com.jd.mrd.common.carton.CartonThreadPool;
import com.jd.mrd.common.network.AppHttpParam;
import com.jd.mrd.jdhelp.base.bean.CarrierDriverBaseInfoDto;
import com.jd.mrd.jdhelp.base.config.CommonFunctionConfig;
import com.jd.mrd.jdhelp.base.constans.RoleTypeConstants;
import com.jd.mrd.jdhelp.base.dialog.MRDDialog;
import com.jd.mrd.jdhelp.base.dialog.MRDDialogFactory;
import com.jd.mrd.jdhelp.base.eventbus.event.DriverApp2LoginActivityEvent;
import com.jd.mrd.jdhelp.base.login.util.LoginUtils;
import com.jd.mrd.jdhelp.base.permission.PermissionRemindUtil;
import com.jd.mrd.jdhelp.base.util.BaseConstants;
import com.jd.mrd.jdhelp.base.manager.FloatingWindowManager;
import com.jd.mrd.jdhelp.base.util.CallPermissionXUtils;
import com.jd.lib.mediamaker.picker.MediaPicker;
import com.jd.lib.mediamaker.picker.entity.LocalMedia;
import com.jd.lib.mediamaker.pub.Constants;
import com.jd.lib.mediamaker.pub.MmType;
import com.jd.lib.mediamaker.pub.Size;
import com.jd.mrd.jdhelp.base.util.CommonBase;
import com.jd.mrd.jdhelp.base.util.CommonUtil;
import com.jd.mrd.jdhelp.base.util.GsonKtKt;
import com.jd.mrd.jdhelp.base.util.ToastUtilKt;
import com.jd.mrd.jdhelp.base.util.JDMaUtils;
import com.jd.mrd.jdhelp.base.util.JDUpgradeUtil;
import com.jd.mrd.jdhelp.base.util.LogUtils;
import com.jd.mrd.jdhelp.base.util.TTSUtil;
import com.jd.mrd.jdhelp.base.util.UUIDUtil;
import com.jd.mrd.jdhelp.base.util.UserInfoUtils;
import com.jd.mrd.jdhelp.base.util.WxShareUtils;
import com.jd.mrd.location.JDLocation;
import com.jd.mrd.location.JdLocationListener;
import com.jd.mrd.mrd_flutter_framworks.bean.EventSinkBean;
import com.jd.mrd.mrd_flutter_framworks.utils.AppStoreUtils;
import com.jd.mrd.mrd_flutter_framworks.utils.MapUtils;
import com.jd.mrd.mrdframework.core.MrdApplication;
import com.jd.push.JDPushManager;
import com.jd.sentry.Sentry;
import com.jingdong.jdma.JDMA;
import com.jingdong.jdma.minterface.ClickInterfaceParam;
import com.jingdong.jdma.minterface.PvInterfaceParam;
import com.jingdong.lib.userAnalysis.UserAnalysis;
import com.jingdong.sdk.jdcrashreport.JdCrashReport;
import com.jingdong.sdk.jdhttpdns.JDHttpDnsToolkit;
import com.jingdong.sdk.jdhttpdns.pojo.IpModel;
import com.jingdong.sdk.uuid.UUID;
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
import com.jd.mrd.jdhelp.base.bean.EventResponseBean;


import org.greenrobot.eventbus.EventBus;

import java.io.File;
import java.io.Serializable;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.BiConsumer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.Objects;
import com.jd.mrd.jdhelp.base.bean.EventResponseBean;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.EventChannel;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.plugin.common.PluginRegistry;
import jd.wjlogin_sdk.common.WJLoginHelper;
import jd.wjlogin_sdk.common.listener.OnDataCallback;
import jd.wjlogin_sdk.model.ErrorResult;
import jd.wjlogin_sdk.model.FailResult;
import jd.wjlogin_sdk.model.ReqJumpTokenResp;

import com.jd.mrd.jdhelp.base.util.ImageUtils;
import com.jd.mrd.jdhelp.base.starter.DispatcherExecutor;
import com.jdjr.risk.identity.verify.IdentityVerityCallback;
import com.jdjr.risk.identity.verify.IdentityVerityEngine;

import org.json.JSONException;

/**
 * MrdFlutterFramworksPlugin
 */
public class MrdFlutterFramworksPlugin implements FlutterPlugin, MethodCallHandler, EventChannel.StreamHandler, ActivityAware,
        PluginRegistry.ActivityResultListener {
    //GPS坐标系
    public static final int COORDINATE_TYPE_WGS84 = 0;
    //火星坐标系
    public static final int COORDINATE_TYPE_GCJ02 = 1;
    //获取定位地址
    public static final int COORDINATE_TYPE_ADDRESS = 2;
    private static final String TAG = "MrdFlutterFramworksPlugin";
    private static final String EVENT_CHANNEL = "plugins.flutter.io/mrd_flutter_framworks_event";
    //正式包要改成false
    private static final boolean isTest = false;
    private final static int SYSTEM_PERMISSION_IS_CLOSE = 1;
    private final static int SYSTEM_PERMISSION_IS_OPEN = 2;

    private static final int REQUEST_CODE_LOCATION_SETTINGS = 100;
    private static EventChannel.EventSink globalEventSink;
    private static EventSinkBean eventCache;
    private final Pattern TRACE_PATTERN = Pattern.compile("(#[0-9]+ +[\\S]+)\\.(.+ )\\((package:[\\S]+):([0-9]+)\\)");
    private Activity mActivity;
    private FlutterPluginBinding flutterPluginBinding;
    private ActivityPluginBinding mActivityPluginBinding;
    private Result mediaResult;
    private MRDDialog requestPermissionDialog;
    private MRDDialog grantDialog;
    private JdLocationListener locationListener;

    private LocationListenerExt mSystemLocationListener;

    /**
     * 缓存任务操作车牌
     */
    private static void cacheOperatorVehicleNumber(MethodCall call, Result result) {
        HashMap<String, Object> arguments = call.arguments();
        if (arguments != null && !arguments.isEmpty() && arguments.containsKey("vehicleNumber")) {
            String cacheVehicleNumber = (String) arguments.get("vehicleNumber");
            CommonBase.setPlateNumber(cacheVehicleNumber);
        }
        result.success(true);
    }

    /**
     * 更新司机基础信息
     */
    private static void updateDriverBaseInfo(MethodCall call, Result result) {
        try {
            CarrierDriverBaseInfoDto dto = GsonKtKt.parseObject(new Gson(), call.arguments, CarrierDriverBaseInfoDto.class);
            if (dto != null) {
                UserInfoUtils.saveLoginInfo(dto);
                UserInfoUtils.saveVehicleNumberClear(dto.vehicleNumberClear);
            }
        } catch (Exception e) {
            e.printStackTrace();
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

    /// FlutterPlugin 的两个 方法
    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding binding) {
        flutterPluginBinding = binding;
        MrdFlutterFramworksPlugin mrdFlutterFramworksPlugin = new MrdFlutterFramworksPlugin();
        MethodChannel channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), "mrd_flutter_framworks");
        channel.setMethodCallHandler(this);

        new EventChannel(flutterPluginBinding.getBinaryMessenger(), EVENT_CHANNEL).setStreamHandler(mrdFlutterFramworksPlugin);
    }

    /// activity 生命周期
    @Override
    public void onAttachedToActivity(ActivityPluginBinding activityPluginBinding) {
        mActivity = activityPluginBinding.getActivity();
        mActivityPluginBinding = activityPluginBinding;
        mActivityPluginBinding.addActivityResultListener(this);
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

        // 防止内存泄漏, 那么在 onDetachedFromActivity 尝试再次停止
        LocationListenerExt systemLocationListener = mSystemLocationListener;
        if (systemLocationListener != null) {
            systemLocationListener.quitSafely();
            mSystemLocationListener = null;
        }
    }

    private boolean isJY(String packageName) {
        return "com.jd.mrd.driver".equals(packageName) || "com.jd.mrd.individual_driver_example".equals(packageName);
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    }

    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
        String methodName = call.method;

        Log.d("mrd_flutter_framworks: ", " channel method call: " + methodName + " -> " + call.arguments);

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
                    result.success("");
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
                    result.success("");
                } else {
                    result.success(a2);
                }
                return;
            case "getLoginName":
                result.success(CommonBase.getLoginName());
                return;
            case "getDriverType":
                result.success(CommonBase.getDriverType());
                return;
            case "updateDriverType":
                CommonBase.setDriverType(call.arguments());
                result.success(true);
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
            case "getLastName":
                result.success(getDriverLastName());
                return;
            case "getCarrierTeamName":
                result.success(CommonBase.getCarrierTeamName());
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
            // 缓存任务操作车牌
            case "cacheOperatorVehicleNumber":
                cacheOperatorVehicleNumber(call, result);
                return;
            // 获取缓存的任务操作车牌
            case "getOperatorVehicleNumber":
                result.success(CommonBase.getPlateNumber());
                return;
            case "getUserName":
                result.success(LoginUtils.getHelper(mActivity.getApplication(), UUID.readDeviceUUIDBySync(mActivity)).getUserAccount());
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
                        map.put("carrierName", dto.carrierName);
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
                getInstalledMap(result);
                return;
            }
            case "getDeviceInfo":
                getDeviceInfo(result);
                return;
            case "getFilesPath":
                result.success(mActivity == null ? "" : mActivity.getFilesDir().getAbsolutePath());
                return;
            case "getVersionName":
                result.success(mActivity == null ? "3.9.0.0" : CommonUtil.getAppVersionName());
                return;
            case "getVersionCode":
                result.success(mActivity == null ? 39000 : CommonUtil.getAppVersionCode(mActivity));
                break;
            case "router":
                router(call, result);
                return;
            case "login":
                login(call, result);
                return;
            case "logout":
                if (isTest) return;
                logout(call, result);
                return;
            // 检查更新-通过mPass检测是否有新版本并提示升级
            case "checkAppVersions":
                JDUpgradeUtil.checkUpdate();
                result.success(true);
                return;
            // 升级APP版本-进入升级提示页面，展示最新二维码和升级按钮
            case "upgradeAppVersion":
                upgradeAppVersion(call, result);
                result.success(true);
                break;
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
                if (mActivity == null) {
                    return;
                }
                String packageName = mActivity.getPackageName();
                String crashMessage = call.argument("crash_message");
                String crashDetail = call.argument("crash_detail");
                Map<String, String> extraInfo = getMapStringString(call, "exInfo");
                Throwable throwable = createThrowable(crashMessage, crashDetail);
                // 京驿
                if ("com.jd.mrd.driver".equals(packageName) || "com.jd.mrd.individual_driver_example".equals(packageName)) {
                    JdCrashReport.postFlutterException(throwable,
                            "individual_driver_module", CommonUtil.getAppVersionName(), extraInfo);
                }
                // 京管家
                else {
                    JdCrashReport.postFlutterException(throwable,
                            "jdhelp_flutter_module", CommonUtil.getAppVersion(mActivity), extraInfo);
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
                    String resultNumber = call.argument("result");
                    String finalPhone = TextUtils.isEmpty(phoneNumber) ? resultNumber : phoneNumber;

                    if (TextUtils.isEmpty(finalPhone)) {
                        ToastUtilKt.showMessage("电话号码为空");
                        return;
                    }

                    // 使用 ACTION_DIAL 替代直接拨打电话，避免触发 TelephonyManager 的系统 Bug
                    // ACTION_DIAL 不需要 CALL_PHONE 权限，更加安全
                    safeCallPhone(finalPhone);
                } catch (Throwable e) {
                    Log.e(TAG, "callPhone error: " + e.getMessage(), e);
                    ToastUtilKt.showMessage("拨打电话失败");
                }
                return;
            case "requestLocationPermission":
                requestLocationPermission(call, result);
                return;
            case "requestPhoneStatePermission":
                //目前target>=29，安卓10及以上，READ_PHONE_STATE不用申请了，反正拿不到设备信息
                if (Build.VERSION.SDK_INT >= 29) {
                    result.success(true);
                    return;
                }
                requestPhoneStatePermission(result);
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
                    ToastUtilKt.showMessage(toastContent);
                }
                result.success(true);
                return;
            case "closeApp":
                UserAnalysis.onAppExiting(mActivity);
                result.success(true);
                return;
            case "openWXMiniProgram":
                openWXMiniProgram(call, result);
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
                jumpCommonWebView(call, result);
                break;
            case "mediaUploadRes":
                String errMsg = call.argument("errMsg");
                String videoUrl = call.argument("url");
                String imgPath = call.argument("imgPath");
                handleMediaUpload(errMsg, videoUrl, imgPath);
                break;
            case "getVehicleNumberClear":
                result.success(UserInfoUtils.getVehicleNumberClear());
                break;
            case "updateDriverBaseInfo":
                updateDriverBaseInfo(call, result);
                break;
            case "afterSaleSuccess":
                onAfterSaleSuccess(result);
                break;
            case "getServerHttpDnsConfig":
                getServerHttpDnsConfig(result);
                break;
            case "getLocalHttpDnsConfig":
                getLocalHttpDnsConfig(call, result);
                break;
            case "updateLocalHttpDnsConfig":
                updateLocalHttpDnsConfig(call, result);
                break;
            case "updateServerHttpDnsConfig":
                updateServerHttpDnsConfig(call, result);
                break;
            case "getIpListByHost":
                getIpListByHost(call, result);
                break;
            case "showHttpHeaderFloat":
                showHttpHeaderFloat();
                break;

            case "getColorGateWayHeader":
                Map<String, String> map = new HashMap<>();
                // 从CommonBase获取已存储的HTTP头部信息
                String headerJson = CommonBase.getHttpHeader();
                if (headerJson != null && !headerJson.isEmpty()) {
                    try {
                        JSONObject jsonObject = JSON.parseObject(headerJson);
                        // 将JSON对象转换为HeaderItem列表
                        for (Map.Entry<String, Object> entry : jsonObject.entrySet()) {
                            map.put(entry.getKey(), entry.getValue().toString());
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }

                result.success(map);
                break;

            case "updateCommonFunctionConfig":
                updateCommonFunctionConfig(call);
                break;

            case "cacheTrainVehicleNumber":
                HashMap<String, Object> arg = call.arguments();

                if (arg == null) {
                    result.success(null);
                    return;
                }
                String vehicleNumber = (String) arg.get("vehicleNumber");
                CommonBase.setTrainVehicleNumber(vehicleNumber);
                break;
            case "updatePhotoTakeConfigEnable":
                updatePhotoTakeConfigEnable(call, result);
                break;

            case "Flutter_create":
                HashMap<String, Object> args = call.arguments();
                if (args == null) {
                    result.success(null);
                    return;
                }
                String page_name = (String) args.get("page_name");

                result.success(null);
                break;
            case "Flutter_destroy":
                HashMap<String, Object> args1 = call.arguments();

                if (args1 == null) {
                    result.success(null);
                    return;
                }
                String pageName = (String) args1.get("page_name");

                result.success(null);
                break;
            case "compressPhoto":
                compressPhoto(call, result);
                break;
            case "reqJumpToken":
                reqJumpToken(call, result);
                break;
            case "faceCheckByWebPage":
                faceCheckByWebPage(call, result);
                break;
            case "sendScanResult":
                onReceiveScanResult(call, result);
                break;
            default:
                result.notImplemented();
        }
    }
    private void onReceiveScanResult(MethodCall call, Result result) {
        Map<String, Object> arguments = call.arguments();
        if (arguments == null) {
            result.success(false);
            return;
        }
        String scanResult = (String) arguments.get("code");

        EventResponseBean eventResponseBean = new EventResponseBean();
        eventResponseBean.setMsgCode("101");
        eventResponseBean.setData(scanResult);
        EventBus.getDefault().post(eventResponseBean);

        result.success(true);
    }

    /**
     * 安全拨打电话
     *
     * 使用 ACTION_DIAL 打开系统拨号界面，避免直接拨打电话导致的系统 Bug
     * ACTION_DIAL 优点：
     * 1. 不需要 CALL_PHONE 权限
     * 2. 不会触发 TelephonyManager 的系统 Bug
     * 3. 用户可以看到号码并确认拨出
     * 4. 适用于所有 Android 版本
     *
     * @param phoneNumber 电话号码
     */
    private void safeCallPhone(String phoneNumber) {
        if (mActivity == null) {
            Log.e(TAG, "safeCallPhone: activity is null");
            return;
        }

        try {
            Intent intent = new Intent(Intent.ACTION_DIAL);
            intent.setData(Uri.parse("tel:" + phoneNumber));

            // 检查设备是否支持拨打电话
            if (intent.resolveActivity(mActivity.getPackageManager()) != null) {
                mActivity.startActivity(intent);
            } else {
                Log.w(TAG, "safeCallPhone: No activity found to handle dial intent");
                ToastUtilKt.showMessage("设备不支持拨打电话功能");
            }
        } catch (Exception e) {
            Log.e(TAG, "safeCallPhone error: " + e.getMessage(), e);
            ToastUtilKt.showMessage("拨打电话失败");
        }
    }

    /**
     * webview人脸核验
     * @param call
     * @param result
     */
    private void faceCheckByWebPage(MethodCall call, Result result) {
        Map<String, Object> arguments = call.arguments();
        if (arguments == null) {
            result.success(null);
            return;
        }
        String data = (String) arguments.get("data");
        if (TextUtils.isEmpty(data)) {
            result.success(null);
            return;
        }
        IdentityVerityEngine.getInstance().checkIdentityVerity(mActivity, null, data, new IdentityVerityCallback() {
            @Override
            public void onVerifyResult(int i, String s, String s1, Bundle bundle, String s2) {

                try {
                    String jsonData = JSON.parseObject(s2).toJSONString();
                    result.success(jsonData);
                } catch (Exception e) {
                    result.success(null);
                }
            }
        });
    }


    /**
     * 同步h5登录态
     * @param call
     * @param result
     */
    private void reqJumpToken(MethodCall call, Result result) {
        Map<String, Object> arguments = call.arguments();
        if (arguments == null) {
            result.success(null);
            return;
        }
        String url = (String) arguments.get("url");
        if (TextUtils.isEmpty(url)) {
            result.success(null);
            return;
        }
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("action", "to");
        jsonObj.put("to", url);

        LoginUtils.getHelper(MrdApplication.getInstance(), UUIDUtil.getUUID()).reqJumpToken(
                jsonObj.toString(),
                new OnDataCallback<ReqJumpTokenResp>() {
                    @Override
                    public void onSuccess(ReqJumpTokenResp reqJumpTokenResp) {
                        if (reqJumpTokenResp != null && !TextUtils.isEmpty(reqJumpTokenResp.getUrl()) && !TextUtils.isEmpty(reqJumpTokenResp.getToken())) {
                            String tempUrl = "";
                            try {
                                tempUrl = URLEncoder.encode(url, "utf-8");
                            } catch (UnsupportedEncodingException e) {
                                e.printStackTrace();
                                result.success(null);
                                return;
                            }

                            StringBuilder sb = new StringBuilder();
                            sb.append(reqJumpTokenResp.getUrl())
                                    .append("?")
                                    .append("wjmpkey=")
                                    .append(reqJumpTokenResp.getToken())
                                    .append("&to=")
                                    .append(tempUrl);
                            String newUrl = sb.toString();
                            LogUtils.iWithTag("WebviewLoginUtils", "webViewUrl: " + newUrl);
                            result.success(newUrl);
                        } else {
                            result.success(null);
                        }
                    }

                    @Override
                    public void onError(ErrorResult errorResult) {
                        LogUtils.eWithTag("WebviewLoginUtils", "onError: " + (errorResult != null ? errorResult : "null"));
                        result.success(null);
                    }

                    @Override
                    public void onFail(FailResult failResult) {
                        LogUtils.eWithTag("WebviewLoginUtils", "onFail: " + (failResult != null ? failResult.getMessage() : "null"));
                        result.success(null);
                    }
                });
    }


    /**
     * 跳转公共的 WebView 页面
     *
     * 此方法用于从 Flutter 端调用，启动 Android 原生的 WebView 页面来显示指定的 URL。
     * 支持传递 Cookie 信息以保持用户会话状态。
     *
     * @param call Flutter 方法调用对象，包含以下参数：
     *             - "url" (String): 必需参数，要在 WebView 中加载的目标 URL
     *             - "cookie" (Map<String, Object>): 可选参数，要设置的 Cookie 信息
     * @param result Flutter 回调结果对象，用于向 Flutter 端返回执行结果
     *
     * 调用示例（Flutter 端）：
     * await platform.invokeMethod('jumpCommonWebView', {
     *   'url': 'https://example.com',
     *   'cookie': {'sessionId': 'abc123', 'userId': '456'}
     * });
     *
     * 注意事项：
     * - 如果 call 参数为 null，方法会返回 false 并终止执行
     * - URL 参数不能为空，否则返回 false
     * - Cookie 参数会进行类型检查，只有 Map 类型才会被处理
     * - 只有 String 类型的 key 才会被添加到 Cookie 中
     * - 实际的页面跳转由 jumpWebActivity 方法执行，该方法会启动 CommonMrdWebActivity
     * - 成功启动后返回 true，失败返回 false
     */
    private void jumpCommonWebView(MethodCall call, Result result) {
        // 参数校验：确保方法调用对象不为空
        if (call == null) {
            result.success(false);
            return;
        }

        // 提取目标 URL 参数并进行非空校验
        // 跳转 url 不能为空哈
        String jumpUrl = call.argument("url");
        if (TextUtils.isEmpty(jumpUrl)) {
            result.success(false);
            return;
        }

        // 提取 Cookie 参数（可能为任意类型的 Object）
        Object cookieO = call.argument("cookie");

        // 初始化 Cookie Map，使用泛型确保类型安全
        Map<String, Object> cookie = new HashMap<>();

        // 类型检查和安全处理：只有当 cookieO 不为空且是 Map 类型时才进行处理
        if (cookieO != null && cookieO instanceof Map) {
            // 获取原始 Map 对象
            @SuppressWarnings("unchecked")
            Map<Object, Object> cookieMap = (Map<Object, Object>) cookieO;

            // 遍历原始 Map，只添加 String 类型的 key 到目标 Cookie Map 中
            // 这样可以避免类型转换异常，确保 Cookie 的 key 都是字符串类型
            cookieMap.forEach((key, value) -> {
                if (key instanceof String) {
                    cookie.put((String) key, String.valueOf(value));
                }
            });
        }

        // 调用实际的跳转方法，启动 WebView Activity
        jumpWebActivity(jumpUrl, cookie);

        // 返回成功结果给 Flutter 端
        result.success(true);
    }

    /**
     * 图片压缩
     * @param call
     * @param result
     */
    private void compressPhoto(MethodCall call, Result result) {
        Map<String, Object> arguments = call.arguments();
        if (arguments == null) {
            result.success(null);
            return;
        }
        String path = (String) arguments.get("path");
        if (TextUtils.isEmpty(path)) {
            result.success(null);
            return;
        }
        DispatcherExecutor.getCPUExecutor().submit(new Runnable() {
            @Override
            public void run() {
                File compressRootPath = new File(mActivity.getExternalFilesDir(null), "tmp");
                if (!compressRootPath.exists()) {
                    compressRootPath.mkdirs();
                }
                File compressFile = new File(compressRootPath, "compress_tmp" + System.currentTimeMillis() + "_img.jpg");
                String compressResult = ImageUtils.compressImagePath(compressFile.getAbsolutePath(), path);
                LogUtils.d("updatePicture compressResult = " + compressResult);

                if (compressResult == null || compressResult.isEmpty()) {
                    result.success(null);
                    return;
                }
                result.success(compressFile.getAbsolutePath());
            }
        });

    }

    /**
     * 更新图片拍摄的开关
     * @param call
     * @param result
     */
    private void updatePhotoTakeConfigEnable(MethodCall call, Result result) {
        Map<String, Object> arguments = call.arguments();
        if (arguments == null) {
            return;
        }
        Log.d("mrd_flutter_framworks: ", "updatePhotoTakeConfigEnable: start");
        String key = (String) arguments.get("key");
        Log.d("mrd_flutter_framworks: ", "updatePhotoTakeConfigEnable key -> " + key);
        if (TextUtils.isEmpty(key)) {
            return;
        }
        if (!"photoTakeEnable".equals(key)) {
            return;
        }

        Boolean photoTakeEnable = (Boolean) arguments.get("value");
        Log.d("mrd_flutter_framworks: ", "updatePhotoTakeConfigEnable value -> " + photoTakeEnable);
        if (photoTakeEnable == null) {
            return;
        }
        // 保存起来
        CommonBase.updatePhotoTakeConfigEnable(photoTakeEnable);
        Log.d("mrd_flutter_framworks: ", "updatePhotoTakeConfigEnable end");
    }

    private void updateCommonFunctionConfig(MethodCall call) {
        Map<String, Object> arguments = call.arguments();
        if (arguments == null) {
            return;
        }
        Integer usePickFrame = (Integer) arguments.get("usePickFrame");
        if (usePickFrame != null) {
            CommonFunctionConfig.INSTANCE.updateUsePickFrame(usePickFrame);
        }
    }

    /**
     * 显示请求头悬浮窗
     */
    private void showHttpHeaderFloat() {
        if (!CommonBase.isOnline()) {
            FloatingWindowManager.INSTANCE.show(
                    mActivity
            );
        }
    }


    /**
     * 通过原生获取HttpDns解析Host后的结果
     */
    private void getIpListByHost(MethodCall call, Result result) {
        Map<String, Object> arguments = call.arguments();
        if (arguments == null) {
            result.success(null);
            return;
        }
        String host = (String) arguments.get("host");
        IpModel ipModel = JDHttpDnsToolkit.getInstance().getIpModelByHost(host);
        ArrayList<String> ipList = new ArrayList<>();
        if (ipModel != null) {
            if (!TextUtils.isEmpty(ipModel.master)) {
                ipList.add(ipModel.master);
            }
            if (!TextUtils.isEmpty(ipModel.masterV2)) {
                ipList.add(ipModel.masterV2);
            }
            if (ipModel.v4 != null && ipModel.v4.length > 0) {
                ipList.addAll(Arrays.asList(ipModel.v4));
            }
            if (ipModel.v6 != null && ipModel.v6.length > 0) {
                ipList.addAll(Arrays.asList(ipModel.v6));
            }
        }
        result.success(ipList);
    }

    /**
     * 更新本地HttpDns配置信息，同时更新到变量中
     */
    private void updateLocalHttpDnsConfig(MethodCall call, Result result) {
        Map<String, Object> arguments = call.arguments();
        if (arguments == null) {
            result.success(false);
            return;
        }
        String key = (String) arguments.get("key");
        Boolean value = (Boolean) arguments.get("value");
        if (TextUtils.equals(key, "httpDnsRootEnable")) {
            AppHttpParam.INSTANCE.setLocalHttpDnsRootEnable(value);
            CommonBase.getJdSharedPreferences().edit().putBoolean(key, value).apply();
            result.success(true);
            return;
        }
        result.success(false);
    }

    /**
     * 获取本地HttpDns配置信息
     */
    private void getLocalHttpDnsConfig(MethodCall call, Result result) {
        Map<String, Object> arguments = call.arguments();
        if (arguments == null) {
            result.success(false);
            return;
        }
        String key = (String) arguments.get("key");
        if (TextUtils.equals(key, "httpDnsRootEnable")) {
            result.success(AppHttpParam.INSTANCE.getLocalHttpDnsRootEnable());
            return;
        }

        result.success(false);
    }

    /**
     * 更新远端配置信息到原生变量
     */
    private void updateServerHttpDnsConfig(MethodCall call, Result result) {
        Map<String, Object> arguments = call.arguments();
        if (arguments == null) {
            result.success(false);
            return;
        }
        String key = (String) arguments.get("key");
        Boolean value = (Boolean) arguments.get("value");
        if (TextUtils.equals(key, "httpDnsRootEnable")) {
            AppHttpParam.INSTANCE.setServerHttpDnsRootEnable(value);
            result.success(true);
            return;
        }
        result.success(false);
    }

    /**
     * 获取服务器HttpDns配置信息
     */
    private void getServerHttpDnsConfig(Result result) {
        Map<String, Boolean> map = new HashMap<>();
        map.put("httpDnsRootEnable", AppHttpParam.INSTANCE.getServerHttpDnsRootEnable());
        result.success(map);
    }

    // 获取司机姓氏
    private String getDriverLastName() {
        String realName = CommonBase.getPersonalRealName();
        if (TextUtils.isEmpty(realName)) {
            return "";
        } else {
            return realName.substring(0, 1);
        }
    }

    private void getInstalledMap(Result result) {
        CartonThreadPool.getInstance().getExecutor().execute(new Runnable() {
            @Override
            public void run() {
                try {
                    List<PackageInfo> packageInfos = MapUtils.getPackageInfo(mActivity);
                    Map<String, Boolean> map = new HashMap<>();
                    map.put("baidu", MapUtils.checkBaiDuMapIsInstalled(packageInfos));
                    map.put("gaode", MapUtils.checkGaoDeMapIsInstalled(packageInfos));
                    map.put("tencent", MapUtils.checkTencentMapIsInstalled(packageInfos));
                    result.success(map);
                } catch (Exception ignore) {
                }
            }
        });
    }

    private void handleMediaUpload(String errMsg, String url, String imgPath) {
        if (mActivity == null) {
            return;
        }
        Intent intent = new Intent();
        intent.putExtra("errMsg", errMsg);
        intent.putExtra("url", url);
        intent.putExtra("imgPath", imgPath);
        mActivity.setResult(Activity.RESULT_OK, intent);
        mActivity.finish();
    }

    private void onAfterSaleSuccess(Result result) {
        mActivity.setResult(Activity.RESULT_OK);
        mActivity.finish();
        result.success(true);
    }

    //后面用router吧。。
    private void jumpWebActivity(String url, Map cookie) {
        try {
            Intent intent = new Intent(mActivity, Class.forName("com.jd.mrd.jdhelp.deliveryfleet.h5.CommonMrdWebActivity"));
            intent.putExtra("url", url);
            if (cookie != null && !cookie.isEmpty() && cookie instanceof Serializable) {
                intent.putExtra("cookie", (Serializable) cookie);
            }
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
            ToastUtilKt.showMessage("您还没有安装微信");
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
                    Integer roleType = CommonBase.getDriverType();
                    if (CommonBase.isJyApp() && roleType != null && roleType == RoleTypeConstants.JD_DRIVER) {
                        pvInterfaceParam.pin = CommonBase.getErp();
                    } else {
                        pvInterfaceParam.pin = CommonBase.getKeyPin();
                    }
                    LogUtils.vWithTag("track", "pin = " + CommonBase.getKeyPin());
                    LogUtils.vWithTag("track", "page_name = " + pvInterfaceParam.page_name);
                    LogUtils.vWithTag("track", "carrier name = " + pvInterfaceParam.map.get("carrier_name"));
                    LogUtils.vWithTag("track", "carrier code = " + pvInterfaceParam.map.get("carrier_code"));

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
            Integer roleType = CommonBase.getDriverType();
            if (CommonBase.isJyApp() && roleType != null && roleType == RoleTypeConstants.JD_DRIVER) {
                clickInterfaceParam.pin = CommonBase.getErp();
            } else {
                clickInterfaceParam.pin = CommonBase.getKeyPin();
            }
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

    /**
     * 登录channel 京驿京管家公用
     */
    private void login(MethodCall call, Result result) {
        if (mActivity == null) {
            result.success(true);
            return;
        }
        // 京驿
        if (isJY(mActivity.getPackageName())) {
            DriverApp2LoginActivityEvent event = new DriverApp2LoginActivityEvent();
            EventBus.getDefault().post(event);
            result.success(true);
        }
    }

    /**
     * 登出channel 京驿京管家公用
     */
    private void logout(MethodCall call, Result result) {
        if (mActivity == null) {
            result.success(true);
            return;
        }
        // 京驿
        if (isJY(mActivity.getPackageName())) {
            LogUtils.iWithTag("driver app", "driver app mrd logout");
            HashMap<String, Object> arguments = call.arguments();
            boolean promptLoginStateInvalid = (Boolean) arguments.get("promptLoginStateInvalid");
            UserInfoUtils.clearLoginInfoAndJumpToLogin(promptLoginStateInvalid);
            JdCrashReport.updateUserId("");
            // 京驿退出登录，没调登录 SDK 的接口
            LoginUtils.getHelper(mActivity.getApplication()).exitLogin();
            com.jd.mrd.location.LocationManager.setupUserId("");
            Sentry.updateAccountId("");
            result.success(true);
        }
        // 京管家
        else {
            jgjLogout();
        }
    }

    private void jgjLogout() {
        LoginUtils.getHelper(mActivity.getApplication()).exitLogin();
        com.jd.mrd.location.LocationManager.setupUserId("");
        CommonBase.setDriverName("");
        CommonBase.setDriverCode("");
        CommonBase.setAccountName("");
        CommonBase.setLoginName("");
        JDPushManager.unbindPin(mActivity, CommonBase.getKeyPin());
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
            ToastUtilKt.showMessage("手机系统暂无不支持打开此文件");
        } finally {
            result.success(true);
        }
    }

    public void openOSSettingPage(Result result) {
        try {
            Intent intent = new Intent().setAction("android.settings.APPLICATION_DETAILS_SETTINGS").setData(Uri.fromParts("package", mActivity.getPackageName(), null));
            mActivity.startActivity(intent);
        } catch (Exception e) {
            ToastUtilKt.showMessage("打开系统界面失败");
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
        Map<Object, Object> locationExtraMap;
        HashMap<String, Object> arguments = call.arguments();
        if (arguments != null && !arguments.isEmpty()) {

            if (arguments.containsKey("openDialog")) {
                openDialog = (boolean) arguments.get("openDialog");
            }

            // 获取定位的额外参数
            Object locationExtra = arguments.get("locationExtra");
            if (locationExtra instanceof Map) {
                locationExtraMap = (Map<Object, Object>) locationExtra;
            } else {
                locationExtraMap = null;
            }
        } else {
            locationExtraMap = null;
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
            startLocation(coordinateType, locationExtraMap);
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
                    .onGranted(p1 -> startLocation(coordinateType, locationExtraMap))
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
                                    ToastUtilKt.showMessage("打开系统界面失败");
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

    private void startLocationWithSystem(HashMap<String, Object> hashMap, Result result) {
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
        mSystemLocationListener = new LocationListenerExt("systemLocationListener") {
            @Override
            public void onLocationChanged(@NonNull Location location) {
                Log.i(TAG, "startLocationWithSystem: " + location);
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
                            Log.i(TAG, "result: " + result.hashCode());
                            result.success(hashMap);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }

                    @Override
                    public void onFailure(int i, String s, Throwable throwable) {
                        systemLocationFail(hashMap, result);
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

        if (locationManager.isProviderEnabled(LocationManager.NETWORK_PROVIDER)) {
            safeRequestLocationUpdates(locationManager, LocationManager.NETWORK_PROVIDER,
                    0, 0, mSystemLocationListener);
        } else if (locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER)) {
            safeRequestLocationUpdates(locationManager, LocationManager.GPS_PROVIDER,
                    0, 0, mSystemLocationListener);
        } else {
            systemLocationFail(hashMap, result);
        }
    }

    private void safeRequestLocationUpdates(LocationManager locationManager, String provider,
                                            long minTimeMs, float minDistanceM,
                                            LocationListenerExt listener) {
        if (listener != null) {
            locationManager.requestLocationUpdates(provider, minTimeMs, minDistanceM, listener,
                    listener.getLooper());
        }
    }

    private void systemLocationFail(HashMap<String, Object> hashMap, Result result) {
        hashMap.put("code", 0);
        reportLocationError("system onFailure");
        try {
            result.success(hashMap);
        } catch (Exception e) {
            e.printStackTrace();
        }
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

    private void startLocation(int coordinateType, Map locationExtraMap) {
        //单次定位
        if (coordinateType == COORDINATE_TYPE_ADDRESS) {
            com.jd.mrd.location.LocationManager.startSingleLocationWithAddress(locationExtraMap, locationListener);
        } else {
            com.jd.mrd.location.LocationManager.startSingleLocationWithDriverApp(locationExtraMap, locationListener);
        }
    }

    private void sendLocationApplyDenied() {
        EventSinkBean eventSinkBean = new EventSinkBean();
        eventSinkBean.moduleName = "locationApplyDenied";
        sendEventToFlutter(eventSinkBean);
    }

    private void requestLocationPermission(MethodCall call, Result result) {
        if (!AndPermission.hasPermissions(mActivity, Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION)) {
            HashMap<String, String> arguments = call.arguments();
            // 有提示次数限制，若已设置不在提示
            if (arguments.containsKey("hasTimesLimit") && "1".equals(arguments.get("hasTimesLimit"))) {
                // 每24小时提示一次
                if (Math.abs(System.currentTimeMillis() - CommonBase.getLastLocationTipTime()) < 24 * 60 * 60 * 1000) {
                    sendLocationApplyDenied();
                    return;
                }
            }
            if (CommonBase.isLocationApplyDeny()) {
                sendLocationApplyDenied();
                return;
            }
            final MRDDialog dialog = MRDDialogFactory.getInstance().createJdDialogWithStyle1(
                    mActivity, "京驿货车APP想要访问您的一些权限，为您提供更好的体验服务",
                    "京驿想访问您的定位权限，为您推荐附近合适的货源以及在任务执行过程中校验必要的在途节点", "拒绝",
                    "同意");
            dialog.setOnLeftButtonClickListener(v -> {
                CommonBase.setDenyLocationApply(true);
                sendLocationApplyDenied();
                dialog.dismiss();
            });
            dialog.setOnRightButtonClickListener(v -> {
                dialog.dismiss();
                requestPermissionInternal(result,
                        "位置权限使用说明", "获取您的位置信息为您推荐周边货源",
                        "定位", Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION);
            });
            if (!mActivity.isFinishing()) {
                dialog.show();
                CommonBase.setLastLocationTipTime();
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
                requestPermissionInternal(result, "设备信息权限使用说明", "获取您的设备信息为您完成服务推送。",
                        "电话", Permission.READ_PHONE_STATE);
            });
            if (!mActivity.isFinishing()) {
                dialog.show();
            }
        }
    }

    @SuppressLint("WrongConstant")
    private void requestPermissionInternal(Result result, String remindTitle, String remindContent,
                                           String permissionName, String... permissions) {
        if (mActivity == null) {
            result.success(true);
            return;
        }

        PermissionRemindUtil.showTopPopup(mActivity, remindTitle, remindContent);
        AndPermission.with(mActivity)
                .runtime()
                .permission(permissions)
                .onGranted(p1 -> {
                    if (mActivity == null) {
                        return;
                    }

                    PermissionRemindUtil.removeTopPopup(mActivity);
                    if (p1.contains(Permission.ACCESS_FINE_LOCATION) && p1.contains(Permission.ACCESS_COARSE_LOCATION)) {
                        if (mActivity == null) {
                            result.success(true);
                            return;
                        }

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
                    if (mActivity == null) {
                        return;
                    }

                    PermissionRemindUtil.removeTopPopup(mActivity);
                    if (mActivity != null && AndPermission.hasAlwaysDeniedPermission(mActivity, permissions)) {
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
                                ToastUtilKt.showMessage("打开系统界面失败");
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

    private void getDeviceInfo(Result result) {
        Map<String, Object> map = new HashMap<>();
        map.put("deviceId", UUIDUtil.getUUID());
        result.success(map);
    }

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
    public boolean isOPenGPS() {
        LocationManager locationManager
                = (LocationManager) mActivity.getSystemService(Context.LOCATION_SERVICE);
        // 通过GPS卫星定位，定位级别可以精确到街（通过24颗卫星定位，在室外和空旷的地方定位准确、速度快）
        boolean gps = locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER);
        // 通过WLAN或移动网络(3G/2G)确定的位置（也称作AGPS，辅助GPS定位。主要用于在室内或遮盖物（建筑群或茂密的深林等）密集的地方定位）
        boolean network = locationManager.isProviderEnabled(LocationManager.NETWORK_PROVIDER);
        return gps || network;
    }

    //跳转定位设置页面
    public void jumpGPSSetting() {
        //跳转到设置页面让用户自己手动开启
        Intent locationIntent = new Intent(Settings.ACTION_LOCATION_SOURCE_SETTINGS);
        mActivity.startActivityForResult(locationIntent, REQUEST_CODE_LOCATION_SETTINGS);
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
                .guideMessage("")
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
            mediaResult = null;
            return false;
        }
        return false;
    }

    /**
     * 定位监听的一个扩展, 具备 HandlerThread 的能力, 并在 onLocationChanged 中停止
     * 在定位发送改变的时候会自动退出 looper, 所以是一次性
     */
    private static abstract class LocationListenerExt extends HandlerThread implements LocationListener {

        public LocationListenerExt(String name) {
            super(name);
            // new 出来就开启线程
            start();
        }

        @CallSuper
        @Override
        public void onLocationChanged(@NonNull Location location) {
            // 如果有定位数据发生改变的话, 则停止线程
            quitSafely();
        }
    }

    /**
     * 获取 call 中 Map<String,String> 类型的参数
     *
     * @param call Flutter携带数据源
     * @param key  参数名
     * @return 返回 Map<String,String> 类型的参数
     */
    private Map<String, String> getMapStringString(@NonNull MethodCall call, String key) {
        try {
            Map<String, String> result = call.argument(key);
            if (result == null) {
                return new HashMap<>();
            }
            return result;
        } catch (ClassCastException e) {
            Log.e("MrdFlutterFramworks", "参数 " + key + " 类型转换失败: " + e.getMessage());
            return new HashMap<>();
        } catch (Exception e) {
            Log.e("MrdFlutterFramworks", "获取参数 " + key + " 时发生异常: " + e.getMessage());
            return new HashMap<>();
        }
    }

    /**
     * 更新APP版本
     */
    private void upgradeAppVersion(MethodCall call, Result result) {
        String remindText = "请更新最新版本";
        Map<String, Object> arguments = call.arguments();
        if (arguments == null || mActivity == null) {
            ToastUtilKt.showMessage(remindText);
            return;
        }
        Integer appId = (Integer) arguments.get("appId");
        if (appId == null) {
            ToastUtilKt.showMessage(remindText);
            return;
        }
        if (appId == CommonBase.DRIVER_APP_ID) {
            AppStoreUtils.openMarket(mActivity, BaseConstants.PACKAGE_NAME);
        } else {
            ToastUtilKt.showMessage(remindText);
        }
    }
}