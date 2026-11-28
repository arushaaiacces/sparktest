package com.spark;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioRecord;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.provider.Settings;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.core.text.util.LocalePreferences;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public class SparkVoiceService extends Service {
    public static final String ACTION_ALERT = "com.spark.ALERT";
    public static final String ACTION_ASSISTANT_BG = "com.spark.ASSISTANT_BG";
    public static final String ACTION_ASSISTANT_FG = "com.spark.ASSISTANT_FG";
    public static final String CHANNEL_ID = "spark_voice_bg";
    public static final int NOTIF_ID = 7700;
    private static final int SAMPLE_RATE = 16000;
    private static final String WAKE_MODEL = "hey_spark.onnx";
    private static final float WAKE_THRESHOLD = 0.5f;
    private AudioRecord audioRecord;
    private View bubbleView;
    private OpenWakeWordDetector detector;
    private WindowManager windowManager;
    private volatile boolean serviceRunning = false;
    private volatile boolean micLoopRunning = false;
    private volatile boolean paused = false;
    private volatile boolean assistantForeground = false;
    private final ExecutorService executor = Executors.newSingleThreadExecutor();
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private boolean receiverRegistered = false;
    private boolean bubbleShown = false;
    private final BroadcastReceiver assistantStateReceiver = new BroadcastReceiver() { // from class: com.spark.SparkVoiceService.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null || intent.getAction() == null) {
                return;
            }
            if (SparkVoiceService.ACTION_ASSISTANT_FG.equals(intent.getAction())) {
                SparkVoiceService.this.assistantForeground = true;
                SparkVoiceService.this.pauseMic();
                SparkVoiceService.this.hideBubble();
            } else if (SparkVoiceService.ACTION_ASSISTANT_BG.equals(intent.getAction())) {
                SparkVoiceService.this.assistantForeground = false;
                SparkVoiceService.this.resumeMic();
                SparkVoiceService.this.showBubble();
            }
        }
    };
    private int micRetryCount = 0;

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public void onTaskRemoved(Intent intent) {
        HomeActivity.ALIVE = false;
        super.onTaskRemoved(intent);
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        createChannel();
        if (this.receiverRegistered) {
            return;
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(ACTION_ASSISTANT_FG);
        intentFilter.addAction(ACTION_ASSISTANT_BG);
        ContextCompat.registerReceiver(this, this.assistantStateReceiver, intentFilter, 4);
        this.receiverRegistered = true;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        startForegroundInternal();
        if (ContextCompat.checkSelfPermission(this, "android.permission.RECORD_AUDIO") != 0) {
            stopSelf();
            return 2;
        }
        this.serviceRunning = true;
        if (intent != null && ACTION_ALERT.equals(intent.getAction())) {
            launchAssistantAlert(intent);
            return 1;
        }
        if (!this.assistantForeground) {
            startEngineIfNeeded();
            this.mainHandler.post(new Runnable() { // from class: com.spark.SparkVoiceService$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.showBubble();
                }
            });
        }
        return 1;
    }

    public static void maybePopAlert(Context context, String str, String str2, String str3, String str4, String str5) {
        try {
            SharedPreferences sharedPreferences = context.getSharedPreferences("sh", 0);
            if ("true".equals(sharedPreferences.getString("hey", "false")) && "true".equals(sharedPreferences.getString("feat_auto_alert", "false")) && !BaseAssistantActivity.ASSISTANT_VISIBLE) {
                if ("sms".equals(str) && "false".equals(sharedPreferences.getString("feat_sms_read", "true"))) {
                    return;
                }
                if ("notif".equals(str) && "false".equals(sharedPreferences.getString("feat_notif_read", "true"))) {
                    return;
                }
                Intent intent = new Intent(context, (Class<?>) SparkVoiceService.class);
                intent.setAction(ACTION_ALERT);
                intent.putExtra("alert_type", str);
                intent.putExtra("alert_app", str2);
                intent.putExtra("alert_sender", str3);
                intent.putExtra("alert_number", str4);
                intent.putExtra("alert_message", str5);
                ContextCompat.startForegroundService(context, intent);
            }
        } catch (Exception unused) {
        }
    }

    private void launchAssistantAlert(Intent intent) {
        this.paused = true;
        stopMicLoop();
        final String stringExtra = intent.getStringExtra("alert_type");
        final String stringExtra2 = intent.getStringExtra("alert_app");
        final String stringExtra3 = intent.getStringExtra("alert_sender");
        final String stringExtra4 = intent.getStringExtra("alert_number");
        final String stringExtra5 = intent.getStringExtra("alert_message");
        this.mainHandler.post(new Runnable() { // from class: com.spark.SparkVoiceService$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۸۷lambda$launchAssistantAlert$0$comsparkSparkVoiceService(stringExtra, stringExtra2, stringExtra3, stringExtra4, stringExtra5);
            }
        });
        this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.SparkVoiceService$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۸۸lambda$launchAssistantAlert$1$comsparkSparkVoiceService();
            }
        }, 8000L);
    }

    /* JADX INFO: renamed from: lambda$launchAssistantAlert$0$com-spark-SparkVoiceService, reason: not valid java name */
    /* synthetic */ void m۳۸۷lambda$launchAssistantAlert$0$comsparkSparkVoiceService(String str, String str2, String str3, String str4, String str5) {
        Intent intent;
        hideBubble();
        try {
            if (HomeActivity.ALIVE) {
                intent = new Intent(this, (Class<?>) HomeActivity.class);
                intent.addFlags(805437440);
            } else {
                intent = new Intent(this, (Class<?>) ButtonActivity.class);
                intent.addFlags(268566528);
            }
            intent.putExtra("alert_type", str);
            intent.putExtra("alert_app", str2);
            intent.putExtra("alert_sender", str3);
            intent.putExtra("alert_number", str4);
            intent.putExtra("alert_message", str5);
            startActivity(intent);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: lambda$launchAssistantAlert$1$com-spark-SparkVoiceService, reason: not valid java name */
    /* synthetic */ void m۳۸۸lambda$launchAssistantAlert$1$comsparkSparkVoiceService() {
        if (this.assistantForeground) {
            return;
        }
        this.paused = false;
        startEngineIfNeeded();
        showBubble();
    }

    private void startForegroundInternal() {
        boolean zEquals = LocalePreferences.CalendarType.PERSIAN.equals(getPrefs().getString("s_language", LocalePreferences.CalendarType.PERSIAN));
        Intent intent = new Intent(this, (Class<?>) HomeActivity.class);
        intent.addFlags(268435456);
        Notification notificationBuild = new NotificationCompat.Builder(this, CHANNEL_ID).setContentTitle(zEquals ? "اسپارک فعال است" : "Spark is active").setContentText(zEquals ? "در حال گوش دادن به «هی اسپارک»" : "Listening for “Hey Spark”").setSmallIcon(R.mipmap.ic_launcher).setOngoing(true).setPriority(-1).setContentIntent(PendingIntent.getActivity(this, 0, intent, 201326592)).build();
        try {
            if (Build.VERSION.SDK_INT >= 34) {
                startForeground(NOTIF_ID, notificationBuild, 128);
            } else {
                startForeground(NOTIF_ID, notificationBuild);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void createChannel() {
        NotificationManager notificationManager;
        if (Build.VERSION.SDK_INT < 26 || (notificationManager = (NotificationManager) getSystemService("notification")) == null || notificationManager.getNotificationChannel(CHANNEL_ID) != null) {
            return;
        }
        NotificationChannel notificationChannelM = FileUtil$$ExternalSyntheticApiModelOutline0.m(CHANNEL_ID, "Spark Background Voice", 2);
        notificationChannelM.setShowBadge(false);
        notificationManager.createNotificationChannel(notificationChannelM);
    }

    private SharedPreferences getPrefs() {
        return getSharedPreferences("sh", 0);
    }

    private void startEngineIfNeeded() {
        if (this.micLoopRunning || this.paused) {
            return;
        }
        OpenWakeWordDetector openWakeWordDetector = this.detector;
        if (openWakeWordDetector != null && openWakeWordDetector.isReady()) {
            startMicLoop();
        } else {
            this.executor.execute(new Runnable() { // from class: com.spark.SparkVoiceService$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۹۱lambda$startEngineIfNeeded$2$comsparkSparkVoiceService();
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$startEngineIfNeeded$2$com-spark-SparkVoiceService, reason: not valid java name */
    /* synthetic */ void m۳۹۱lambda$startEngineIfNeeded$2$comsparkSparkVoiceService() {
        try {
            OpenWakeWordDetector openWakeWordDetector = new OpenWakeWordDetector(this, WAKE_MODEL, 0.5f, new OpenWakeWordDetector.Listener() { // from class: com.spark.SparkVoiceService$$ExternalSyntheticLambda4
                @Override // com.spark.OpenWakeWordDetector.Listener
                public final void onWake() {
                    this.f$0.onWake();
                }
            });
            if (openWakeWordDetector.init()) {
                this.detector = openWakeWordDetector;
                startMicLoop();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startMicLoop() {
        OpenWakeWordDetector openWakeWordDetector;
        if (this.micLoopRunning || this.paused || (openWakeWordDetector = this.detector) == null || !openWakeWordDetector.isReady() || ContextCompat.checkSelfPermission(this, "android.permission.RECORD_AUDIO") != 0) {
            return;
        }
        try {
            AudioRecord audioRecord = new AudioRecord(6, SAMPLE_RATE, 16, 2, Math.max(AudioRecord.getMinBufferSize(SAMPLE_RATE, 16, 2), 2048));
            this.audioRecord = audioRecord;
            if (audioRecord.getState() != 1) {
                try {
                    this.audioRecord.release();
                } catch (Exception unused) {
                }
                this.audioRecord = null;
                scheduleMicRetry();
                return;
            }
            try {
                try {
                    this.audioRecord.startRecording();
                    this.micRetryCount = 0;
                    this.micLoopRunning = true;
                    this.detector.reset();
                    this.executor.execute(new Runnable() { // from class: com.spark.SparkVoiceService$$ExternalSyntheticLambda3
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m۳۹۲lambda$startMicLoop$3$comsparkSparkVoiceService();
                        }
                    });
                } catch (Exception unused2) {
                    this.audioRecord.release();
                    this.audioRecord = null;
                    scheduleMicRetry();
                }
            } catch (Exception unused3) {
                this.audioRecord = null;
                scheduleMicRetry();
            }
        } catch (Exception unused4) {
            scheduleMicRetry();
        }
    }

    /* JADX INFO: renamed from: lambda$startMicLoop$3$com-spark-SparkVoiceService, reason: not valid java name */
    /* synthetic */ void m۳۹۲lambda$startMicLoop$3$comsparkSparkVoiceService() {
        OpenWakeWordDetector openWakeWordDetector;
        short[] sArr = new short[1280];
        while (this.micLoopRunning && !this.paused) {
            int i = this.audioRecord.read(sArr, 0, 1280);
            if (i > 0 && (openWakeWordDetector = this.detector) != null) {
                try {
                    openWakeWordDetector.feed(sArr, i);
                } catch (Exception unused) {
                }
            }
        }
        try {
            AudioRecord audioRecord = this.audioRecord;
            if (audioRecord != null) {
                audioRecord.stop();
            }
        } catch (Exception unused2) {
        }
        try {
            AudioRecord audioRecord2 = this.audioRecord;
            if (audioRecord2 != null) {
                audioRecord2.release();
            }
        } catch (Exception unused3) {
        }
        this.audioRecord = null;
    }

    private void scheduleMicRetry() {
        if (this.paused || !this.serviceRunning) {
            return;
        }
        int i = this.micRetryCount;
        if (i >= 6) {
            this.micRetryCount = 0;
        } else {
            this.micRetryCount = i + 1;
            this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.SparkVoiceService$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.startMicLoop();
                }
            }, 350L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onWake() {
        if ("owner".equals(getPrefs().getString("voice_mode", "all"))) {
            float[] fArrLoadProfile = OpenWakeWordDetector.loadProfile(this);
            OpenWakeWordDetector openWakeWordDetector = this.detector;
            float[] lastWakeEmbedding = openWakeWordDetector != null ? openWakeWordDetector.getLastWakeEmbedding() : null;
            if (fArrLoadProfile != null && lastWakeEmbedding != null && OpenWakeWordDetector.cosine(lastWakeEmbedding, fArrLoadProfile) < OpenWakeWordDetector.loadProfileThreshold(this, 0.5f)) {
                return;
            }
        }
        launchAssistantPopup();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void launchAssistantPopup() {
        this.paused = true;
        stopMicLoop();
        this.mainHandler.post(new Runnable() { // from class: com.spark.SparkVoiceService$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۸۹lambda$launchAssistantPopup$4$comsparkSparkVoiceService();
            }
        });
        this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.SparkVoiceService$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۹۰lambda$launchAssistantPopup$5$comsparkSparkVoiceService();
            }
        }, 6000L);
    }

    /* JADX INFO: renamed from: lambda$launchAssistantPopup$4$com-spark-SparkVoiceService, reason: not valid java name */
    /* synthetic */ void m۳۸۹lambda$launchAssistantPopup$4$comsparkSparkVoiceService() {
        Intent intent;
        hideBubble();
        try {
            if (HomeActivity.ALIVE) {
                intent = new Intent(this, (Class<?>) HomeActivity.class);
                intent.addFlags(805437440);
            } else {
                intent = new Intent(this, (Class<?>) ButtonActivity.class);
                intent.addFlags(268566528);
            }
            intent.putExtra("from_wake", true);
            startActivity(intent);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: lambda$launchAssistantPopup$5$com-spark-SparkVoiceService, reason: not valid java name */
    /* synthetic */ void m۳۹۰lambda$launchAssistantPopup$5$comsparkSparkVoiceService() {
        if (this.assistantForeground) {
            return;
        }
        this.paused = false;
        startEngineIfNeeded();
        showBubble();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showBubble() {
        if (this.bubbleShown || this.assistantForeground || !this.serviceRunning || "false".equals(getPrefs().getString("feat_bubble", "true")) || !Settings.canDrawOverlays(this)) {
            return;
        }
        try {
            if (this.windowManager == null) {
                this.windowManager = (WindowManager) getSystemService("window");
            }
            float f = getResources().getDisplayMetrics().density;
            int iRound = Math.round(22.0f * f);
            View view = new View(this);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(1);
            gradientDrawable.setColor(-1);
            gradientDrawable.setStroke(Math.round(2.0f * f), 855638016);
            view.setBackground(gradientDrawable);
            view.setAlpha(0.85f);
            final WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(iRound, iRound, Build.VERSION.SDK_INT >= 26 ? 2038 : 2002, 40, -3);
            layoutParams.gravity = 8388659;
            layoutParams.x = (getResources().getDisplayMetrics().widthPixels - iRound) - Math.round(f * 10.0f);
            layoutParams.y = getResources().getDisplayMetrics().heightPixels / 3;
            view.setOnTouchListener(new View.OnTouchListener() { // from class: com.spark.SparkVoiceService.2
                float downX;
                float downY;
                boolean moved;
                int startX;
                int startY;

                @Override // android.view.View.OnTouchListener
                public boolean onTouch(View view2, MotionEvent motionEvent) {
                    int action = motionEvent.getAction();
                    if (action == 0) {
                        this.downX = motionEvent.getRawX();
                        this.downY = motionEvent.getRawY();
                        this.startX = layoutParams.x;
                        this.startY = layoutParams.y;
                        this.moved = false;
                        return true;
                    }
                    if (action == 1) {
                        if (!this.moved) {
                            SparkVoiceService.this.launchAssistantPopup();
                        }
                        return true;
                    }
                    if (action != 2) {
                        return false;
                    }
                    int rawX = (int) (motionEvent.getRawX() - this.downX);
                    int rawY = (int) (motionEvent.getRawY() - this.downY);
                    if (Math.abs(rawX) > 12 || Math.abs(rawY) > 12) {
                        this.moved = true;
                    }
                    layoutParams.x = this.startX + rawX;
                    layoutParams.y = this.startY + rawY;
                    try {
                        SparkVoiceService.this.windowManager.updateViewLayout(SparkVoiceService.this.bubbleView, layoutParams);
                    } catch (Exception unused) {
                    }
                    return true;
                }
            });
            this.bubbleView = view;
            this.windowManager.addView(view, layoutParams);
            this.bubbleShown = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideBubble() {
        View view;
        WindowManager windowManager;
        if (!this.bubbleShown || (view = this.bubbleView) == null || (windowManager = this.windowManager) == null) {
            this.bubbleShown = false;
            return;
        }
        try {
            windowManager.removeView(view);
        } catch (Exception unused) {
        }
        this.bubbleView = null;
        this.bubbleShown = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pauseMic() {
        this.paused = true;
        stopMicLoop();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void resumeMic() {
        if (this.serviceRunning) {
            this.paused = false;
            startEngineIfNeeded();
        }
    }

    private void stopMicLoop() {
        this.micLoopRunning = false;
        OpenWakeWordDetector openWakeWordDetector = this.detector;
        if (openWakeWordDetector != null) {
            openWakeWordDetector.reset();
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        this.serviceRunning = false;
        stopMicLoop();
        hideBubble();
        if (this.receiverRegistered) {
            try {
                unregisterReceiver(this.assistantStateReceiver);
            } catch (Exception unused) {
            }
            this.receiverRegistered = false;
        }
        AudioRecord audioRecord = this.audioRecord;
        if (audioRecord != null) {
            try {
                audioRecord.stop();
            } catch (Exception unused2) {
            }
            try {
                this.audioRecord.release();
            } catch (Exception unused3) {
            }
            this.audioRecord = null;
        }
        OpenWakeWordDetector openWakeWordDetector = this.detector;
        if (openWakeWordDetector != null) {
            try {
                openWakeWordDetector.close();
            } catch (Exception unused4) {
            }
            this.detector = null;
        }
        this.executor.shutdownNow();
        this.mainHandler.removeCallbacksAndMessages(null);
    }
}
