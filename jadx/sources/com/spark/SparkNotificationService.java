package com.spark;

import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.provider.Telephony;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import androidx.core.app.NotificationCompat;

/* JADX INFO: loaded from: classes.dex */
public class SparkNotificationService extends NotificationListenerService {
    public static final String ACTION_NOTIFICATION_RECEIVED = "com.spark.NOTIFICATION_RECEIVED";

    @Override // android.service.notification.NotificationListenerService
    public void onNotificationPosted(StatusBarNotification statusBarNotification) {
        if (statusBarNotification == null || statusBarNotification.getNotification() == null) {
            return;
        }
        String packageName = statusBarNotification.getPackageName();
        if (packageName.equals(getPackageName()) || (statusBarNotification.getNotification().flags & 2) != 0) {
            return;
        }
        try {
            String defaultSmsPackage = Telephony.Sms.getDefaultSmsPackage(this);
            if (defaultSmsPackage != null && defaultSmsPackage.equals(packageName)) {
                return;
            }
        } catch (Exception unused) {
        }
        Bundle bundle = statusBarNotification.getNotification().extras;
        if (bundle == null) {
            return;
        }
        CharSequence charSequence = bundle.getCharSequence(NotificationCompat.EXTRA_TITLE);
        String string = "";
        String string2 = charSequence != null ? charSequence.toString() : "";
        CharSequence charSequence2 = bundle.getCharSequence(NotificationCompat.EXTRA_TEXT);
        if (charSequence2 != null) {
            string = charSequence2.toString();
        }
        String str = string;
        if (string2.isEmpty() && str.isEmpty()) {
            return;
        }
        try {
            PackageManager packageManager = getPackageManager();
            packageName = packageManager.getApplicationLabel(packageManager.getApplicationInfo(packageName, 0)).toString();
        } catch (Exception unused2) {
        }
        String str2 = packageName;
        Intent intent = new Intent(ACTION_NOTIFICATION_RECEIVED);
        intent.setPackage(getPackageName());
        intent.putExtra("app_name", str2);
        intent.putExtra("sender", string2);
        intent.putExtra("message", str);
        sendBroadcast(intent);
        SparkVoiceService.maybePopAlert(this, "notif", str2, string2, null, str);
    }
}
