package com.jd.mrd.mrd_flutter_framworks.view;

import android.content.Context;

import io.flutter.plugin.common.StandardMessageCodec;
import io.flutter.plugin.platform.PlatformView;
import io.flutter.plugin.platform.PlatformViewFactory;

public class MapMarkerViewFactory extends PlatformViewFactory {

    public MapMarkerViewFactory() {
        super(StandardMessageCodec.INSTANCE);
    }

    @Override
    public PlatformView create(Context context, int viewId, Object args) {
        return new MapMarkerView(context, args);
    }
}
