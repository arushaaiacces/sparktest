package com.spark;

import android.app.PendingIntent;
import android.content.Intent;
import android.os.Build;
import android.service.quicksettings.TileService;

/* JADX INFO: loaded from: classes.dex */
public class SparkTileService extends TileService {
    public void onClick() {
        super.onClick();
        Intent intent = new Intent(this, (Class<?>) ButtonActivity.class);
        intent.addFlags(268566528);
        intent.putExtra("from_wake", true);
        try {
            try {
                if (Build.VERSION.SDK_INT >= 34) {
                    startActivityAndCollapse(PendingIntent.getActivity(this, 0, intent, 201326592));
                } else {
                    startActivityAndCollapse(intent);
                }
            } catch (Exception unused) {
                startActivity(intent);
            }
        } catch (Exception unused2) {
        }
    }
}
