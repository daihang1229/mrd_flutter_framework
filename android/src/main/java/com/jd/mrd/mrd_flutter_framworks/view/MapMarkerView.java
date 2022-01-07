package com.jd.mrd.mrd_flutter_framworks.view;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import android.view.View;

import com.tencent.tencentmap.mapsdk.maps.MapView;

import io.flutter.plugin.platform.PlatformView;

public class MapMarkerView implements PlatformView, Application.ActivityLifecycleCallbacks {
    private final MapView mapView;

    MapMarkerView(Context context) {
        mapView = new MapView(context);
    }

    @Override
    public View getView() {
        return mapView;
    }

    @Override
    public void dispose() {

    }

    @Override
    public void onActivityCreated(Activity activity, Bundle bundle) {

    }

    @Override
    public void onActivityStarted(Activity activity) {

    }

    @Override
    public void onActivityResumed(Activity activity) {
        mapView.onResume();
    }

    @Override
    public void onActivityPaused(Activity activity) {
        mapView.onPause();
    }

    @Override
    public void onActivityStopped(Activity activity) {
        mapView.onStop();
    }

    @Override
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {

    }

    @Override
    public void onActivityDestroyed(Activity activity) {
        mapView.onDestroy();
    }
}
