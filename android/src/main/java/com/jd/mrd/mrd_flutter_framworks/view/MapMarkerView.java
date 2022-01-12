package com.jd.mrd.mrd_flutter_framworks.view;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.view.View;

import com.jd.mrd.mrd_flutter_framworks.R;
import com.tencent.tencentmap.mapsdk.maps.CameraUpdateFactory;
import com.tencent.tencentmap.mapsdk.maps.MapView;
import com.tencent.tencentmap.mapsdk.maps.TencentMap;
import com.tencent.tencentmap.mapsdk.maps.UiSettings;
import com.tencent.tencentmap.mapsdk.maps.model.BitmapDescriptorFactory;
import com.tencent.tencentmap.mapsdk.maps.model.CircleOptions;
import com.tencent.tencentmap.mapsdk.maps.model.IOverlay;
import com.tencent.tencentmap.mapsdk.maps.model.LatLng;
import com.tencent.tencentmap.mapsdk.maps.model.Marker;
import com.tencent.tencentmap.mapsdk.maps.model.MarkerOptions;

import java.text.NumberFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import io.flutter.plugin.platform.PlatformView;

public class MapMarkerView implements PlatformView, Application.ActivityLifecycleCallbacks {
    private final MapView mapView;
    private Activity activity;

    MapMarkerView(Activity activity, Context context, Object params) {
        this.activity = activity;
        //绑定生命周期
        activity.getApplication().registerActivityLifecycleCallbacks(this);
        Map<String, Object> map = (Map<String, Object>) params;
        //用户坐标
        Object value = map.get("userLat");
        double userLat = value == null ? 0 : Double.parseDouble(value.toString());
        value = map.get("userLng");
        double userLng = value == null ? 0 : Double.parseDouble(value.toString());
        //网点坐标
        value = map.get("noteLat");
        double noteLat = value == null ? 0 : Double.parseDouble(value.toString());
        value = map.get("noteLng");
        double noteLng = value == null ? 0 : Double.parseDouble(value.toString());
        //半径
        value = map.get("radius");
        double radius = value == null ? 0 : Double.parseDouble(value.toString());
        //距离
        value = map.get("distance");
        double distance = value == null ? 0 : Double.parseDouble(value.toString());
        distance = distance - radius;
        mapView = new MapView(context);
        TencentMap tencentMap = mapView.getMap();
        //设置当前位置可见
        tencentMap.setMyLocationEnabled(false);
        //设置
        UiSettings uiSettings = tencentMap.getUiSettings();
        //指南针
        uiSettings.setCompassEnabled(true);
        //比例尺
        uiSettings.setScaleViewEnabled(true);
        //支持缩放
        uiSettings.setZoomGesturesEnabled(true);

        //添加围栏的锚点
        LatLng userPosition = new LatLng(userLat, userLng);
        MarkerOptions userMarkerOptions = new MarkerOptions(userPosition);
        //通过MarkerOptions配置
        NumberFormat nf = NumberFormat.getNumberInstance();
        nf.setMaximumFractionDigits(2);
        userMarkerOptions.snippet(distance > 0 ? "距离围栏" + (distance >= 1000 ? nf.format(distance / 1000) + "千米" : (int) Math.ceil(distance) + "米") : "您在运营区内");//标注的InfoWindow的内容
        userMarkerOptions.icon(distance > 0 ? BitmapDescriptorFactory.fromResource(R.drawable.marker_red) : BitmapDescriptorFactory.fromResource(R.drawable.marker_blue));
        Marker userMarker = tencentMap.addMarker(userMarkerOptions);
        //显示信息窗口
        userMarker.showInfoWindow();

        //画围栏
        LatLng notePosition = new LatLng(noteLat, noteLng);
        CircleOptions circleOptions = new CircleOptions();
        // 圆心
        circleOptions.center(notePosition);
        // 半径
        circleOptions.radius(radius);
        // 圆的填充色
        circleOptions.fillColor(distance > 0 ? 0x1AFF483D : 0x1A448EE3);
        // 描边的颜色
        circleOptions.strokeColor(distance > 0 ? 0xFFFF483D : 0xFF448EE3);
        // 描边宽度
        circleOptions.strokeWidth(1);
        // 可点击性
        circleOptions.clickable(false);
        tencentMap.addCircle(circleOptions);

        //围栏中心点
        Marker noteMarker = tencentMap.addMarker(new MarkerOptions(notePosition));
        noteMarker.setInfoWindowEnable(false);
        //隐藏信息窗口
        noteMarker.hideInfoWindow();

        // 将地图视野移动到用户所在区域，指定了经纬度和缩放级别
        tencentMap.moveCamera(CameraUpdateFactory
                .newLatLngZoom(new LatLng(userLat, userLng), 11));

        //延时0.5s
        new Handler().postDelayed(() -> {
            List<IOverlay> overlays = new ArrayList<>();
            overlays.add(userMarker);
            overlays.add(noteMarker);
            tencentMap.moveCamera(CameraUpdateFactory.newCameraPosition(
                    tencentMap.calculateZoomToSpanLevel(
                            overlays, null,
                            50, 50, 50, 50)));
        }, 500);
    }


    @Override
    public View getView() {
        return mapView;
    }

    @Override
    public void onFlutterViewAttached(View flutterView) {
        PlatformView.super.onFlutterViewAttached(flutterView);
        mapView.onResume();
    }

    @Override
    public void onFlutterViewDetached() {
        PlatformView.super.onFlutterViewDetached();
        mapView.onPause();
    }

    @Override
    public void dispose() {
        mapView.onStop();
        activity.getApplication().unregisterActivityLifecycleCallbacks(this);
        activity = null;
    }

    @Override
    public void onActivityCreated(Activity activity, Bundle bundle) {

    }

    @Override
    public void onActivityStarted(Activity activity) {

    }

    @Override
    public void onActivityResumed(Activity activity) {
        if (activity == this.activity) {
            mapView.onResume();
        }
    }

    @Override
    public void onActivityPaused(Activity activity) {
        if (activity == this.activity) {
            mapView.onPause();
        }
    }

    @Override
    public void onActivityStopped(Activity activity) {
        if (activity == this.activity) {
            mapView.onStop();
        }
    }

    @Override
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {

    }

    @Override
    public void onActivityDestroyed(Activity activity) {
        if (activity == this.activity) {
            mapView.onDestroy();
        }
    }
}
