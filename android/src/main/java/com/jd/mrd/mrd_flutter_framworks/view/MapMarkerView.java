package com.jd.mrd.mrd_flutter_framworks.view;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import android.view.View;

import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import com.jd.mrd.mrd_flutter_framworks.R;
import com.jd.mrd.mrd_flutter_framworks.bean.GisAreaCoordsDto;
import com.tencent.tencentmap.mapsdk.maps.CameraUpdateFactory;
import com.tencent.tencentmap.mapsdk.maps.MapView;
import com.tencent.tencentmap.mapsdk.maps.TencentMap;
import com.tencent.tencentmap.mapsdk.maps.UiSettings;
import com.tencent.tencentmap.mapsdk.maps.model.BitmapDescriptorFactory;
import com.tencent.tencentmap.mapsdk.maps.model.CircleOptions;
import com.tencent.tencentmap.mapsdk.maps.model.LatLng;
import com.tencent.tencentmap.mapsdk.maps.model.LatLngBounds;
import com.tencent.tencentmap.mapsdk.maps.model.Marker;
import com.tencent.tencentmap.mapsdk.maps.model.MarkerOptions;
import com.tencent.tencentmap.mapsdk.maps.model.Polygon;
import com.tencent.tencentmap.mapsdk.maps.model.PolygonOptions;

import java.text.NumberFormat;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Map;

import io.flutter.plugin.platform.PlatformView;

import java.util.ArrayList;

import com.tencent.tencentmap.mapsdk.maps.model.IOverlay;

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
        double userLat = value == null ? 0.0 : Double.parseDouble(value.toString());
        value = map.get("userLng");
        double userLng = value == null ? 0.0 : Double.parseDouble(value.toString());
        //网点坐标
        value = map.get("noteLat");
        double noteLat = value == null ? 0.0 : Double.parseDouble(value.toString());
        value = map.get("noteLng");
        double noteLng = value == null ? 0.0 : Double.parseDouble(value.toString());
        //半径
        value = map.get("radius");
        double radius = value == null ? 0.0 : Double.parseDouble(value.toString());
        //用户和围栏的距离
        value = map.get("distance");
        double distance = value == null ? 0.0 : Double.parseDouble(value.toString());
        //用户是否在围栏内  1 是 2 否
        value = map.get("inAreaFlag");
        double inAreaFlag = value == null ? 0.0 : Double.parseDouble(value.toString());
        //围栏形状 1-圆形，2-多边形
        value = map.get("areaShape");
        double areaShape = value == null ? 0.0 : Double.parseDouble(value.toString());
        //车辆坐标
        value = map.get("deviceLat");
        double deviceLat = value == null ? 0.0 : Double.parseDouble(value.toString());
        value = map.get("deviceLng");
        double deviceLng = value == null ? 0.0 : Double.parseDouble(value.toString());
        //车辆和围栏的距离
        value = map.get("deviceDistance");
        double deviceDistance = value == null ? 0.0 : Double.parseDouble(value.toString());
        //车辆是否在围栏内  1 是 2 否
        value = map.get("deviceInAreaFlag");
        double deviceInAreaFlag = value == null ? 0.0 : Double.parseDouble(value.toString());
        if (areaShape == 1) {
            distance = distance - radius;
            deviceDistance = deviceDistance - radius;
        }
        mapView = new MapView(context);
        TencentMap tencentMap = mapView.getMap();
        //设置当前位置可见
        tencentMap.setMyLocationEnabled(false);
        //设置
        UiSettings uiSettings = tencentMap.getUiSettings();
        //比例尺
        uiSettings.setScaleViewEnabled(true);
        //支持缩放
        uiSettings.setZoomGesturesEnabled(true);

        // 将地图视野移动到用户所在区域
        List<IOverlay> overlays = new ArrayList<>();

        //添加用户定位显示
        LatLng userPosition = new LatLng(userLat, userLng);
        MarkerOptions userMarkerOptions = new MarkerOptions(userPosition);
        //通过MarkerOptions配置
        NumberFormat nf = NumberFormat.getNumberInstance();
        nf.setMaximumFractionDigits(2);
        userMarkerOptions.snippet(distance > 0 ? "APP定位距离围栏" + (distance >= 1000 ? nf.format(distance / 1000) + "千米" : (int) Math.ceil(distance) + "米") : "APP定位在运营区内");//标注的InfoWindow的内容
        userMarkerOptions.icon(distance > 0 ? BitmapDescriptorFactory.fromResource(R.drawable.marker_red) : BitmapDescriptorFactory.fromResource(R.drawable.marker_blue));
        Marker userMarker = tencentMap.addMarker(userMarkerOptions);
        if (userLat != 0 && userLng != 0) {
            //显示信息窗口
            userMarker.showInfoWindow();
            overlays.add(userMarker);
        }

        //添加车辆定位显示
        LatLng devicePosition = new LatLng(deviceLat, deviceLng);
        MarkerOptions deviceMarkerOptions = new MarkerOptions(devicePosition);
        //通过MarkerOptions配置
        deviceMarkerOptions.snippet(deviceDistance > 0 ? "车辆定位距离围栏" + (deviceDistance >= 1000 ? nf.format(deviceDistance / 1000) + "千米" : (int) Math.ceil(deviceDistance) + "米") : "车辆定位在运营区内");//标注的InfoWindow的内容
        deviceMarkerOptions.icon(deviceDistance > 0 ? BitmapDescriptorFactory.fromResource(R.drawable.marker_red) : BitmapDescriptorFactory.fromResource(R.drawable.marker_blue));
        Marker deviceMarker = tencentMap.addMarker(deviceMarkerOptions);
        if (deviceLat != 0 && deviceLng != 0) {
            //显示信息窗口
            deviceMarker.showInfoWindow();
            overlays.add(deviceMarker);
        }

        //画围栏
        if (areaShape == 2) {
            //多边形顶点坐标集
            value = map.get("gisAreaCoordsDtoList");
            if (value == null) {
                return;
            }
            //json转换为list
            Gson gson = new Gson();
            List<GisAreaCoordsDto> gisAreaCoordsDtoList = gson.fromJson(value.toString(), new TypeToken<List<GisAreaCoordsDto>>() {
            }.getType());
            //多边形围栏
            if (gisAreaCoordsDtoList == null) return;
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                Collections.sort(gisAreaCoordsDtoList, Comparator.comparingInt(o -> o.seq));
            } else {
                Collections.sort(gisAreaCoordsDtoList, (o1, o2) -> o1.seq - o2.seq);
            }

            PolygonOptions polygonOptions = new PolygonOptions();
            for (int i = 0; i < gisAreaCoordsDtoList.size(); i++) {
                //连接封闭图形的点
                polygonOptions.add(new LatLng(gisAreaCoordsDtoList.get(i).lat, gisAreaCoordsDtoList.get(i).lng));
            }
            //添加多边形
            Polygon polygon = tencentMap.addPolygon(polygonOptions);
            //填充颜色
            polygon.setFillColor(0x1AFF483D);
            //边线颜色
            polygon.setStrokeColor(0xFFFF483D);
            //边线宽度
            polygon.setStrokeWidth(1);
        } else {
            //圆形围栏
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
            overlays.add(noteMarker);
        }

        tencentMap.addOnMapLoadedCallback(new TencentMap.OnMapLoadedCallback() {

            @Override
            public void onMapLoaded() {
                tencentMap.moveCamera(CameraUpdateFactory.newCameraPosition(
                        tencentMap.calculateZoomToSpanLevel(
                                overlays, null,
                                100, 100, 100, 100)));
            }
        });

//        double latS = Math.min(userLat, noteLat);
//        if (deviceLat != 0) {
//            latS = Math.min(latS, deviceLat);
//        }
//        double latL = Math.max(userLat, noteLat);
//        latL = Math.max(latL, deviceLat);
//        double lngS = Math.min(userLng, noteLng);
//        if (deviceLng != 0) {
//            lngS = Math.min(lngS, deviceLng);
//        }
//        double lngL = Math.max(userLng, noteLng);
//        lngL = Math.max(lngL, deviceLng);
//        tencentMap.moveCamera(CameraUpdateFactory
//                .newLatLngBounds(new LatLngBounds(new LatLng(latL, lngL), new LatLng(latS, lngS)), 200));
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
        mapView.onDestroy();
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
