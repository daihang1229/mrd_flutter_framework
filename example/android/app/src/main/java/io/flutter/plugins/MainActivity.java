package io.flutter.plugins;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;

import androidx.annotation.Nullable;

import com.jd.mrd.jdhelp.base.dialog.MRDDialog;
import com.jd.mrd.jdhelp.base.dialog.MRDDialogFactory;
import com.jd.mrd.jdhelp.base.util.JDLToastUtils;
import com.yanzhenjie.permission.AndPermission;
import com.yanzhenjie.permission.runtime.Permission;


import io.flutter.embedding.android.FlutterActivity;

public class MainActivity extends FlutterActivity {

    @Override
    protected void onCreate(@Nullable Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        AndPermission.with(this)
                .runtime()
                .permission(Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION,
                        Permission.WRITE_EXTERNAL_STORAGE, Permission.READ_EXTERNAL_STORAGE, Permission.READ_PHONE_STATE)
                .onGranted(p1 -> {
                    if (p1.contains(Permission.ACCESS_FINE_LOCATION) && p1.contains(Permission.ACCESS_COARSE_LOCATION)) {
                        AndPermission.with(this)
                                .runtime()
                                .permission(Permission.ACCESS_BACKGROUND_LOCATION)
                                .onGranted(p3 -> {

                                })
                                .onDenied(p3 -> {

                                })
                                .start();
                    }
                })
                .onDenied(p1 -> {
                    if (AndPermission.hasAlwaysDeniedPermission(this, Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION,
                            Permission.WRITE_EXTERNAL_STORAGE, Permission.READ_EXTERNAL_STORAGE, Permission.READ_PHONE_STATE)) {
                        // 打开权限设置页
                        MRDDialog grantDialog = MRDDialogFactory.getInstance().createJdDialogWithStyle1(
                                this, "",
                                "请前往设置页面打开存储、定位、电话权限，不然会对执行任务有影响哦~",
                                "取消", "确定");
                        grantDialog.setOnLeftButtonClickListener(v -> {
                            grantDialog.dismiss();
                        });
                        grantDialog.setOnRightButtonClickListener(v1 -> {
                            grantDialog.dismiss();
                            try {
                                Intent intent = new Intent().setAction(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                                        .setData(Uri.fromParts("package", getPackageName(), null));
                                startActivity(intent);
                            } catch (Exception e) {
                                JDLToastUtils.show("打开系统界面失败");
                            }
                        });
                        if (!isFinishing()) {
                            grantDialog.show();
                        }
                    }
                }).start();
    }
}
