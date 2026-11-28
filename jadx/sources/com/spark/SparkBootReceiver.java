package com.spark;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import androidx.core.content.ContextCompat;

/* JADX INFO: loaded from: classes.dex */
public class SparkBootReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (context == null || intent == null || intent.getAction() == null) {
            return;
        }
        String action = intent.getAction();
        if ("android.intent.action.BOOT_COMPLETED".equals(action) || "android.intent.action.QUICKBOOT_POWERON".equals(action)) {
            SharedPreferences sharedPreferences = context.getSharedPreferences("sh", 0);
            try {
                SparkReminderReceiver.rescheduleAll(context);
            } catch (Exception unused) {
            }
            if ("true".equals(sharedPreferences.getString("hey", "false"))) {
                try {
                    ContextCompat.startForegroundService(context, new Intent(context, (Class<?>) SparkVoiceService.class));
                } catch (Exception unused2) {
                }
            }
        }
    }
}
