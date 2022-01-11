package com.jd.mrd.mrd_flutter_framworks.view;

import android.app.Activity;
import android.content.Context;

import io.flutter.plugin.common.StandardMessageCodec;
import io.flutter.plugin.platform.PlatformView;
import io.flutter.plugin.platform.PlatformViewFactory;

public class MapMarkerViewFactory extends PlatformViewFactory {
    private final Activity activity;

    public MapMarkerViewFactory(Activity activity) {
        super(StandardMessageCodec.INSTANCE);
        this.activity = activity;
    }

    @Override
    public PlatformView create(Context context, int viewId, Object args) {
        return new MapMarkerView(activity, context, args);
    }
}
