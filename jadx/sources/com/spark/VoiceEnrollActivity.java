package com.spark;

import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioRecord;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;
import androidx.core.text.util.LocalePreferences;
import androidx.core.view.ViewCompat;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class VoiceEnrollActivity extends AppCompatActivity {
    private static final int RECORD_SECONDS = 2;
    private static final int REQ_MIC = 9200;
    private static final int SAMPLE_COUNT = 4;
    private static final int SAMPLE_RATE = 16000;
    private TextView actionBtn;
    private OpenWakeWordDetector detector;
    private boolean isPersian;
    private TextView reBtn;
    private SharedPreferences sh;
    private TextView statusText;
    private final Handler main = new Handler(Looper.getMainLooper());
    private volatile boolean running = false;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        String str;
        super.onCreate(bundle);
        SharedPreferences sharedPreferences = getSharedPreferences("sh", 0);
        this.sh = sharedPreferences;
        this.isPersian = LocalePreferences.CalendarType.PERSIAN.equals(sharedPreferences.getString("s_language", LocalePreferences.CalendarType.PERSIAN));
        if (getWindow() != null) {
            getWindow().setStatusBarColor(ViewCompat.MEASURED_STATE_MASK);
            getWindow().setNavigationBarColor(ViewCompat.MEASURED_STATE_MASK);
        }
        ScrollView scrollView = new ScrollView(this);
        scrollView.setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
        scrollView.setFillViewport(true);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        int iDp = dp(24);
        linearLayout.setPadding(iDp, iDp, iDp, iDp);
        TextView textView = new TextView(this);
        textView.setText(this.isPersian ? "ثبت صدای شما" : "Enroll Your Voice");
        textView.setTextColor(-1);
        textView.setTextSize(2, 20.0f);
        textView.setGravity(17);
        textView.setTypeface(null, 1);
        linearLayout.addView(textView);
        TextView textView2 = new TextView(this);
        this.statusText = textView2;
        if (this.isPersian) {
            str = "می\u200cخواهیم اسپارک فقط با صدای شما بیدار شود. چند بار عبارت «هی اسپارک» را می\u200cگویید تا صدایتان را یاد بگیرد.";
        } else {
            str = "Spark will only wake to your voice. You'll say “Hey Spark” a few times so it can learn your voice.";
        }
        textView2.setText(str);
        this.statusText.setTextColor(-4342339);
        this.statusText.setTextSize(2, 13.0f);
        this.statusText.setGravity(17);
        this.statusText.setPadding(0, dp(16), 0, dp(24));
        linearLayout.addView(this.statusText);
        TextView textView3 = new TextView(this);
        this.actionBtn = textView3;
        textView3.setText(this.isPersian ? "شروع" : "Start");
        this.actionBtn.setGravity(17);
        this.actionBtn.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.actionBtn.setTextSize(2, 15.0f);
        this.actionBtn.setTypeface(null, 1);
        this.actionBtn.setBackground(pill(-1));
        this.actionBtn.setPadding(dp(40), dp(13), dp(40), dp(13));
        this.actionBtn.setOnClickListener(new View.OnClickListener() { // from class: com.spark.VoiceEnrollActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۳۹۸lambda$onCreate$0$comsparkVoiceEnrollActivity(view);
            }
        });
        linearLayout.addView(this.actionBtn);
        TextView textView4 = new TextView(this);
        this.reBtn = textView4;
        textView4.setText(this.isPersian ? "ضبط دوباره\u200cی صدا" : "Re-record my voice");
        this.reBtn.setGravity(17);
        this.reBtn.setTextColor(-2039584);
        this.reBtn.setTextSize(2, 13.0f);
        this.reBtn.setBackground(pillOutline(-10855846));
        this.reBtn.setPadding(dp(32), dp(11), dp(32), dp(11));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = dp(14);
        this.reBtn.setLayoutParams(layoutParams);
        this.reBtn.setVisibility(OpenWakeWordDetector.loadProfile(this) == null ? 8 : 0);
        this.reBtn.setOnClickListener(new View.OnClickListener() { // from class: com.spark.VoiceEnrollActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۳۹۹lambda$onCreate$1$comsparkVoiceEnrollActivity(view);
            }
        });
        linearLayout.addView(this.reBtn);
        scrollView.addView(linearLayout);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
        frameLayout.addView(scrollView, new FrameLayout.LayoutParams(-1, -1));
        setContentView(frameLayout);
        ScrollHintHelper.attach(scrollView);
        Fonts.apply(frameLayout);
    }

    /* JADX INFO: renamed from: lambda$onCreate$0$com-spark-VoiceEnrollActivity, reason: not valid java name */
    /* synthetic */ void m۳۹۸lambda$onCreate$0$comsparkVoiceEnrollActivity(View view) {
        onActionClicked();
    }

    /* JADX INFO: renamed from: lambda$onCreate$1$com-spark-VoiceEnrollActivity, reason: not valid java name */
    /* synthetic */ void m۳۹۹lambda$onCreate$1$comsparkVoiceEnrollActivity(View view) {
        if (this.running) {
            return;
        }
        startEnrollment();
    }

    private GradientDrawable pill(int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(28));
        return gradientDrawable;
    }

    private GradientDrawable pillOutline(int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(0);
        gradientDrawable.setCornerRadius(dp(28));
        gradientDrawable.setStroke(dp(1), i);
        return gradientDrawable;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        notifyService(SparkVoiceService.ACTION_ASSISTANT_FG);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
        notifyService(SparkVoiceService.ACTION_ASSISTANT_BG);
    }

    private void notifyService(String str) {
        try {
            Intent intent = new Intent(str);
            intent.setPackage(getPackageName());
            sendBroadcast(intent);
        } catch (Exception unused) {
        }
    }

    private void onActionClicked() {
        if (this.running) {
            return;
        }
        if (ContextCompat.checkSelfPermission(this, "android.permission.RECORD_AUDIO") != 0) {
            ActivityCompat.requestPermissions(this, new String[]{"android.permission.RECORD_AUDIO"}, REQ_MIC);
        } else {
            startEnrollment();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == REQ_MIC && iArr.length > 0 && iArr[0] == 0) {
            startEnrollment();
        }
    }

    private void startEnrollment() {
        this.running = true;
        this.actionBtn.setVisibility(8);
        TextView textView = this.reBtn;
        if (textView != null) {
            textView.setVisibility(8);
        }
        new Thread(new Runnable() { // from class: com.spark.VoiceEnrollActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.enrollWorker();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void enrollWorker() {
        OpenWakeWordDetector openWakeWordDetector = new OpenWakeWordDetector(this, "hey_spark.onnx", 0.5f, null);
        this.detector = openWakeWordDetector;
        if (!openWakeWordDetector.init()) {
            finishWithError();
            return;
        }
        ArrayList<float[]> arrayList = new ArrayList();
        int i = 0;
        int i2 = 0;
        while (i2 < 4) {
            i2++;
            setStatus(this.isPersian ? "آماده شو... نمونه\u200cی " + i2 + " از 4" : "Get ready... sample " + i2 + " of 4");
            sleep(900L);
            setStatus(this.isPersian ? "حالا بگو: «هی اسپارک»" : "Now say: “Hey Spark”");
            short[] sArrRecordClip = recordClip(2);
            if (sArrRecordClip == null) {
                finishWithError();
                return;
            }
            float[] fArrComputeMeanEmbedding = this.detector.computeMeanEmbedding(sArrRecordClip);
            if (fArrComputeMeanEmbedding != null) {
                arrayList.add(fArrComputeMeanEmbedding);
            }
            setStatus(this.isPersian ? "گرفتم ✓" : "Got it ✓");
            sleep(500L);
        }
        if (arrayList.size() < 3) {
            finishWithError();
            return;
        }
        int length = ((float[]) arrayList.get(0)).length;
        float[] fArr = new float[length];
        for (float[] fArr2 : arrayList) {
            for (int i3 = 0; i3 < length; i3++) {
                fArr[i3] = fArr[i3] + fArr2[i3];
            }
        }
        for (int i4 = 0; i4 < length; i4++) {
            fArr[i4] = fArr[i4] / arrayList.size();
        }
        float fMin = 1.0f;
        while (i < arrayList.size()) {
            int i5 = i + 1;
            for (int i6 = i5; i6 < arrayList.size(); i6++) {
                fMin = Math.min(fMin, OpenWakeWordDetector.cosine((float[]) arrayList.get(i), (float[]) arrayList.get(i6)));
            }
            i = i5;
        }
        try {
            OpenWakeWordDetector.saveProfile(this, fArr, Math.max(0.3f, fMin - 0.08f));
            this.sh.edit().putString("voice_mode", "owner").apply();
            this.detector.close();
            this.main.post(new Runnable() { // from class: com.spark.VoiceEnrollActivity$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۹۵lambda$enrollWorker$3$comsparkVoiceEnrollActivity();
                }
            });
        } catch (Exception unused) {
            finishWithError();
        }
    }

    /* JADX INFO: renamed from: lambda$enrollWorker$3$com-spark-VoiceEnrollActivity, reason: not valid java name */
    /* synthetic */ void m۳۹۵lambda$enrollWorker$3$comsparkVoiceEnrollActivity() {
        String str;
        TextView textView = this.statusText;
        if (this.isPersian) {
            str = "عالی شد! از این به بعد اسپارک فقط با صدای تو بیدار می\u200cشود. اگر خواستی، از همان صفحه\u200cی تنظیمات می\u200cتوانی به حالت «همه» برگردانی.";
        } else {
            str = "Done! Spark will now wake only to your voice. You can switch back to “everyone” from the settings page anytime.";
        }
        textView.setText(str);
        this.actionBtn.setText(this.isPersian ? "پایان" : "Finish");
        this.actionBtn.setVisibility(0);
        this.actionBtn.setOnClickListener(new View.OnClickListener() { // from class: com.spark.VoiceEnrollActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۳۹۴lambda$enrollWorker$2$comsparkVoiceEnrollActivity(view);
            }
        });
        TextView textView2 = this.reBtn;
        if (textView2 != null) {
            textView2.setText(this.isPersian ? "ضبط دوباره\u200cی صدا" : "Re-record my voice");
            this.reBtn.setVisibility(0);
        }
        this.running = false;
    }

    /* JADX INFO: renamed from: lambda$enrollWorker$2$com-spark-VoiceEnrollActivity, reason: not valid java name */
    /* synthetic */ void m۳۹۴lambda$enrollWorker$2$comsparkVoiceEnrollActivity(View view) {
        finish();
    }

    private short[] recordClip(int i) {
        int i2 = i * SAMPLE_RATE;
        try {
            AudioRecord audioRecord = new AudioRecord(6, SAMPLE_RATE, 16, 2, Math.max(AudioRecord.getMinBufferSize(SAMPLE_RATE, 16, 2), 4096));
            if (audioRecord.getState() != 1) {
                try {
                    audioRecord.release();
                } catch (Exception unused) {
                }
                return null;
            }
            short[] sArr = new short[i2];
            try {
                try {
                    audioRecord.startRecording();
                    short[] sArr2 = new short[1280];
                    int i3 = 0;
                    while (i3 < i2) {
                        int i4 = audioRecord.read(sArr2, 0, 1280);
                        if (i4 <= 0) {
                            break;
                        }
                        int iMin = Math.min(i4, i2 - i3);
                        System.arraycopy(sArr2, 0, sArr, i3, iMin);
                        i3 += iMin;
                        audioRecord.release();
                    }
                    try {
                        audioRecord.stop();
                    } catch (Exception unused2) {
                    }
                    try {
                        audioRecord.release();
                    } catch (Exception unused3) {
                    }
                    return sArr;
                } catch (Exception unused4) {
                    audioRecord.stop();
                    audioRecord.release();
                    return null;
                } catch (Throwable th) {
                    try {
                        audioRecord.stop();
                    } catch (Exception unused5) {
                    }
                    try {
                        audioRecord.release();
                        throw th;
                    } catch (Exception unused6) {
                        throw th;
                    }
                }
            } catch (Exception unused7) {
            }
        } catch (Exception unused8) {
        }
        return null;
    }

    private void setStatus(final String str) {
        this.main.post(new Runnable() { // from class: com.spark.VoiceEnrollActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۴۰۰lambda$setStatus$4$comsparkVoiceEnrollActivity(str);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setStatus$4$com-spark-VoiceEnrollActivity, reason: not valid java name */
    /* synthetic */ void m۴۰۰lambda$setStatus$4$comsparkVoiceEnrollActivity(String str) {
        this.statusText.setText(str);
    }

    private void sleep(long j) {
        try {
            Thread.sleep(j);
        } catch (InterruptedException unused) {
        }
    }

    private void finishWithError() {
        OpenWakeWordDetector openWakeWordDetector = this.detector;
        if (openWakeWordDetector != null) {
            try {
                openWakeWordDetector.close();
            } catch (Exception unused) {
            }
        }
        this.main.post(new Runnable() { // from class: com.spark.VoiceEnrollActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۹۷lambda$finishWithError$6$comsparkVoiceEnrollActivity();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$finishWithError$6$com-spark-VoiceEnrollActivity, reason: not valid java name */
    /* synthetic */ void m۳۹۷lambda$finishWithError$6$comsparkVoiceEnrollActivity() {
        String str;
        TextView textView = this.statusText;
        if (this.isPersian) {
            str = "ثبت صدا کامل نشد. دوباره تلاش کن.";
        } else {
            str = "Enrollment failed. Please try again.";
        }
        textView.setText(str);
        this.actionBtn.setText(this.isPersian ? "تلاش دوباره" : "Try again");
        this.actionBtn.setVisibility(0);
        this.actionBtn.setOnClickListener(new View.OnClickListener() { // from class: com.spark.VoiceEnrollActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۳۹۶lambda$finishWithError$5$comsparkVoiceEnrollActivity(view);
            }
        });
        this.running = false;
    }

    /* JADX INFO: renamed from: lambda$finishWithError$5$com-spark-VoiceEnrollActivity, reason: not valid java name */
    /* synthetic */ void m۳۹۶lambda$finishWithError$5$comsparkVoiceEnrollActivity(View view) {
        onActionClicked();
    }

    private int dp(int i) {
        return Math.round(getResources().getDisplayMetrics().density * i);
    }
}
