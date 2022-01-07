package com.jd.mrd.mrd_flutter_framworks.view;

import android.content.Context;

import com.jd.mrd.mrd_flutter_framworks.R;
import com.tencent.tencentmap.mapsdk.maps.CameraUpdateFactory;
import com.tencent.tencentmap.mapsdk.maps.MapView;
import com.tencent.tencentmap.mapsdk.maps.TencentMap;
import com.tencent.tencentmap.mapsdk.maps.UiSettings;
import com.tencent.tencentmap.mapsdk.maps.model.BitmapDescriptorFactory;
import com.tencent.tencentmap.mapsdk.maps.model.Circle;
import com.tencent.tencentmap.mapsdk.maps.model.CircleOptions;
import com.tencent.tencentmap.mapsdk.maps.model.LatLng;
import com.tencent.tencentmap.mapsdk.maps.model.Marker;
import com.tencent.tencentmap.mapsdk.maps.model.MarkerOptions;

import java.util.Map;

import io.flutter.plugin.common.StandardMessageCodec;
import io.flutter.plugin.platform.PlatformView;
import io.flutter.plugin.platform.PlatformViewFactory;

public class MapMarkerViewFactory extends PlatformViewFactory {

    public MapMarkerViewFactory() {
        super(StandardMessageCodec.INSTANCE);
    }

    @Override
    public PlatformView create(Context context, int viewId, Object args) {
        Map<?, ?> map = (Map<?, ?>) args;
        //用户坐标
        double userLat = (double) map.get("userLat");
        double userLng = (double) map.get("userLng");
        //网点坐标
        double noteLat = (double) map.get("noteLat");
        double noteLng = (double) map.get("noteLng");
        //半径
        double radius = (double) map.get("radius");
        //距离
        double distance = (double) map.get("distance");
        //是否显示完全包括用户定位和锚点定位
        boolean isContainAll = (boolean) map.get("isContainAll");

        MapMarkerView mapMarkerView = new MapMarkerView(context);
        MapView view = (MapView) mapMarkerView.getView();
        TencentMap tencentMap = view.getMap();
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
        userMarkerOptions.snippet(distance > 0 ? "距离围栏" + distance + "米" : "您在运营区内");//标注的InfoWindow的内容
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
        Circle circle = tencentMap.addCircle(circleOptions);

        //围栏中心点
        Marker noteMarker = tencentMap.addMarker(new MarkerOptions(notePosition));
        noteMarker.setInfoWindowEnable(false);
        //隐藏信息窗口
        noteMarker.hideInfoWindow();

        // 将地图视野移动到用户所在区域，指定了经纬度和缩放级别
        tencentMap.moveCamera(CameraUpdateFactory
                .newLatLngZoom(new LatLng(userLat, userLng), 12));

        return mapMarkerView;
    }
}
