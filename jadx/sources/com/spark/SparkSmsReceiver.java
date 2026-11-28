package com.spark;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.provider.ContactsContract;
import android.telephony.SmsMessage;

/* JADX INFO: loaded from: classes.dex */
public class SparkSmsReceiver extends BroadcastReceiver {
    public static final String ACTION_SMS_RECEIVED_SPARK = "com.spark.SMS_RECEIVED";

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        Object[] objArr;
        Bundle extras = intent.getExtras();
        if (extras == null || (objArr = (Object[]) extras.get("pdus")) == null) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        String displayOriginatingAddress = "";
        for (Object obj : objArr) {
            SmsMessage smsMessageCreateFromPdu = SmsMessage.createFromPdu((byte[]) obj);
            displayOriginatingAddress = smsMessageCreateFromPdu.getDisplayOriginatingAddress();
            sb.append(smsMessageCreateFromPdu.getDisplayMessageBody());
        }
        String contactName = getContactName(context, displayOriginatingAddress);
        String str = contactName != null ? contactName : displayOriginatingAddress;
        Intent intent2 = new Intent(ACTION_SMS_RECEIVED_SPARK);
        intent2.setPackage(context.getPackageName());
        intent2.putExtra("sender", str);
        intent2.putExtra("number", displayOriginatingAddress);
        intent2.putExtra("message", sb.toString());
        context.sendBroadcast(intent2);
        SparkVoiceService.maybePopAlert(context, "sms", null, str, displayOriginatingAddress, sb.toString());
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
