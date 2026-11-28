package com.spark;

import android.app.AlarmManager;
import android.content.Intent;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.PowerManager;
import android.provider.Settings;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.core.app.ActivityCompat;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.core.text.util.LocalePreferences;
import androidx.core.view.ViewCompat;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PermissionsActivity extends BaseAssistantActivity {
    private static final int REQ = 9100;
    private LinearLayout container;
    private boolean isPersian;
    private int lastSpokenStep = -1;

    /* JADX INFO: Access modifiers changed from: private */
    interface Check {
        boolean done();
    }

    /* JADX INFO: Access modifiers changed from: private */
    class Step {
        final Runnable action;
        final Check check;
        final String desc;
        final String title;
        final String voice;

        Step(String str, String str2, String str3, Check check, Runnable runnable) {
            this.title = str;
            this.desc = str2;
            this.voice = str3;
            this.check = check;
            this.action = runnable;
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.sh = getSharedPreferences("sh", 0);
        this.isPersian = LocalePreferences.CalendarType.PERSIAN.equals(this.sh.getString("s_language", LocalePreferences.CalendarType.PERSIAN));
        if (getWindow() != null) {
            getWindow().setStatusBarColor(ViewCompat.MEASURED_STATE_MASK);
            getWindow().setNavigationBarColor(ViewCompat.MEASURED_STATE_MASK);
        }
        ScrollView scrollView = new ScrollView(this);
        scrollView.setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
        scrollView.setFillViewport(true);
        scrollView.setVerticalFadingEdgeEnabled(true);
        LinearLayout linearLayout = new LinearLayout(this);
        this.container = linearLayout;
        linearLayout.setOrientation(1);
        int iDp = dp(16);
        this.container.setPadding(iDp, iDp, iDp, iDp);
        scrollView.addView(this.container);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
        frameLayout.addView(scrollView, new FrameLayout.LayoutParams(-1, -1));
        setContentView(frameLayout);
        ScrollHintHelper.attach(scrollView);
        initAudioTrack();
        initOkHttpAndSocket();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        buildRows();
    }

    private List<Step> buildSteps() {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        String str11;
        String str12;
        ArrayList arrayList = new ArrayList();
        boolean z = this.isPersian;
        String str13 = z ? "میکروفون" : "Microphone";
        String str14 = z ? "برای شنیدن دستورهای صوتی" : "To hear your voice commands";
        if (z) {
            str = "برای شنیدن صدای تو به میکروفون نیاز دارم. روی فعال\u200cسازی بزن و اجازه بده.";
        } else {
            str = "I need the microphone to hear you. Tap enable and allow it.";
        }
        arrayList.add(new Step(str13, str14, str, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda21
            @Override // com.spark.PermissionsActivity.Check
            public final boolean done() {
                return this.f$0.m۳۵۸lambda$buildSteps$0$comsparkPermissionsActivity();
            }
        }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۵۹lambda$buildSteps$1$comsparkPermissionsActivity();
            }
        }));
        boolean z2 = this.isPersian;
        String str15 = z2 ? "مخاطبین" : "Contacts";
        String str16 = z2 ? "برای تماس و پیام با نام افراد" : "To call or message by name";
        if (z2) {
            str2 = "برای تماس و پیام با اسم افراد، به مخاطبین نیاز دارم. اجازه بده.";
        } else {
            str2 = "I need contacts to call or message people by name. Please allow it.";
        }
        arrayList.add(new Step(str15, str16, str2, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda11
            @Override // com.spark.PermissionsActivity.Check
            public final boolean done() {
                return this.f$0.m۳۶۵lambda$buildSteps$2$comsparkPermissionsActivity();
            }
        }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۶۶lambda$buildSteps$3$comsparkPermissionsActivity();
            }
        }));
        boolean z3 = this.isPersian;
        String str17 = z3 ? "تلفن و تماس" : "Phone & Calls";
        String str18 = z3 ? "برای تماس و پاسخ/رد تماس\u200cها" : "To call and answer/reject calls";
        if (z3) {
            str3 = "برای گرفتن و جواب دادن تماس\u200cها، دسترسی تلفن را اجازه بده.";
        } else {
            str3 = "To make and answer calls, allow phone access.";
        }
        arrayList.add(new Step(str17, str18, str3, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda13
            @Override // com.spark.PermissionsActivity.Check
            public final boolean done() {
                return this.f$0.m۳۶۷lambda$buildSteps$4$comsparkPermissionsActivity();
            }
        }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۶۸lambda$buildSteps$5$comsparkPermissionsActivity();
            }
        }));
        boolean z4 = this.isPersian;
        String str19 = z4 ? "پیامک" : "SMS";
        String str20 = z4 ? "برای ارسال و خواندن پیامک" : "To send and read SMS";
        if (z4) {
            str4 = "برای خواندن و فرستادن پیامک، دسترسی پیامک را اجازه بده.";
        } else {
            str4 = "To read and send texts, allow SMS access.";
        }
        arrayList.add(new Step(str19, str20, str4, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda15
            @Override // com.spark.PermissionsActivity.Check
            public final boolean done() {
                return this.f$0.m۳۶۹lambda$buildSteps$6$comsparkPermissionsActivity();
            }
        }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۷۰lambda$buildSteps$7$comsparkPermissionsActivity();
            }
        }));
        if (Build.VERSION.SDK_INT >= 33) {
            boolean z5 = this.isPersian;
            String str21 = z5 ? "نمایش اعلان\u200cها" : "Show Notifications";
            String str22 = z5 ? "برای نشان دادن یادآورها و اعلان\u200cها" : "To show reminders and alerts";
            if (z5) {
                str12 = "اجازه بده اعلان\u200cها و یادآورها را نشانت بدهم.";
            } else {
                str12 = "Allow me to show you notifications and reminders.";
            }
            arrayList.add(new Step(str21, str22, str12, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda17
                @Override // com.spark.PermissionsActivity.Check
                public final boolean done() {
                    return this.f$0.m۳۷۱lambda$buildSteps$8$comsparkPermissionsActivity();
                }
            }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda18
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۷۲lambda$buildSteps$9$comsparkPermissionsActivity();
                }
            }));
        }
        if (needsRestricted()) {
            boolean z6 = this.isPersian;
            String str23 = z6 ? "آزادسازی دسترسی\u200cهای محدودشده" : "Allow Restricted Settings";
            if (z6) {
                str10 = "چون برنامه از بیرونِ گوگل\u200cپلی نصب شده، اول باید این را آزاد کنی";
            } else {
                str10 = "Since the app was installed outside Google Play, allow this first";
            }
            String str24 = str10;
            if (z6) {
                str11 = "اول باید دسترسی\u200cهای محدودشده را آزاد کنی، وگرنه دو مورد بعدی خاکستری و غیرفعال می\u200cمانند. روی دکمه بزن تا صفحه\u200cی اطلاعات برنامه باز شود، بعد روی سه\u200cنقطه\u200cی بالا بزن و گزینه\u200cی Allow restricted settings را انتخاب کن و برگرد.";
            } else {
                str11 = "First you must allow restricted settings, otherwise the next two will stay greyed out. Tap the button to open app info, then tap the three-dot menu at the top and choose Allow restricted settings, then come back.";
            }
            arrayList.add(new Step(str23, str24, str11, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda22
                @Override // com.spark.PermissionsActivity.Check
                public final boolean done() {
                    return this.f$0.restrictedDone();
                }
            }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda23
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۶۰lambda$buildSteps$10$comsparkPermissionsActivity();
                }
            }));
        }
        boolean z7 = this.isPersian;
        String str25 = z7 ? "دسترسی به اعلان\u200cها" : "Notification Access";
        String str26 = z7 ? "برای خواندن اعلان\u200cها و پیام\u200cهای برنامه\u200cها" : "To read app notifications and messages";
        if (z7) {
            str5 = "برای خواندن اعلان\u200cها و پیامک\u200cها، در صفحه\u200cای که باز می\u200cشود اسپارک را پیدا کن و روشنش کن، بعد برگرد.";
        } else {
            str5 = "To read notifications and texts, find Spark in the screen that opens and turn it on, then come back.";
        }
        arrayList.add(new Step(str25, str26, str5, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda24
            @Override // com.spark.PermissionsActivity.Check
            public final boolean done() {
                return this.f$0.isNotificationListenerEnabled();
            }
        }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۶۱lambda$buildSteps$11$comsparkPermissionsActivity();
            }
        }));
        boolean z8 = this.isPersian;
        String str27 = z8 ? "سرویس دسترسی\u200cپذیری" : "Accessibility Service";
        String str28 = z8 ? "برای اجرای خودکار کارها در اپ\u200cها" : "To automate tasks inside apps";
        if (z8) {
            str6 = "برای انجام خودکار کارها در اپ\u200cها، در صفحه\u200cی دسترسی\u200cپذیری اسپارک را پیدا کن و روشنش کن، بعد برگرد.";
        } else {
            str6 = "To automate tasks in apps, find Spark in the accessibility screen and turn it on, then come back.";
        }
        arrayList.add(new Step(str27, str28, str6, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda26
            @Override // com.spark.PermissionsActivity.Check
            public final boolean done() {
                return this.f$0.isAccessibilityEnabled();
            }
        }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۶۲lambda$buildSteps$12$comsparkPermissionsActivity();
            }
        }));
        boolean z9 = this.isPersian;
        String str29 = z9 ? "نمایش روی برنامه\u200cهای دیگر" : "Display Over Other Apps";
        String str30 = z9 ? "برای دکمه\u200cی شناور و فعال\u200cسازی از هر جا" : "For the floating button and anywhere activation";
        if (z9) {
            str7 = "برای نمایش روی برنامه\u200cهای دیگر، در صفحه\u200cای که باز می\u200cشود اجازه را روشن کن.";
        } else {
            str7 = "To display over other apps, turn on the permission in the screen that opens.";
        }
        arrayList.add(new Step(str29, str30, str7, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda4
            @Override // com.spark.PermissionsActivity.Check
            public final boolean done() {
                return this.f$0.canDrawOverlays();
            }
        }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۶۳lambda$buildSteps$13$comsparkPermissionsActivity();
            }
        }));
        boolean z10 = this.isPersian;
        String str31 = z10 ? "مصرف باتری بدون محدودیت" : "Unrestricted Battery";
        String str32 = z10 ? "برای کار دائمی در پس\u200cزمینه" : "For always-on background work";
        if (z10) {
            str8 = "برای اینکه همیشه در پس\u200cزمینه بیدار بمانم، محدودیت باتری را بردار و اجازه بده.";
        } else {
            str8 = "So I stay awake in the background, remove the battery restriction and allow it.";
        }
        arrayList.add(new Step(str31, str32, str8, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda6
            @Override // com.spark.PermissionsActivity.Check
            public final boolean done() {
                return this.f$0.isIgnoringBattery();
            }
        }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.openBatterySettings();
            }
        }));
        if (Build.VERSION.SDK_INT >= 31) {
            boolean z11 = this.isPersian;
            String str33 = z11 ? "آلارم دقیق" : "Exact Alarms";
            String str34 = z11 ? "برای یادآورهای سر وقت" : "For on-time reminders";
            if (z11) {
                str9 = "برای یادآورهای سرِوقت، آلارم دقیق را اجازه بده.";
            } else {
                str9 = "For on-time reminders, allow exact alarms.";
            }
            arrayList.add(new Step(str33, str34, str9, new Check() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda9
                @Override // com.spark.PermissionsActivity.Check
                public final boolean done() {
                    return this.f$0.canScheduleExactAlarms();
                }
            }, new Runnable() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۶۴lambda$buildSteps$14$comsparkPermissionsActivity();
                }
            }));
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: lambda$buildSteps$0$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ boolean m۳۵۸lambda$buildSteps$0$comsparkPermissionsActivity() {
        return hasPerm("android.permission.RECORD_AUDIO");
    }

    /* JADX INFO: renamed from: lambda$buildSteps$1$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۵۹lambda$buildSteps$1$comsparkPermissionsActivity() {
        requestRuntime(new String[]{"android.permission.RECORD_AUDIO"});
    }

    /* JADX INFO: renamed from: lambda$buildSteps$2$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ boolean m۳۶۵lambda$buildSteps$2$comsparkPermissionsActivity() {
        return hasPerm("android.permission.READ_CONTACTS");
    }

    /* JADX INFO: renamed from: lambda$buildSteps$3$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۶۶lambda$buildSteps$3$comsparkPermissionsActivity() {
        requestRuntime(new String[]{"android.permission.READ_CONTACTS"});
    }

    /* JADX INFO: renamed from: lambda$buildSteps$4$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ boolean m۳۶۷lambda$buildSteps$4$comsparkPermissionsActivity() {
        return hasPerm("android.permission.CALL_PHONE") && hasPerm("android.permission.READ_PHONE_STATE");
    }

    /* JADX INFO: renamed from: lambda$buildSteps$5$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۶۸lambda$buildSteps$5$comsparkPermissionsActivity() {
        requestRuntime(new String[]{"android.permission.CALL_PHONE", "android.permission.READ_PHONE_STATE", "android.permission.READ_CALL_LOG", "android.permission.ANSWER_PHONE_CALLS"});
    }

    /* JADX INFO: renamed from: lambda$buildSteps$6$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ boolean m۳۶۹lambda$buildSteps$6$comsparkPermissionsActivity() {
        return hasPerm("android.permission.SEND_SMS") && hasPerm("android.permission.RECEIVE_SMS");
    }

    /* JADX INFO: renamed from: lambda$buildSteps$7$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۷۰lambda$buildSteps$7$comsparkPermissionsActivity() {
        requestRuntime(new String[]{"android.permission.SEND_SMS", "android.permission.RECEIVE_SMS", "android.permission.READ_SMS"});
    }

    /* JADX INFO: renamed from: lambda$buildSteps$8$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ boolean m۳۷۱lambda$buildSteps$8$comsparkPermissionsActivity() {
        return hasPerm("android.permission.POST_NOTIFICATIONS");
    }

    /* JADX INFO: renamed from: lambda$buildSteps$9$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۷۲lambda$buildSteps$9$comsparkPermissionsActivity() {
        requestRuntime(new String[]{"android.permission.POST_NOTIFICATIONS"});
    }

    /* JADX INFO: renamed from: lambda$buildSteps$10$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۶۰lambda$buildSteps$10$comsparkPermissionsActivity() {
        this.sh.edit().putBoolean("perm_restricted_done", true).apply();
        openSettings(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + getPackageName())));
    }

    /* JADX INFO: renamed from: lambda$buildSteps$11$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۶۱lambda$buildSteps$11$comsparkPermissionsActivity() {
        openSettings(new Intent("android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"));
    }

    /* JADX INFO: renamed from: lambda$buildSteps$12$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۶۲lambda$buildSteps$12$comsparkPermissionsActivity() {
        openSettings(new Intent("android.settings.ACCESSIBILITY_SETTINGS"));
    }

    /* JADX INFO: renamed from: lambda$buildSteps$13$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۶۳lambda$buildSteps$13$comsparkPermissionsActivity() {
        openSettings(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + getPackageName())));
    }

    /* JADX INFO: renamed from: lambda$buildSteps$14$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۶۴lambda$buildSteps$14$comsparkPermissionsActivity() {
        openSettings(new Intent("android.settings.REQUEST_SCHEDULE_EXACT_ALARM", Uri.parse("package:" + getPackageName())));
    }

    private void buildRows() {
        String str;
        String str2;
        this.container.removeAllViews();
        List<Step> listBuildSteps = buildSteps();
        int size = listBuildSteps.size();
        int i = 0;
        int i2 = -1;
        for (int i3 = 0; i3 < size; i3++) {
            if (safeCheck(listBuildSteps.get(i3))) {
                i++;
            } else if (i2 == -1) {
                i2 = i3;
            }
        }
        TextView textView = new TextView(this);
        textView.setText(this.isPersian ? "راهنمای دسترسی\u200cها" : "Permissions Setup");
        textView.setTextColor(-1);
        textView.setTextSize(2, 18.0f);
        textView.setGravity(3);
        textView.setTypeface(null, 1);
        this.container.addView(textView);
        TextView textView2 = new TextView(this);
        if (this.isPersian) {
            str = "یکی\u200cیکی و به ترتیب فعال کن تا قاطی نشود. فقط موردِ روشن\u200cشده را فعال کن.";
        } else {
            str = "Enable them one by one, in order, so nothing gets mixed up. Just do the highlighted one.";
        }
        textView2.setText(str);
        textView2.setTextColor(-4342339);
        textView2.setTextSize(2, 12.0f);
        textView2.setGravity(3);
        textView2.setPadding(0, dp(6), 0, dp(4));
        this.container.addView(textView2);
        TextView textView3 = new TextView(this);
        textView3.setText(this.isPersian ? i + " از " + size + " فعال شد" : i + " of " + size + " done");
        textView3.setTextColor(-10044566);
        textView3.setTextSize(2, 11.0f);
        textView3.setGravity(3);
        textView3.setTypeface(null, 1);
        textView3.setPadding(0, 0, 0, dp(12));
        this.container.addView(textView3);
        int i4 = 0;
        while (i4 < size) {
            addRow(listBuildSteps.get(i4), safeCheck(listBuildSteps.get(i4)) ? 0 : i4 == i2 ? 1 : 2);
            i4++;
        }
        boolean z = i2 == -1;
        TextView textView4 = new TextView(this);
        if (z) {
            str2 = this.isPersian ? "تمام! بازگشت" : "All set! Done";
        } else {
            str2 = this.isPersian ? "بازگشت" : "Done";
        }
        textView4.setText(str2);
        textView4.setGravity(17);
        textView4.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        textView4.setTextSize(2, 14.0f);
        textView4.setTypeface(null, 1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-1);
        gradientDrawable.setCornerRadius(dp(26));
        textView4.setBackground(gradientDrawable);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(180), -2);
        layoutParams.gravity = 1;
        layoutParams.topMargin = dp(24);
        layoutParams.bottomMargin = dp(28);
        textView4.setLayoutParams(layoutParams);
        textView4.setPadding(dp(24), dp(13), dp(24), dp(13));
        textView4.setOnClickListener(new View.OnClickListener() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۳۵۷lambda$buildRows$15$comsparkPermissionsActivity(view);
            }
        });
        this.container.addView(textView4);
        Fonts.apply(this.container);
        if (i2 != -1 && i2 != this.lastSpokenStep) {
            this.lastSpokenStep = i2;
            speakOut(listBuildSteps.get(i2).voice);
        } else {
            if (i2 != -1 || this.lastSpokenStep == -2) {
                return;
            }
            this.lastSpokenStep = -2;
            speakOut(this.isPersian ? "همه\u200cی دسترسی\u200cها فعال شد. حالا اسپارک کامل کار می\u200cکند." : "All permissions are enabled. Spark is fully ready now.");
        }
    }

    /* JADX INFO: renamed from: lambda$buildRows$15$com-spark-PermissionsActivity, reason: not valid java name */
    /* synthetic */ void m۳۵۷lambda$buildRows$15$comsparkPermissionsActivity(View view) {
        finish();
    }

    private boolean safeCheck(Step step) {
        try {
            return step.check.done();
        } catch (Exception unused) {
            return false;
        }
    }

    private void addRow(final Step step, int i) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        int iDp = dp(12);
        linearLayout.setPadding(iDp, iDp, iDp, iDp);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(6);
        layoutParams.bottomMargin = dp(6);
        linearLayout.setLayoutParams(layoutParams);
        if (i == 1) {
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-15395563);
            gradientDrawable.setCornerRadius(dp(14));
            gradientDrawable.setStroke(dp(1), -12961222);
            linearLayout.setBackground(gradientDrawable);
            TextView textView = new TextView(this);
            textView.setText(this.isPersian ? "همین را فعال کن" : "Enable this now");
            textView.setTextColor(-1);
            textView.setTextSize(2, 10.0f);
            textView.setTypeface(null, 1);
            textView.setGravity(3);
            textView.setPadding(0, 0, 0, dp(6));
            linearLayout.addView(textView);
        }
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        linearLayout3.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textView2 = new TextView(this);
        textView2.setText(step.title);
        textView2.setTextColor(-1);
        textView2.setTextSize(2, 13.0f);
        textView2.setGravity(3);
        textView2.setTypeface(null, 1);
        linearLayout3.addView(textView2);
        TextView textView3 = new TextView(this);
        textView3.setText(step.desc);
        textView3.setTextColor(-6381922);
        textView3.setTextSize(2, 11.0f);
        textView3.setGravity(3);
        textView3.setPadding(0, dp(3), 0, 0);
        linearLayout3.addView(textView3);
        linearLayout2.addView(linearLayout3);
        TextView textView4 = new TextView(this);
        textView4.setTextSize(2, 12.0f);
        if (i == 0) {
            textView4.setText(this.isPersian ? "فعال ✓" : "On ✓");
            textView4.setTextColor(-10044566);
            textView4.setTypeface(null, 1);
            textView4.setPadding(dp(10), dp(8), dp(10), dp(8));
        } else if (i == 1) {
            textView4.setText(this.isPersian ? "فعال\u200cسازی" : "Enable");
            textView4.setTextColor(ViewCompat.MEASURED_STATE_MASK);
            textView4.setTypeface(null, 1);
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setColor(-1);
            gradientDrawable2.setCornerRadius(dp(20));
            textView4.setBackground(gradientDrawable2);
            textView4.setPadding(dp(18), dp(9), dp(18), dp(9));
            textView4.setOnClickListener(new View.OnClickListener() { // from class: com.spark.PermissionsActivity$$ExternalSyntheticLambda19
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    step.action.run();
                }
            });
        } else {
            textView4.setText(this.isPersian ? "بعدی" : "Next");
            textView4.setTextColor(-10395295);
            textView4.setPadding(dp(10), dp(8), dp(10), dp(8));
        }
        linearLayout2.addView(textView4);
        linearLayout.addView(linearLayout2);
        if (i == 2) {
            linearLayout.setAlpha(0.45f);
        }
        this.container.addView(linearLayout);
        if (i != 1) {
            View view = new View(this);
            view.setLayoutParams(new LinearLayout.LayoutParams(-1, Math.max(1, dp(1))));
            view.setBackgroundColor(-15395563);
            this.container.addView(view);
        }
    }

    private boolean installedFromPlay() {
        String installerPackageName;
        try {
            if (Build.VERSION.SDK_INT >= 30) {
                installerPackageName = getPackageManager().getInstallSourceInfo(getPackageName()).getInstallingPackageName();
            } else {
                installerPackageName = getPackageManager().getInstallerPackageName(getPackageName());
            }
            return "com.android.vending".equals(installerPackageName);
        } catch (Exception unused) {
            return false;
        }
    }

    private boolean needsRestricted() {
        if (Build.VERSION.SDK_INT >= 33 && !installedFromPlay()) {
            return (isNotificationListenerEnabled() && isAccessibilityEnabled()) ? false : true;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean restrictedDone() {
        return this.sh.getBoolean("perm_restricted_done", false) || isNotificationListenerEnabled() || isAccessibilityEnabled();
    }

    private boolean hasPerm(String str) {
        return ContextCompat.checkSelfPermission(this, str) == 0;
    }

    private void requestRuntime(String[] strArr) {
        try {
            ActivityCompat.requestPermissions(this, strArr, REQ);
        } catch (Exception unused) {
        }
    }

    private void openSettings(Intent intent) {
        try {
            try {
                startActivity(intent);
            } catch (Exception unused) {
                startActivity(new Intent("android.settings.SETTINGS"));
            }
        } catch (Exception unused2) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openBatterySettings() {
        try {
            startActivity(new Intent("android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS", Uri.parse("package:" + getPackageName())));
        } catch (Exception unused) {
            openSettings(new Intent("android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isNotificationListenerEnabled() {
        String string = Settings.Secure.getString(getContentResolver(), "enabled_notification_listeners");
        return string != null && string.contains(getPackageName());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isAccessibilityEnabled() {
        String string;
        try {
            return Settings.Secure.getInt(getContentResolver(), "accessibility_enabled", 0) == 1 && (string = Settings.Secure.getString(getContentResolver(), "enabled_accessibility_services")) != null && string.contains(getPackageName());
        } catch (Exception unused) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean canDrawOverlays() {
        return Settings.canDrawOverlays(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isIgnoringBattery() {
        PowerManager powerManager = (PowerManager) getSystemService("power");
        return powerManager != null && powerManager.isIgnoringBatteryOptimizations(getPackageName());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean canScheduleExactAlarms() {
        if (Build.VERSION.SDK_INT < 31) {
            return true;
        }
        AlarmManager alarmManager = (AlarmManager) getSystemService(NotificationCompat.CATEGORY_ALARM);
        return alarmManager != null && alarmManager.canScheduleExactAlarms();
    }

    private int dp(int i) {
        return Math.round(getResources().getDisplayMetrics().density * i);
    }

    @Override // com.spark.BaseAssistantActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        buildRows();
    }
}
