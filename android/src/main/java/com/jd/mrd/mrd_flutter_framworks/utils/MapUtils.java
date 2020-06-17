package com.jd.mrd.mrd_flutter_framworks.utils;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;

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
     * @param context
     * @return
     */
    public static boolean checkGaoDeMapIsInstalled(Context context){
        return checkAppInstalled(context,PN_GAODE_MAP);
    }

    /**
     * 查看是否安装百度地图
     * @param context
     * @return
     */
    public static boolean checkBaiDuMapIsInstalled(Context context){
        return checkAppInstalled(context,PN_BAIDU_MAP);
    }

    /**
     * 查看是否安装腾讯地图
     * @param context
     * @return
     */
    public static boolean checkTencentMapIsInstalled(Context context){
        return checkAppInstalled(context,PN_TENCENT_MAP);
    }

    /**
     * 判断是否安装某个应用
     */
    private static boolean checkAppInstalled(Context context, String pkgName) {
        if (pkgName== null || pkgName.isEmpty()) {
            return false;
        }
        final PackageManager packageManager = context.getPackageManager();
        List<PackageInfo> info = packageManager.getInstalledPackages(0);
        if(info == null || info.isEmpty()){
            return false;
        }
        for (int i = 0; i < info.size(); i++ ) {
            if(pkgName.equals(info.get(i).packageName)) {
                return true;
            }
        }
        return false;
    }

    public static void openGaoDeMap(Activity activity,double slat,double slon,double endlatitude,double endlongititude){
        Uri uri;
        if(slat > 0.0 && slon > 0.0){
            uri = Uri.parse("amapuri://route/plan/?slat="+slat+"&slon="+slon+"&dlat="+endlatitude+"&dlon="+endlongititude+"&dname="+""+"&dev=0&t=0");
        } else {
            uri = Uri.parse("amapuri://route/plan/?dlat="+endlatitude+"&dlon="+endlongititude+"&dname="+""+"&dev=0&t=0");
        }
        Intent intent=new Intent(Intent.ACTION_VIEW, uri );
        activity.startActivity(intent);
    }

    public static void openBaiDuMap(Activity activity,double slat,double slon,double endlatitude,double endlongititude){
        JZLocationConverter.LatLng startLatitude = null;
        if(slat > 0.0 && slon > 0.0) {
            startLatitude = new JZLocationConverter.LatLng();
            startLatitude.latitude = slat;
            startLatitude.longitude = slon;
        }

        JZLocationConverter.LatLng startLatLng = null;
        if(startLatitude != null) {
            startLatLng =  JZLocationConverter.gcj02ToBd09(startLatitude);
        }

        JZLocationConverter.LatLng endLatitude = new JZLocationConverter.LatLng();
        endLatitude.latitude = endlatitude;
        endLatitude.longitude = endlongititude;
        JZLocationConverter.LatLng endLatLng =  JZLocationConverter.gcj02ToBd09(endLatitude);
        Uri uri;
        if(startLatLng != null){
            uri = Uri.parse("baidumap://map/direction?origin=latlng:"+startLatLng.latitude+","+startLatLng.longitude+"&destination=latlng:"+endLatLng.latitude+","+ endLatLng.longitude+"|name:"+""+"&mode=driving");
        } else {
            uri = Uri.parse("baidumap://map/direction?destination=latlng:"+endLatLng.latitude+","+ endLatLng.longitude+"|name:"+""+"&mode=driving");
        }
        Intent intent=new Intent(Intent.ACTION_VIEW,uri);
        activity.startActivity(intent);
    }

    public static void openTencentMap(Activity activity,double slat,double slon,double endlatitude,double endlongititude){
        Uri uri;
        if(slat > 0.0 && slon > 0.0) {
            uri=Uri.parse("qqmap://map/routeplan?type=drive&fromcoord="+slat+","+slon+"&tocoord="+endlatitude+","+endlongititude+"&to="+"");
        } else {
            uri=Uri.parse("qqmap://map/routeplan?type=drive&tocoord="+endlatitude+","+endlongititude+"&to="+"");
        }
        Intent intent = new Intent(Intent.ACTION_VIEW,uri);
        activity.startActivity(intent);
    }
}
