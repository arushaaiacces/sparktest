package com.spark;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.provider.ContactsContract;
import android.telephony.TelephonyManager;

/* JADX INFO: loaded from: classes.dex */
public class SparkCallReceiver extends BroadcastReceiver {
    public static final String ACTION_CALL_INCOMING = "com.spark.CALL_INCOMING";
    private static String lastState = TelephonyManager.EXTRA_STATE_IDLE;

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        String stringExtra;
        if (intent == null || !"android.intent.action.PHONE_STATE".equals(intent.getAction()) || (stringExtra = intent.getStringExtra("state")) == null) {
            return;
        }
        if (TelephonyManager.EXTRA_STATE_RINGING.equals(stringExtra) && !TelephonyManager.EXTRA_STATE_RINGING.equals(lastState)) {
            lastState = stringExtra;
            String stringExtra2 = intent.getStringExtra("incoming_number");
            String contactName = getContactName(context, stringExtra2);
            String str = context.getSharedPreferences("sh", 0).getString("c_language", "fa-IR").startsWith("fa") ? "یک شماره ناشناس" : "an unknown number";
            if (contactName != null) {
                stringExtra2 = contactName;
            } else if (stringExtra2 == null) {
                stringExtra2 = str;
            }
            Intent intent2 = new Intent(ACTION_CALL_INCOMING);
            intent2.setPackage(context.getPackageName());
            intent2.putExtra("caller_name", stringExtra2);
            context.sendBroadcast(intent2);
            return;
        }
        lastState = stringExtra;
    }

    private String getContactName(Context context, String str) {
        if (str != null && !str.isEmpty()) {
            try {
                Cursor cursorQuery = context.getContentResolver().query(Uri.withAppendedPath(ContactsContract.PhoneLookup.CONTENT_FILTER_URI, Uri.encode(str)), new String[]{"display_name"}, null, null, null);
                if (cursorQuery != null) {
                    try {
                        if (cursorQuery.moveToFirst()) {
                            String string = cursorQuery.getString(0);
                            if (cursorQuery != null) {
                                cursorQuery.close();
                            }
                            return string;
                        }
                    } catch (Throwable th) {
                        if (cursorQuery != null) {
                            try {
                                cursorQuery.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                        }
                        throw th;
                    }
                }
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            } catch (Exception unused) {
            }
        }
        return null;
    }
}
