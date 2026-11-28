package com.spark;

import android.app.AlarmManager;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import androidx.core.app.NotificationCompat;
import okhttp3.HttpUrl;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class SparkReminderReceiver extends BroadcastReceiver {
    public static final String ACTION_FIRE = "com.spark.REMINDER_FIRE";
    public static final String CHANNEL_ID = "spark_reminders";

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (context == null || intent == null) {
            return;
        }
        int intExtra = intent.getIntExtra("id", (int) (System.currentTimeMillis() & 16777215));
        String stringExtra = intent.getStringExtra("text");
        boolean zStartsWith = context.getSharedPreferences("sh", 0).getString("c_language", "fa-IR").startsWith("fa");
        if (stringExtra == null || stringExtra.trim().isEmpty()) {
            stringExtra = zStartsWith ? "یادآوری" : "Reminder";
        }
        remove(context, intExtra);
        showNotification(context, intExtra, stringExtra, zStartsWith);
    }

    private void showNotification(Context context, int i, String str, boolean z) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager == null) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 26 && notificationManager.getNotificationChannel(CHANNEL_ID) == null) {
            FileUtil$$ExternalSyntheticApiModelOutline0.m۳۴۷m();
            NotificationChannel notificationChannelM = FileUtil$$ExternalSyntheticApiModelOutline0.m(CHANNEL_ID, z ? "یادآورها" : "Reminders", 4);
            notificationChannelM.enableVibration(true);
            notificationManager.createNotificationChannel(notificationChannelM);
        }
        Intent intent = new Intent(context, (Class<?>) HomeActivity.class);
        intent.addFlags(268435456);
        try {
            notificationManager.notify(i, new NotificationCompat.Builder(context, CHANNEL_ID).setContentTitle(z ? "یادآوری اسپارک" : "Spark Reminder").setContentText(str).setStyle(new NotificationCompat.BigTextStyle().bigText(str)).setSmallIcon(R.mipmap.ic_launcher).setPriority(1).setDefaults(-1).setAutoCancel(true).setContentIntent(PendingIntent.getActivity(context, i, intent, 201326592)).build());
        } catch (Exception unused) {
        }
    }

    public static int schedule(Context context, long j, String str) {
        int iCurrentTimeMillis = (int) (System.currentTimeMillis() % 1000000);
        store(context, iCurrentTimeMillis, j, str);
        setAlarm(context, iCurrentTimeMillis, j, str);
        return iCurrentTimeMillis;
    }

    /* JADX INFO: Removed unreachable split cross block B:20:0x0040 */
    private static void setAlarm(Context context, int i, long j, String str) {
        AlarmManager alarmManager = (AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM);
        if (alarmManager == null) {
            return;
        }
        Intent intent = new Intent(context, (Class<?>) SparkReminderReceiver.class);
        intent.setAction(ACTION_FIRE);
        intent.putExtra("id", i);
        intent.putExtra("text", str);
        PendingIntent broadcast = PendingIntent.getBroadcast(context, i, intent, 201326592);
        try {
            try {
                if (Build.VERSION.SDK_INT < 31 || alarmManager.canScheduleExactAlarms()) {
                    alarmManager.setExactAndAllowWhileIdle(0, j, broadcast);
                } else {
                    alarmManager.setAndAllowWhileIdle(0, j, broadcast);
                }
            } catch (SecurityException unused) {
                alarmManager.setAndAllowWhileIdle(0, j, broadcast);
            }
        } catch (Exception unused2) {
        }
    }

    private static void store(Context context, int i, long j, String str) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("sh", 0);
        try {
            JSONArray jSONArray = new JSONArray(sharedPreferences.getString("reminders", HttpUrl.PATH_SEGMENT_ENCODE_SET_URI));
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("id", i);
            jSONObject.put("at", j);
            jSONObject.put("text", str);
            jSONArray.put(jSONObject);
            sharedPreferences.edit().putString("reminders", jSONArray.toString()).apply();
        } catch (Exception unused) {
        }
    }

    public static void remove(Context context, int i) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("sh", 0);
        try {
            JSONArray jSONArray = new JSONArray(sharedPreferences.getString("reminders", HttpUrl.PATH_SEGMENT_ENCODE_SET_URI));
            JSONArray jSONArray2 = new JSONArray();
            for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i2);
                if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optInt("id", -1) != i) {
                    jSONArray2.put(jSONObjectOptJSONObject);
                }
            }
            sharedPreferences.edit().putString("reminders", jSONArray2.toString()).apply();
        } catch (Exception unused) {
        }
    }

    public static void rescheduleAll(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("sh", 0);
        try {
            JSONArray jSONArray = new JSONArray(sharedPreferences.getString("reminders", HttpUrl.PATH_SEGMENT_ENCODE_SET_URI));
            JSONArray jSONArray2 = new JSONArray();
            long jCurrentTimeMillis = System.currentTimeMillis();
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    long jOptLong = jSONObjectOptJSONObject.optLong("at", 0L);
                    if (jOptLong > jCurrentTimeMillis) {
                        setAlarm(context, jSONObjectOptJSONObject.optInt("id", (int) (jOptLong % 1000000)), jOptLong, jSONObjectOptJSONObject.optString("text", ""));
                        jSONArray2.put(jSONObjectOptJSONObject);
                    }
                }
            }
            sharedPreferences.edit().putString("reminders", jSONArray2.toString()).apply();
        } catch (Exception unused) {
        }
    }
}
