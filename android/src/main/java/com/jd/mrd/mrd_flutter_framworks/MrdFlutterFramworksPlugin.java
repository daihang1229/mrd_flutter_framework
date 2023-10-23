package com.jd.mrd.mrd_flutter_framworks;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.text.TextUtils;

import androidx.annotation.NonNull;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;

import com.jd.mrd.jdhelp.base.util.CommonBase;
import com.jd.mrd.jdhelp.base.util.UUIDUtil;
import com.jd.mrd.mrdAndroidlogin.util.CommonUtil;
import com.jd.mrd.mrdAndroidlogin.util.LoginUtils;
import com.jd.mrd.mrd_flutter_framworks.utils.speak.TTSUtil;
import com.jd.mrd.mrdframework.core.MrdApplication;
import com.jingdong.jdma.JDMA;
import com.jingdong.jdma.minterface.ClickInterfaceParam;
import com.jingdong.jdma.minterface.ExposureInterfaceParam;
import com.jingdong.jdma.minterface.PvInterfaceParam;
import com.jingdong.sdk.jdcrashreport.JdCrashReport;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.plugin.common.PluginRegistry.Registrar;

import java.util.HashMap;
import java.util.Map;

/**
 * MrdFlutterFramworksPlugin
 */
public class MrdFlutterFramworksPlugin implements FlutterPlugin, MethodCallHandler, ActivityAware {

    private static MethodChannel channel;

    private Activity mActivity;


    /**
     * Plugin registration.
     */
    public static void registerWith(Registrar registrar) {

        MrdFlutterFramworksPlugin mrdFlutterFramworksPlugin = new MrdFlutterFramworksPlugin();
        channel = new MethodChannel(registrar.messenger(), "mrd_flutter_framworks");
        channel.setMethodCallHandler(mrdFlutterFramworksPlugin);

    }

    /// FlutterPlugin 的两个 方法
    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
        channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), "mrd_flutter_framworks");
        channel.setMethodCallHandler(this);

    }

    ///activity 生命周期
    @Override
    public void onAttachedToActivity(ActivityPluginBinding activityPluginBinding) {
        mActivity = activityPluginBinding.getActivity();

    }

    @Override
    public void onDetachedFromActivityForConfigChanges() {

    }

    @Override
    public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding activityPluginBinding) {
    }

    @Override
    public void onDetachedFromActivity() {
        mActivity = null;
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    }

    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
        String methodName = call.method;
        switch (methodName) {
            case "getDevelopModeType":
                if (CommonBase.isReturnTest()) {
                    result.success(0);
                }
                else {
                    result.success(CommonBase.getDevelopMode() ? 0 : (CommonBase.isPreOnline()
                            ? 1 : 2));
                }
                break;
            case "getReturnTest":
                result.success(CommonBase.isReturnTest() ? 1 : 0);
                break;
            case "getReturnTest":
                result.success(0);
                break;
            case "getPin":
                String pin = LoginUtils.getHelper(MrdApplication.getInstance()).getPin();
                if (TextUtils.isEmpty(pin)) {
                    result.error("pin is empty or null!", null, null);
                } else {
                    result.success(pin);
                }
                break;
            case "getA2":
                String a2 = LoginUtils.getHelper(MrdApplication.getInstance()).getA2();
                if (TextUtils.isEmpty(a2)) {
                    result.error("a2 is empty or null!", null, null);
                } else {
                    result.success(a2);
                }
                break;
            case "getLoginName":
                result.success(CommonBase.getLoginName());
                break;
            case "getAccount":
                result.success(CommonBase.getDriverCode());
                break;
            case "getCarrierCode":
                result.success(CommonBase.getCarrierCode());
                break;
            case "getCarrierName":
                result.success(CommonBase.getCarrierName());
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

            case "getAccountName":
                result.success(CommonBase.getAccountName());
                break;
            case "sendBossPackaging":
                String event = call.argument("result");
                Intent intent = new Intent();
                intent.putExtra("result", event);
                mActivity.setResult(Activity.RESULT_OK, intent);
                mActivity.finish();
                break;

            case "getCid":
                result.success(UUIDUtil.getUUID());
                break;
            case "isMyDriver": // 是否是自营司机
                result.success(CommonBase.getCarrierType() == 1);
                break;
            case "getOrgList":
                result.success(CommonBase.getAuthorityData());
                break;
            case "track":
                if (mActivity != null) {
                    String key = call.argument("track_event_key");
                    ClickInterfaceParam clickInterfaceParam = new ClickInterfaceParam();
                    clickInterfaceParam.event_id = key;
                    clickInterfaceParam.pin = CommonBase.getKeyPin();
                    clickInterfaceParam.page_name = call.argument("page_name");
                    clickInterfaceParam.map = call.argument("page_args");
                    JDMA.sendClickData(mActivity.getApplicationContext(), clickInterfaceParam);
                }
                result.success(true);
                break;
            case "trackBeginPage":
                if (mActivity != null) {
                    try {
                        PvInterfaceParam pvInterfaceParam = new PvInterfaceParam();
                        pvInterfaceParam.page_name = call.argument("page_name");
                        pvInterfaceParam.map = call.argument("page_args");
                        JDMA.sendPvData(mActivity.getApplicationContext(), pvInterfaceParam);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
                result.success(true);
                break;
            case "trackEndPage":
                result.success(true);
                break;

            case "getCommonLineJson":
                result.success(CommonBase.getMatchManageCommonLineJson());
                break;


            case "logout":
                LocalBroadcastManager.getInstance(mActivity).sendBroadcast(new Intent(CommonBase.FLUTTER_EXIT_APP));
                mActivity.finish();
                break;
            case "speak":
                speak(call, result);
                result.success(true);
                break;
            case "putCommonLineJson":
                CommonBase.putMatchManageCommonLineJson(call.argument("json"));
                result.success(0);
                break;
            case "postCatchedException":
                //线上环境才开启
                if (!CommonBase.getDevelopMode() && !CommonBase.isPreOnline()) {
                    String crashDetail = call.argument("crash_detail");
                    Map<String, String> map = new HashMap<>();
                    JdCrashReport.postFlutterException(new Throwable(crashDetail), "jdhelp_flutter_module", CommonUtil.getAppVersion(mActivity), map);
                }
                break;
            case "ongoingPage":
                try {
                    Intent ongoingPageIntent = new Intent(mActivity,
                            Class.forName("com.jd.mrd.jdhelp.deliveryfleet.function.task.view.TaskOngoingDetailActivity"));
                    ongoingPageIntent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    mActivity.startActivity(ongoingPageIntent);
                } catch (ClassNotFoundException e) {
                    e.printStackTrace();
                }
                break;
            case "callPhone":
                try {
                    String phoneNumber = call.argument("phoneNo");
                    Intent Intent = new Intent(android.content.Intent.ACTION_DIAL, Uri.parse("tel:" + phoneNumber));
                    mActivity.startActivity(Intent);
                } catch (Exception e) {
                    e.printStackTrace();
                }

                break;

            default:
                result.notImplemented();
                break;
        }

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
}

