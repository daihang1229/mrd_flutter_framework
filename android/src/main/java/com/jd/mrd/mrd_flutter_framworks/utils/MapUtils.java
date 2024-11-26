package com.jd.mrd.mrd_flutter_framworks.utils;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.text.TextUtils;

import com.jd.mrd.jdhelp.base.util.JDLToastUtils;

import java.util.List;

/**
 * 地图相关
 */
public class MapUtils {
    public static final String BAIDU_MAP_TAG = "baidu";// 百度地图
    public static final String GAODE_MAP_TAG = "gaode";// 高德地图
    public static final String TENCENT_MAP_TAG = "tencent";// 腾讯地图

    public static final String PN_GAODE_MAP = "com.autonavi.minimap";// 高德地图包名
    public static final String PN_BAIDU_MAP = "com.baidu.BaiduMap"; // 百度地图包名
    public static final String PN_TENCENT_MAP = "com.tencent.map"; // 腾讯地图包名

    /**
     * 查看是否安装高德地图
     *
     * @param context
     * @return
     */
    public static boolean checkGaoDeMapIsInstalled(Context context) {
        return checkAppInstalled(context, PN_GAODE_MAP);
    }

    /**
     * 查看是否安装百度地图
     *
     * @param context
     * @return
     */
    public static boolean checkBaiDuMapIsInstalled(Context context) {
        return checkAppInstalled(context, PN_BAIDU_MAP);
    }

    /**
     * 查看是否安装腾讯地图
     *
     * @param context
     * @return
     */
    public static boolean checkTencentMapIsInstalled(Context context) {
        return checkAppInstalled(context, PN_TENCENT_MAP);
    }

    /**
     * 查看是否安装高德地图
     *
     */
    public static boolean checkGaoDeMapIsInstalled(List<PackageInfo> packageInfos) {
        return checkAppInstalled(packageInfos, PN_GAODE_MAP);
    }

    /**
     * 查看是否安装百度地图
     *
     */
    public static boolean checkBaiDuMapIsInstalled(List<PackageInfo> packageInfos) {
        return checkAppInstalled(packageInfos, PN_BAIDU_MAP);
    }

    /**
     * 查看是否安装腾讯地图
     *
     */
    public static boolean checkTencentMapIsInstalled(List<PackageInfo> packageInfos) {
        return checkAppInstalled(packageInfos, PN_TENCENT_MAP);
    }

    public static List<PackageInfo> getPackageInfo(Context context) {
        if (context == null) {
            return null;
        }
        final PackageManager packageManager = context.getPackageManager();
        return packageManager.getInstalledPackages(0);
    }

    /**
     * 判断是否安装某个应用，1次binder调用
     */
    private static boolean checkAppInstalled(List<PackageInfo> packageInfos, String pkgName) {
        if (TextUtils.isEmpty(pkgName)) {
            return false;
        }
        if (packageInfos == null || packageInfos.isEmpty()) {
            return false;
        }
        for (int i = 0; i < packageInfos.size(); i++) {
            if (pkgName.equals(packageInfos.get(i).packageName)) {
                return true;
            }
        }
        return false;
    }

    /**
     * 判断是否安装某个应用
     */
    private static boolean checkAppInstalled(Context context, String pkgName) {
        if (pkgName == null || pkgName.isEmpty()) {
            return false;
        }
        final PackageManager packageManager = context.getPackageManager();
        List<PackageInfo> info = packageManager.getInstalledPackages(0);
        if (info == null || info.isEmpty()) {
            return false;
        }
        for (int i = 0; i < info.size(); i++) {
            if (pkgName.equals(info.get(i).packageName)) {
                return true;
            }
        }
        return false;
    }

    public static void openGaoDeMap(Activity activity, String slat, String slon, String endlatitude, String endlongititude, String from, String to) {
        if (!TextUtils.isEmpty(to)) {
            Uri uri = null;
            if (!TextUtils.isEmpty(from)) {
                uri = Uri.parse("amapuri://route/plan/?sname=" + from + "&dname=" + to + "&dev=0&t=0");
            } else {
                uri = Uri.parse("amapuri://route/plan/?sname=我的位置&dname=" + to + "&dev=0&t=0");
            }
            Intent intent = new Intent(Intent.ACTION_VIEW, uri);
            activity.startActivity(intent);
        } else {
            Uri uri = null;
            if (!TextUtils.isEmpty(slat) && !TextUtils.isEmpty(slon) && !TextUtils.isEmpty(endlatitude) && !TextUtils.isEmpty(endlongititude)) {
                uri = Uri.parse("amapuri://route/plan/?slat=" + slat + "&slon=" + slon + "&dlat=" + endlatitude + "&dlon=" + endlongititude + "&dname=" + "" + "&dev=0&t=0");
            } else if (!TextUtils.isEmpty(endlatitude) && !TextUtils.isEmpty(endlongititude)) {
                uri = Uri.parse("amapuri://route/plan/?dlat=" + endlatitude + "&dlon=" + endlongititude + "&dname=" + "" + "&dev=0&t=0");
            }
            if (uri != null) {
                Intent intent = new Intent(Intent.ACTION_VIEW, uri);
                activity.startActivity(intent);
            } else {
                JDLToastUtils.show("经纬度为空");
            }
        }
    }

    public static void openBaiDuMap(Activity activity, String slat, String slon, String endlatitude, String endlongititude, String from, String to) {
        if (!TextUtils.isEmpty(to)) {
            Uri uri = null;
            if (!TextUtils.isEmpty(from)) {
                uri = Uri.parse("baidumap://map/direction?origin=" + from + "&destination=" + to + "&mode=driving");
            } else {
                uri = Uri.parse("baidumap://map/direction?origin=我的位置&destination=" + to + "&mode=driving");
            }
            Intent intent = new Intent(Intent.ACTION_VIEW, uri);
            activity.startActivity(intent);
        } else {
            JZLocationConverter.LatLng startLatitude = null;
            if (!TextUtils.isEmpty(slat) && !TextUtils.isEmpty(slon)) {
                startLatitude = new JZLocationConverter.LatLng();
                try {
                    startLatitude.latitude = Double.valueOf(slat);
                    startLatitude.longitude = Double.valueOf(slon);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                    startLatitude.latitude = 0.0;
                    startLatitude.longitude = 0.0;
                }
            }

            JZLocationConverter.LatLng startLatLng = null;
            if (startLatitude != null) {
                startLatLng = JZLocationConverter.gcj02ToBd09(startLatitude);
            }

            JZLocationConverter.LatLng endLatitude = new JZLocationConverter.LatLng();
            if (!TextUtils.isEmpty(endlatitude) && !TextUtils.isEmpty(endlongititude)) {
                try {
                    endLatitude.latitude = Double.valueOf(endlatitude);
                    endLatitude.longitude = Double.valueOf(endlongititude);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                    endLatitude.latitude = 0.0;
                    endLatitude.longitude = 0.0;
                }
            }
            JZLocationConverter.LatLng endLatLng = JZLocationConverter.gcj02ToBd09(endLatitude);
            Uri uri = null;
            if (startLatLng != null && endLatLng != null) {
                uri = Uri.parse("baidumap://map/direction?origin=latlng:" + startLatLng.latitude + "," + startLatLng.longitude + "&destination=latlng:" + endLatLng.latitude + "," + endLatLng.longitude + "|name:" + "" + "&mode=driving");
            } else if (endLatLng != null) {
                uri = Uri.parse("baidumap://map/direction?destination=latlng:" + endLatLng.latitude + "," + endLatLng.longitude + "|name:" + "" + "&mode=driving");
            }
            if (uri != null) {
                Intent intent = new Intent(Intent.ACTION_VIEW, uri);
                activity.startActivity(intent);
            } else {
                JDLToastUtils.show("经纬度为空");
            }
        }
    }

    public static void openTencentMap(Activity activity, String slat, String slon, String endlatitude, String endlongititude, String from, String to) {
        if (!TextUtils.isEmpty(to)) {
            Uri uri = null;
            if (!TextUtils.isEmpty(from)) {
                uri = Uri.parse("qqmap://map/routeplan?type=drive&from=" + from + "&to=" + to);
            } else {
                uri = Uri.parse("qqmap://map/routeplan?type=drive&from=我的位置&to=" + to);
            }
            Intent intent = new Intent(Intent.ACTION_VIEW, uri);
            activity.startActivity(intent);
        } else {
            Uri uri = null;
            if (!TextUtils.isEmpty(slat) && !TextUtils.isEmpty(slon) && !TextUtils.isEmpty(endlatitude) && !TextUtils.isEmpty(endlongititude)) {
                uri = Uri.parse("qqmap://map/routeplan?type=drive&fromcoord=" + slat + "," + slon + "&tocoord=" + endlatitude + "," + endlongititude + "&to=" + "");
            } else if (!TextUtils.isEmpty(endlatitude) && !TextUtils.isEmpty(endlongititude)) {
                uri = Uri.parse("qqmap://map/routeplan?type=drive&tocoord=" + endlatitude + "," + endlongititude + "&to=" + "");
            }
            if (uri != null) {
                Intent intent = new Intent(Intent.ACTION_VIEW, uri);
                activity.startActivity(intent);
            } else {
                JDLToastUtils.show("经纬度为空");
            }
        }
    }
}
