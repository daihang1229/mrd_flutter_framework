package android.src.main.java.com.jd.mrd.mrd_flutter_framworks.utils;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.widget.Toast;

public final class AppStoreUtils {

    /**
     * 打开应用商店
     */
    public static void openMarket(Activity activity, String packageName) {
        String deviceBrand = Build.BRAND;
        try {
            Uri uri;
            if ("XIAOMI".equalsIgnoreCase(deviceBrand)) {
                // 小米手机特殊处理，跳转到网页应用商店
                uri = Uri.parse("https://app.mi.com/details?id=" + packageName);
            } else {
                // 其他手机跳转到应用市场并指定应用包名
                uri = Uri.parse("market://details?id=" + packageName);
            }
            Intent intent = new Intent(Intent.ACTION_VIEW, uri);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity.startActivity(intent);
        } catch (Exception e) {
            // 若无应用市场，弹窗提示升级
            Toast.makeText(activity, "请前往应用市场下载更新最新版本", Toast.LENGTH_SHORT).show();
        }
    }
}