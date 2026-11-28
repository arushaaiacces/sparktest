package com.spark;

import android.bluetooth.BluetoothAdapter;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.SurfaceTexture;
import android.hardware.camera2.CameraManager;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.AudioTrack;
import android.media.MediaPlayer;
import android.media.PlaybackParams;
import android.media.audiofx.AcousticEchoCanceler;
import android.media.audiofx.AutomaticGainControl;
import android.media.audiofx.NoiseSuppressor;
import android.media.audiofx.Visualizer;
import android.net.Uri;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Bundle;
import android.os.CountDownTimer;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.provider.CalendarContract;
import android.provider.Settings;
import android.speech.RecognitionListener;
import android.speech.SpeechRecognizer;
import android.telecom.TelecomManager;
import android.telephony.SmsManager;
import android.transition.AutoTransition;
import android.transition.TransitionManager;
import android.util.Base64;
import android.view.Choreographer;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.ActivityCompat;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.core.text.util.LocalePreferences;
import androidx.fragment.app.FragmentActivity;
import com.bumptech.glide.Glide;
import com.google.android.gms.actions.SearchIntents;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Locale;
import java.util.Queue;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import kotlin.UByte;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.FormBody;
import okhttp3.HttpUrl;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.WebSocket;
import okhttp3.WebSocketListener;
import org.json.JSONArray;
import org.json.JSONObject;
import org.vosk.Model;
import org.vosk.Recognizer;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseAssistantActivity extends AppCompatActivity {
    public static volatile boolean ASSISTANT_VISIBLE = false;
    private static final double BARGE_RMS_THRESHOLD = 1100.0d;
    protected static final int PERM_REQ = 5001;
    private static final int SAMPLE_RATE = 16000;
    protected static final int STATE_LISTENING = 0;
    protected static final int STATE_SPEAKING = 2;
    protected static final int STATE_THINKING = 1;
    private static final String WS_API_KEY = "AIzaSyCXEyCPsGTKGbfEBQ5RkVUlAW3CLTY9d4U";
    private CountDownTimer activeTimer;
    private AudioRecord audioRecord;
    private AudioTrack audioTrack;
    protected FrameLayout ballContainer;
    private MediaPlayer ballVideoPlayer;
    protected TextView btnCloseMusic;
    protected TextView btnMusicNext;
    protected TextView btnMusicPlayPause;
    protected TextView btnMusicPrev;
    private SpeechRecognizer googleRecognizer;
    private Intent googleSpeechIntent;
    private MediaPlayer helpSound;
    private Visualizer helpVisualizer;
    protected View layoutSettings;
    protected TextView musicArtist;
    protected ImageView musicCover;
    protected TextView musicCurrentTime;
    protected LinearLayout musicPanel;
    protected SeekBar musicSeek;
    protected TextView musicTitle;
    protected TextView musicTotalTime;
    private OkHttpClient okHttpClient;
    private OpenWakeWordDetector owwDetector;
    private Recognizer recognizer;
    protected ViewGroup rootLayout;
    protected SharedPreferences sh;
    protected TextView statusIndicator;
    protected TextView textview10;
    protected TextView textview2;
    protected TextView textview3;
    protected TextView textview5;
    protected TextView textview8;
    protected TextView textview9;
    protected TextView textview_skip;
    private WebSocket ttsWebSocket;
    protected TextView tvAiText;
    protected TextView tvUserText;
    protected TextureView videoBall;
    private Model voskModel;
    private static final String[] WAKE_ACK_FA = {"جانم؟", "بله؟", "بفرمایید", "در خدمتم", "گوش می\u200cدم", "جانم، بگو"};
    private static final String[] WAKE_ACK_EN = {"Yes?", "I'm listening", "At your service", "Go ahead", "Yeah?"};
    protected volatile int currentAiState = 0;
    private boolean musicSeeking = false;
    protected boolean isMenuVisible = false;
    protected final Handler mainHandler = new Handler(Looper.getMainLooper());
    protected final ExecutorService executor = Executors.newCachedThreadPool();
    private volatile boolean isGoogleListening = false;
    private boolean isMutedForGoogle = false;
    private volatile boolean owwReady = false;
    private volatile boolean isRecordingThreadRunning = false;
    private volatile boolean sttEngineStarted = false;
    private int savedRingVolume = -1;
    protected volatile boolean isAiSpeakingOrProcessing = false;
    protected volatile boolean isWaitingForWakeWord = true;
    private final BlockingQueue<byte[]> ttsChunkQueue = new LinkedBlockingQueue();
    private volatile boolean isTtsPlayerRunning = false;
    private long expectedTtsEndTime = 0;
    private volatile long micLockUntilTimestamp = 0;
    private volatile boolean followUpActive = false;
    private volatile boolean pendingClose = false;
    private final Queue<SpeechItem> speechQueue = new LinkedList();
    private volatile boolean isSpeakingItemActive = false;
    protected volatile float targetAudioVolume = 0.0f;
    private float smoothedVolume = 0.0f;
    private boolean isChoreographerRunning = false;
    private final Paint ballPaint = new Paint();
    private final float[] hueMatrixValues = new float[20];
    private final ColorMatrix hueColorMatrix = new ColorMatrix();
    private final BroadcastReceiver musicStateReceiver = new AnonymousClass1();
    private String lastSmsSenderNumber = "";
    private String lastSmsSenderName = "";
    private boolean isWaitingForReplyDecision = false;
    private boolean isWaitingForReplyBody = false;
    private String pendingNotificationText = "";
    private boolean isWaitingForReadConfirmation = false;
    private boolean pendingIsSms = false;
    private boolean isWaitingForCallDecision = false;
    private boolean pendingMyketReview = false;
    protected volatile boolean isAgentRunning = false;
    private boolean hasPromptedBatteryThisSession = false;
    private boolean receiversRegistered = false;
    private final Runnable finishSpeakingRunnable = new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda22
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.m۳۰۴lambda$new$17$comsparkBaseAssistantActivity();
        }
    };
    private final Runnable followUpTimeoutRunnable = new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda23
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.m۳۰۵lambda$new$18$comsparkBaseAssistantActivity();
        }
    };
    private final BroadcastReceiver smartAlertReceiver = new BroadcastReceiver() { // from class: com.spark.BaseAssistantActivity.15
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String str;
            if (intent == null || intent.getAction() == null) {
                return;
            }
            boolean zIsChatPersian = BaseAssistantActivity.this.isChatPersian();
            if (SparkNotificationService.ACTION_NOTIFICATION_RECEIVED.equals(intent.getAction())) {
                if ("false".equals(BaseAssistantActivity.this.sh.getString("feat_notif_read", "true"))) {
                    return;
                }
                BaseAssistantActivity.this.presentIncomingAlert("notif", intent.getStringExtra("app_name"), intent.getStringExtra("sender"), null, intent.getStringExtra("message"));
                return;
            }
            if (SparkSmsReceiver.ACTION_SMS_RECEIVED_SPARK.equals(intent.getAction())) {
                if ("false".equals(BaseAssistantActivity.this.sh.getString("feat_sms_read", "true"))) {
                    return;
                }
                BaseAssistantActivity.this.presentIncomingAlert("sms", null, intent.getStringExtra("sender"), intent.getStringExtra("number"), intent.getStringExtra("message"));
                return;
            }
            if (!SparkCallReceiver.ACTION_CALL_INCOMING.equals(intent.getAction()) || "false".equals(BaseAssistantActivity.this.sh.getString("feat_calls", "true"))) {
                return;
            }
            String stringExtra = intent.getStringExtra("caller_name");
            BaseAssistantActivity.this.muteRinger();
            BaseAssistantActivity.this.isWaitingForCallDecision = true;
            BaseAssistantActivity baseAssistantActivity = BaseAssistantActivity.this;
            if (zIsChatPersian) {
                str = stringExtra + " داره زنگ می\u200cزنه! جواب بدم یا رد کنم؟";
            } else {
                str = stringExtra + " is calling! Should I answer or reject?";
            }
            baseAssistantActivity.speakOut(str);
        }
    };
    private final BroadcastReceiver powerConnectionReceiver = new BroadcastReceiver() { // from class: com.spark.BaseAssistantActivity.16
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null || intent.getAction() == null) {
                return;
            }
            boolean zIsChatPersian = BaseAssistantActivity.this.isChatPersian();
            if ("false".equals(BaseAssistantActivity.this.sh.getString("feat_charger", "true"))) {
                return;
            }
            if ("android.intent.action.ACTION_POWER_CONNECTED".equals(intent.getAction())) {
                BaseAssistantActivity.this.speakOut(zIsChatPersian ? "شارژر متصل شد." : "Charger connected.");
            } else if ("android.intent.action.ACTION_POWER_DISCONNECTED".equals(intent.getAction())) {
                BaseAssistantActivity.this.speakOut(zIsChatPersian ? "شارژر قطع شد." : "Charger disconnected.");
            }
        }
    };

    static /* synthetic */ void lambda$executeAssistantAction$31() {
    }

    static /* synthetic */ float access$516(BaseAssistantActivity baseAssistantActivity, float f) {
        float f2 = baseAssistantActivity.smoothedVolume + f;
        baseAssistantActivity.smoothedVolume = f2;
        return f2;
    }

    /* JADX INFO: renamed from: com.spark.BaseAssistantActivity$1, reason: invalid class name */
    class AnonymousClass1 extends BroadcastReceiver {
        AnonymousClass1() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, final Intent intent) {
            if (intent == null) {
                return;
            }
            if (intent.getBooleanExtra("closed", false)) {
                if (BaseAssistantActivity.this.musicPanel != null) {
                    BaseAssistantActivity.this.musicPanel.setVisibility(8);
                    return;
                }
                return;
            }
            BaseAssistantActivity.this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۳۶lambda$onReceive$0$comsparkBaseAssistantActivity$1(intent);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onReceive$0$com-spark-BaseAssistantActivity$1, reason: not valid java name */
        /* synthetic */ void m۳۳۶lambda$onReceive$0$comsparkBaseAssistantActivity$1(Intent intent) {
            BaseAssistantActivity.this.updateMusicPanel(intent);
        }
    }

    private static class SpeechItem {
        final String text;

        SpeechItem(String str) {
            this.text = str;
        }
    }

    protected boolean isUiPersian() {
        return LocalePreferences.CalendarType.PERSIAN.equals(this.sh.getString("s_language", LocalePreferences.CalendarType.PERSIAN));
    }

    protected boolean isChatPersian() {
        return this.sh.getString("c_language", "fa-IR").startsWith("fa");
    }

    protected boolean initialWaitForWakeWord() {
        return "true".equals(this.sh.getString("hey", "false"));
    }

    protected void startAssistant() {
        bindViews();
        initData();
        setupBallVideo();
        initAudioTrack();
        initOkHttpAndSocket();
        registerSmartReceivers();
        initOwwWake();
        startFluidBallRenderer();
        SparkReminderReceiver.rescheduleAll(this);
        checkPermissionsAndProceed();
    }

    private void initOwwWake() {
        this.executor.execute(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۰۲lambda$initOwwWake$0$comsparkBaseAssistantActivity();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$initOwwWake$0$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۰۲lambda$initOwwWake$0$comsparkBaseAssistantActivity() {
        try {
            OpenWakeWordDetector openWakeWordDetector = new OpenWakeWordDetector(this, "hey_spark.onnx", 0.5f, new OpenWakeWordDetector.Listener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda51
                @Override // com.spark.OpenWakeWordDetector.Listener
                public final void onWake() {
                    this.f$0.onInAppWake();
                }
            });
            if (openWakeWordDetector.init()) {
                this.owwDetector = openWakeWordDetector;
                this.owwReady = true;
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onInAppWake() {
        this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۰۷lambda$onInAppWake$1$comsparkBaseAssistantActivity();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$onInAppWake$1$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۰۷lambda$onInAppWake$1$comsparkBaseAssistantActivity() {
        if (this.isAiSpeakingOrProcessing) {
            return;
        }
        if ("owner".equals(this.sh.getString("voice_mode", "all"))) {
            float[] fArrLoadProfile = OpenWakeWordDetector.loadProfile(this);
            OpenWakeWordDetector openWakeWordDetector = this.owwDetector;
            float[] lastWakeEmbedding = openWakeWordDetector != null ? openWakeWordDetector.getLastWakeEmbedding() : null;
            if (fArrLoadProfile != null && lastWakeEmbedding != null && OpenWakeWordDetector.cosine(lastWakeEmbedding, fArrLoadProfile) < OpenWakeWordDetector.loadProfileThreshold(this, 0.5f)) {
                return;
            }
        }
        this.isWaitingForWakeWord = false;
        this.followUpActive = false;
        this.mainHandler.removeCallbacks(this.followUpTimeoutRunnable);
        this.targetAudioVolume = 0.4f;
        Recognizer recognizer = this.recognizer;
        if (recognizer != null) {
            try {
                recognizer.reset();
            } catch (Exception unused) {
            }
        }
        updateUserPrompt();
        speakWakeAck();
    }

    protected void speakWakeAck() {
        String[] strArr = isChatPersian() ? WAKE_ACK_FA : WAKE_ACK_EN;
        speakOut(strArr[(int) (Math.random() * ((double) strArr.length))]);
        this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda40
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۲۷lambda$speakWakeAck$2$comsparkBaseAssistantActivity();
            }
        }, 3000L);
    }

    /* JADX INFO: renamed from: lambda$speakWakeAck$2$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۲۷lambda$speakWakeAck$2$comsparkBaseAssistantActivity() {
        if (this.isSpeakingItemActive && !this.isTtsPlayerRunning && this.speechQueue.isEmpty()) {
            this.finishSpeakingRunnable.run();
        }
    }

    protected void bindViews() {
        this.rootLayout = (ViewGroup) findViewById(R.id.rootLayout);
        this.ballContainer = (FrameLayout) findViewById(R.id.ballContainer);
        this.videoBall = (TextureView) findViewById(R.id.videoBall);
        this.tvAiText = (TextView) findViewById(R.id.tvAiText);
        this.tvUserText = (TextView) findViewById(R.id.tvUserText);
        this.statusIndicator = (TextView) findViewById(R.id.statusIndicator);
        this.textview_skip = (TextView) findViewById(R.id.textview_skip);
        this.textview2 = (TextView) findViewById(R.id.textview2);
        this.textview5 = (TextView) findViewById(R.id.textview5);
        this.textview3 = (TextView) findViewById(R.id.textview3);
        this.textview8 = (TextView) findViewById(R.id.textview8);
        this.textview10 = (TextView) findViewById(R.id.textview10);
        this.textview9 = (TextView) findViewById(R.id.textview9);
        this.layoutSettings = findViewById(R.id.Settings);
        this.musicPanel = (LinearLayout) findViewById(R.id.musicPanel);
        this.musicTitle = (TextView) findViewById(R.id.musicTitle);
        this.musicArtist = (TextView) findViewById(R.id.musicArtist);
        this.musicCover = (ImageView) findViewById(R.id.musicCover);
        this.musicCurrentTime = (TextView) findViewById(R.id.musicCurrentTime);
        this.musicTotalTime = (TextView) findViewById(R.id.musicTotalTime);
        this.btnMusicPlayPause = (TextView) findViewById(R.id.btnMusicPlayPause);
        this.btnMusicNext = (TextView) findViewById(R.id.btnMusicNext);
        this.btnMusicPrev = (TextView) findViewById(R.id.btnMusicPrev);
        this.btnCloseMusic = (TextView) findViewById(R.id.btnCloseMusic);
        this.musicSeek = (SeekBar) findViewById(R.id.musicSeek);
        setupMusicControls();
        setupClickListeners();
    }

    private void setupMusicControls() {
        TextView textView = this.btnMusicPlayPause;
        if (textView != null) {
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda13
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۳۲۲lambda$setupMusicControls$3$comsparkBaseAssistantActivity(view);
                }
            });
        }
        TextView textView2 = this.btnMusicNext;
        if (textView2 != null) {
            textView2.setOnClickListener(new View.OnClickListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda14
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۳۲۳lambda$setupMusicControls$4$comsparkBaseAssistantActivity(view);
                }
            });
        }
        TextView textView3 = this.btnMusicPrev;
        if (textView3 != null) {
            textView3.setOnClickListener(new View.OnClickListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda15
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۳۲۴lambda$setupMusicControls$5$comsparkBaseAssistantActivity(view);
                }
            });
        }
        TextView textView4 = this.btnCloseMusic;
        if (textView4 != null) {
            textView4.setOnClickListener(new View.OnClickListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda16
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۳۲۵lambda$setupMusicControls$6$comsparkBaseAssistantActivity(view);
                }
            });
        }
        SeekBar seekBar = this.musicSeek;
        if (seekBar != null) {
            seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.spark.BaseAssistantActivity.2
                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                    if (!z || BaseAssistantActivity.this.musicCurrentTime == null) {
                        return;
                    }
                    BaseAssistantActivity.this.musicCurrentTime.setText(BaseAssistantActivity.this.formatTime(i / 1000));
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStartTrackingTouch(SeekBar seekBar2) {
                    BaseAssistantActivity.this.musicSeeking = true;
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStopTrackingTouch(SeekBar seekBar2) {
                    BaseAssistantActivity.this.musicSeeking = false;
                    try {
                        Intent intent = new Intent(SparkMusicService.ACTION_SEEK).setPackage(BaseAssistantActivity.this.getPackageName());
                        intent.setClass(BaseAssistantActivity.this, SparkMusicService.class);
                        intent.putExtra("pos", seekBar2.getProgress());
                        BaseAssistantActivity.this.startService(intent);
                    } catch (Exception unused) {
                    }
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$setupMusicControls$3$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۲۲lambda$setupMusicControls$3$comsparkBaseAssistantActivity(View view) {
        sendMusicAction(SparkMusicService.ACTION_TOGGLE);
    }

    /* JADX INFO: renamed from: lambda$setupMusicControls$4$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۲۳lambda$setupMusicControls$4$comsparkBaseAssistantActivity(View view) {
        sendMusicAction(SparkMusicService.ACTION_NEXT);
    }

    /* JADX INFO: renamed from: lambda$setupMusicControls$5$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۲۴lambda$setupMusicControls$5$comsparkBaseAssistantActivity(View view) {
        sendMusicAction(SparkMusicService.ACTION_PREV);
    }

    /* JADX INFO: renamed from: lambda$setupMusicControls$6$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۲۵lambda$setupMusicControls$6$comsparkBaseAssistantActivity(View view) {
        stopMusic();
    }

    private void sendMusicAction(String str) {
        try {
            startService(new Intent(this, (Class<?>) SparkMusicService.class).setAction(str));
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateMusicPanel(Intent intent) {
        TextView textView;
        SeekBar seekBar;
        LinearLayout linearLayout = this.musicPanel;
        if (linearLayout == null) {
            return;
        }
        linearLayout.setVisibility(0);
        String stringExtra = intent.getStringExtra("title");
        String stringExtra2 = intent.getStringExtra("artist");
        String stringExtra3 = intent.getStringExtra("artwork");
        boolean booleanExtra = intent.getBooleanExtra("playing", false);
        int intExtra = intent.getIntExtra("position", 0);
        int intExtra2 = intent.getIntExtra("duration", 0);
        TextView textView2 = this.musicTitle;
        if (textView2 != null) {
            if (stringExtra == null) {
                stringExtra = "";
            }
            textView2.setText(stringExtra);
        }
        TextView textView3 = this.musicArtist;
        if (textView3 != null) {
            if (stringExtra2 == null) {
                stringExtra2 = "";
            }
            textView3.setText(stringExtra2);
        }
        TextView textView4 = this.btnMusicPlayPause;
        if (textView4 != null) {
            textView4.setText(booleanExtra ? "⏸" : "▶");
        }
        TextView textView5 = this.musicTotalTime;
        if (textView5 != null && intExtra2 > 0) {
            textView5.setText(formatTime(intExtra2 / 1000));
        }
        if (!this.musicSeeking && (seekBar = this.musicSeek) != null && intExtra2 > 0) {
            seekBar.setMax(intExtra2);
            this.musicSeek.setProgress(intExtra);
        }
        if (!this.musicSeeking && (textView = this.musicCurrentTime) != null) {
            textView.setText(formatTime(intExtra / 1000));
        }
        if (this.musicCover == null || stringExtra3 == null || stringExtra3.isEmpty()) {
            return;
        }
        try {
            Glide.with((FragmentActivity) this).load(stringExtra3).into(this.musicCover);
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$7$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۱۹lambda$setupClickListeners$7$comsparkBaseAssistantActivity(View view) {
        toggleMenu();
    }

    protected void setupClickListeners() {
        TextView textView = this.textview3;
        if (textView != null) {
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۳۱۹lambda$setupClickListeners$7$comsparkBaseAssistantActivity(view);
                }
            });
        }
        TextView textView2 = this.textview8;
        if (textView2 != null) {
            textView2.setOnClickListener(new View.OnClickListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda5
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۳۲۰lambda$setupClickListeners$8$comsparkBaseAssistantActivity(view);
                }
            });
        }
        TextView textView3 = this.textview10;
        if (textView3 != null) {
            textView3.setOnClickListener(new View.OnClickListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۳۲۱lambda$setupClickListeners$9$comsparkBaseAssistantActivity(view);
                }
            });
        }
        TextView textView4 = this.textview9;
        if (textView4 != null) {
            textView4.setOnClickListener(new View.OnClickListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda7
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۳۱۶lambda$setupClickListeners$10$comsparkBaseAssistantActivity(view);
                }
            });
        }
        TextView textView5 = this.textview5;
        if (textView5 != null) {
            textView5.setOnClickListener(new View.OnClickListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۳۱۷lambda$setupClickListeners$11$comsparkBaseAssistantActivity(view);
                }
            });
        }
        TextView textView6 = this.textview_skip;
        if (textView6 != null) {
            textView6.setOnClickListener(new View.OnClickListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۳۱۸lambda$setupClickListeners$12$comsparkBaseAssistantActivity(view);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$8$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۲۰lambda$setupClickListeners$8$comsparkBaseAssistantActivity(View view) {
        startActivity(new Intent(this, (Class<?>) GuideActivity.class));
        finish();
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$9$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۲۱lambda$setupClickListeners$9$comsparkBaseAssistantActivity(View view) {
        Intent intent = new Intent(this, (Class<?>) WelcomeActivity.class);
        intent.putExtra("slide", "settings");
        startActivity(intent);
        finish();
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$10$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۱۶lambda$setupClickListeners$10$comsparkBaseAssistantActivity(View view) {
        startActivity(new Intent(this, (Class<?>) PermissionsActivity.class));
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$11$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۱۷lambda$setupClickListeners$11$comsparkBaseAssistantActivity(View view) {
        boolean z = !"true".equals(this.sh.getString("hey", "false"));
        this.sh.edit().putString("hey", String.valueOf(z)).apply();
        updateHeyUI(z);
        this.isWaitingForWakeWord = z;
        updateUserPrompt();
        applyHeyBackgroundState(z);
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$12$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۱۸lambda$setupClickListeners$12$comsparkBaseAssistantActivity(View view) {
        stopAudio();
        this.sh.edit().putString("help", "true").putString("login", "true").apply();
        this.textview_skip.setVisibility(8);
        this.isAiSpeakingOrProcessing = false;
        this.targetAudioVolume = 0.0f;
        setAiState(0);
        setMenuButtonsEnabled(true);
        startSelectedSttEngine();
    }

    protected void initData() {
        this.sh = getSharedPreferences("sh", 0);
        this.isWaitingForWakeWord = initialWaitForWakeWord();
        this.sh.edit().putString("login", "true").apply();
        applyLanguageTexts();
        updateHeyUI("true".equals(this.sh.getString("hey", "false")));
    }

    protected void toggleMenu() {
        View view = this.layoutSettings;
        if (view == null) {
            return;
        }
        this.isMenuVisible = !this.isMenuVisible;
        ViewGroup viewGroup = this.rootLayout;
        if (viewGroup == null) {
            viewGroup = (ViewGroup) view.getParent();
        }
        if (viewGroup != null) {
            AutoTransition autoTransition = new AutoTransition();
            autoTransition.setDuration(250L);
            TransitionManager.beginDelayedTransition(viewGroup, autoTransition);
        }
        this.layoutSettings.setVisibility(this.isMenuVisible ? 0 : 8);
    }

    protected void updateHeyUI(boolean z) {
        String str;
        if (this.textview5 == null) {
            return;
        }
        boolean zIsUiPersian = isUiPersian();
        this.textview5.setTextColor(z ? -1 : -6381922);
        TextView textView = this.textview5;
        if (z) {
            str = zIsUiPersian ? "«هی اسپارک» فعال است" : "“Hey Spark” is on";
        } else {
            str = zIsUiPersian ? "«هی اسپارک» غیرفعال است" : "“Hey Spark” is off";
        }
        textView.setText(str);
    }

    protected void updateUserPrompt() {
        String str;
        boolean zIsUiPersian = isUiPersian();
        if (this.isWaitingForWakeWord) {
            str = zIsUiPersian ? "بگویید «هی اسپارک»" : "Say “Hey Spark”";
        } else {
            str = zIsUiPersian ? "گوش می\u200cدهم..." : "Listening...";
        }
        animateTextChange(this.tvUserText, str);
    }

    protected void applyLanguageTexts() {
        boolean zIsUiPersian = isUiPersian();
        TextView textView = this.textview2;
        if (textView != null) {
            textView.setText(zIsUiPersian ? "دستیار" : "Assistant");
        }
        TextView textView2 = this.textview_skip;
        if (textView2 != null) {
            textView2.setText(zIsUiPersian ? "رد کردن آموزش" : "Skip Tutorial");
        }
        TextView textView3 = this.textview8;
        if (textView3 != null) {
            textView3.setText(zIsUiPersian ? "راهنما" : "Guide");
        }
        TextView textView4 = this.textview10;
        if (textView4 != null) {
            textView4.setText(zIsUiPersian ? "تنظیمات" : "Settings");
        }
        TextView textView5 = this.textview9;
        if (textView5 != null) {
            textView5.setText(zIsUiPersian ? "دسترسی\u200cها" : "Permissions");
        }
        TextView textView6 = this.textview3;
        if (textView6 != null) {
            textView6.setText(zIsUiPersian ? "منو" : "Menu");
        }
        updateHeyUI("true".equals(this.sh.getString("hey", "false")));
        updateUserPrompt();
    }

    protected void setupBallVideo() {
        if (this.videoBall == null) {
            return;
        }
        String string = this.sh.getString("model", "a");
        final File cachedAssetFile = getCachedAssetFile("sc/" + string, "video_" + string + ".mp4");
        this.videoBall.setLayerType(2, this.ballPaint);
        this.videoBall.setSurfaceTextureListener(new TextureView.SurfaceTextureListener() { // from class: com.spark.BaseAssistantActivity.3
            @Override // android.view.TextureView.SurfaceTextureListener
            public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
                return true;
            }

            @Override // android.view.TextureView.SurfaceTextureListener
            public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i, int i2) {
            }

            @Override // android.view.TextureView.SurfaceTextureListener
            public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
            }

            @Override // android.view.TextureView.SurfaceTextureListener
            public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
                try {
                    Surface surface = new Surface(surfaceTexture);
                    BaseAssistantActivity.this.ballVideoPlayer = new MediaPlayer();
                    File file = cachedAssetFile;
                    if (file != null && file.exists()) {
                        BaseAssistantActivity.this.ballVideoPlayer.setDataSource(cachedAssetFile.getAbsolutePath());
                    }
                    BaseAssistantActivity.this.ballVideoPlayer.setSurface(surface);
                    BaseAssistantActivity.this.ballVideoPlayer.setLooping(true);
                    BaseAssistantActivity.this.ballVideoPlayer.setVolume(0.0f, 0.0f);
                    BaseAssistantActivity.this.ballVideoPlayer.setOnPreparedListener(new BaseAssistantActivity$3$$ExternalSyntheticLambda0());
                    BaseAssistantActivity.this.ballVideoPlayer.prepareAsync();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyHueShift(float f) {
        double radians = (float) Math.toRadians(f);
        float fCos = (float) Math.cos(radians);
        float fSin = (float) Math.sin(radians);
        float[] fArr = this.hueMatrixValues;
        fArr[0] = (0.787f * fCos) + 0.213f + (fSin * (-0.213f));
        float f2 = (fCos * (-0.715f)) + 0.715f;
        fArr[1] = ((-0.715f) * fSin) + f2;
        float f3 = ((-0.072f) * fCos) + 0.072f;
        fArr[2] = (fSin * 0.928f) + f3;
        fArr[3] = 0.0f;
        fArr[4] = 0.0f;
        float f4 = ((-0.213f) * fCos) + 0.213f;
        fArr[5] = (0.143f * fSin) + f4;
        fArr[6] = (0.28500003f * fCos) + 0.715f + (0.14f * fSin);
        fArr[7] = f3 + ((-0.283f) * fSin);
        fArr[8] = 0.0f;
        fArr[9] = 0.0f;
        fArr[10] = f4 + ((-0.787f) * fSin);
        fArr[11] = f2 + (0.715f * fSin);
        fArr[12] = (0.928f * fCos) + 0.072f + (fSin * fCos);
        fArr[13] = 0.0f;
        fArr[14] = 0.0f;
        fArr[15] = 0.0f;
        fArr[16] = 0.0f;
        fArr[17] = 0.0f;
        fArr[18] = 1.0f;
        fArr[19] = 0.0f;
        this.hueColorMatrix.set(fArr);
        this.ballPaint.setColorFilter(new ColorMatrixColorFilter(this.hueColorMatrix));
        TextureView textureView = this.videoBall;
        if (textureView != null) {
            textureView.setLayerPaint(this.ballPaint);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void resetHueShift() {
        if (this.ballPaint.getColorFilter() != null) {
            this.ballPaint.setColorFilter(null);
            TextureView textureView = this.videoBall;
            if (textureView != null) {
                textureView.setLayerPaint(this.ballPaint);
            }
        }
    }

    protected void startFluidBallRenderer() {
        if (this.isChoreographerRunning) {
            return;
        }
        this.isChoreographerRunning = true;
        Choreographer.getInstance().postFrameCallback(new Choreographer.FrameCallback() { // from class: com.spark.BaseAssistantActivity.4
            @Override // android.view.Choreographer.FrameCallback
            public void doFrame(long j) {
                if (!BaseAssistantActivity.this.isChoreographerRunning || BaseAssistantActivity.this.isFinishing()) {
                    return;
                }
                long jCurrentTimeMillis = System.currentTimeMillis();
                float f = BaseAssistantActivity.this.targetAudioVolume;
                if (f > BaseAssistantActivity.this.smoothedVolume) {
                    BaseAssistantActivity baseAssistantActivity = BaseAssistantActivity.this;
                    BaseAssistantActivity.access$516(baseAssistantActivity, (f - baseAssistantActivity.smoothedVolume) * 0.22f);
                } else {
                    BaseAssistantActivity baseAssistantActivity2 = BaseAssistantActivity.this;
                    BaseAssistantActivity.access$516(baseAssistantActivity2, (f - baseAssistantActivity2.smoothedVolume) * 0.06f);
                }
                float fMin = Math.min(1.18f, Math.max(0.97f, (float) ((Math.sin(jCurrentTimeMillis / (BaseAssistantActivity.this.currentAiState == 1 ? 160.0d : 500.0d)) * (BaseAssistantActivity.this.currentAiState == 1 ? 0.035d : 0.018d)) + 1.0d + ((double) (BaseAssistantActivity.this.smoothedVolume * 0.16f)))));
                if (BaseAssistantActivity.this.ballContainer != null) {
                    BaseAssistantActivity.this.ballContainer.setScaleX(fMin);
                    BaseAssistantActivity.this.ballContainer.setScaleY(fMin);
                }
                if (BaseAssistantActivity.this.currentAiState != 1 && (BaseAssistantActivity.this.currentAiState != 0 || !BaseAssistantActivity.this.isWaitingForWakeWord)) {
                    BaseAssistantActivity.this.resetHueShift();
                } else {
                    float f2 = BaseAssistantActivity.this.currentAiState == 1 ? 1500.0f : 5000.0f;
                    BaseAssistantActivity.this.applyHueShift(((jCurrentTimeMillis % ((long) f2)) / f2) * 360.0f);
                }
                Choreographer.getInstance().postFrameCallback(this);
            }
        });
    }

    protected void animateTextChange(final TextView textView, final String str) {
        if (textView == null) {
            return;
        }
        if (str == null || str.trim().isEmpty()) {
            textView.animate().alpha(0.0f).translationY(-15.0f).setDuration(180L).withEndAction(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda42
                @Override // java.lang.Runnable
                public final void run() {
                    BaseAssistantActivity.lambda$animateTextChange$13(textView);
                }
            }).start();
        } else {
            if (str.equals(textView.getText().toString()) && textView.getVisibility() == 0 && textView.getAlpha() > 0.8f) {
                return;
            }
            textView.setVisibility(0);
            textView.animate().alpha(0.0f).translationY(-14.0f).scaleX(0.96f).scaleY(0.96f).setDuration(140L).setInterpolator(new AccelerateInterpolator()).withEndAction(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda43
                @Override // java.lang.Runnable
                public final void run() {
                    BaseAssistantActivity.lambda$animateTextChange$14(textView, str);
                }
            }).start();
        }
    }

    static /* synthetic */ void lambda$animateTextChange$13(TextView textView) {
        textView.setText("");
        textView.setVisibility(8);
    }

    static /* synthetic */ void lambda$animateTextChange$14(TextView textView, String str) {
        textView.setText(str);
        textView.setTranslationY(14.0f);
        textView.setScaleX(0.96f);
        textView.setScaleY(0.96f);
        textView.animate().alpha(1.0f).translationY(0.0f).scaleX(1.0f).scaleY(1.0f).setDuration(240L).setInterpolator(new DecelerateInterpolator()).start();
    }

    protected void initAudioTrack() {
        AudioTrack audioTrack = new AudioTrack(3, 24000, 4, 2, AudioTrack.getMinBufferSize(24000, 4, 2) * 2, 1);
        this.audioTrack = audioTrack;
        audioTrack.play();
    }

    protected void initOkHttpAndSocket() {
        this.okHttpClient = new OkHttpClient();
        this.ttsWebSocket = this.okHttpClient.newWebSocket(new Request.Builder().url("wss://sparktts.litebase.ir/").build(), new AnonymousClass5());
    }

    /* JADX INFO: renamed from: com.spark.BaseAssistantActivity$5, reason: invalid class name */
    class AnonymousClass5 extends WebSocketListener {
        AnonymousClass5() {
        }

        @Override // okhttp3.WebSocketListener
        public void onOpen(WebSocket webSocket, Response response) {
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("action", "connect");
                jSONObject.put("apiKey", BaseAssistantActivity.WS_API_KEY);
                BaseAssistantActivity baseAssistantActivity = BaseAssistantActivity.this;
                jSONObject.put("voice", baseAssistantActivity.mapVoice(baseAssistantActivity.sh.getString("voice", "alloy")));
                webSocket.send(jSONObject.toString());
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        @Override // okhttp3.WebSocketListener
        public void onMessage(WebSocket webSocket, String str) {
            BaseAssistantActivity.this.handleTtsSocketMessage(str);
        }

        /* JADX INFO: renamed from: lambda$onFailure$0$com-spark-BaseAssistantActivity$5, reason: not valid java name */
        /* synthetic */ void m۳۳۹lambda$onFailure$0$comsparkBaseAssistantActivity$5() {
            BaseAssistantActivity.this.initOkHttpAndSocket();
        }

        @Override // okhttp3.WebSocketListener
        public void onFailure(WebSocket webSocket, Throwable th, Response response) {
            BaseAssistantActivity.this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$5$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۳۹lambda$onFailure$0$comsparkBaseAssistantActivity$5();
                }
            }, 4000L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String mapVoice(String str) {
        String lowerCase = str.toLowerCase();
        lowerCase.hashCode();
        switch (lowerCase) {
            case "echo":
                return "Schedar";
            case "nova":
                return "Erinome";
            case "onyx":
                return "Enceladus";
            case "fable":
                return "Laomedeia";
            case "shimmer":
                return "Sadachbia";
            default:
                return "Achernar";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleTtsSocketMessage(String str) {
        JSONObject jSONObjectOptJSONObject;
        try {
            JSONObject jSONObject = new JSONObject(str);
            if ("audio".equals(jSONObject.optString("action")) && jSONObject.has("data") && (jSONObjectOptJSONObject = jSONObject.getJSONObject("data").optJSONObject("modelTurn")) != null && jSONObjectOptJSONObject.has("parts")) {
                for (int i = 0; i < jSONObjectOptJSONObject.getJSONArray("parts").length(); i++) {
                    JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.getJSONArray("parts").getJSONObject(i).optJSONObject("inlineData");
                    if (jSONObjectOptJSONObject2 != null && jSONObjectOptJSONObject2.has("data")) {
                        byte[] bArrDecode = Base64.decode(jSONObjectOptJSONObject2.getString("data"), 0);
                        long jMax = Math.max(System.currentTimeMillis(), this.expectedTtsEndTime) + (((((long) bArrDecode.length) / 2) * 1000) / 24000);
                        this.expectedTtsEndTime = jMax;
                        this.micLockUntilTimestamp = jMax + 600;
                        if (this.currentAiState == 1) {
                            setAiState(2);
                        }
                        this.ttsChunkQueue.add(bArrDecode);
                        startTtsPlaybackThread();
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void setAiState(final int i) {
        this.currentAiState = i;
        this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda46
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۱۴lambda$setAiState$15$comsparkBaseAssistantActivity(i);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setAiState$15$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۱۴lambda$setAiState$15$comsparkBaseAssistantActivity(int i) {
        if (this.ballVideoPlayer != null) {
            try {
                PlaybackParams playbackParams = this.ballVideoPlayer.getPlaybackParams();
                playbackParams.setSpeed(i == 1 ? 1.2f : 1.0f);
                this.ballVideoPlayer.setPlaybackParams(playbackParams);
            } catch (Exception unused) {
            }
        }
    }

    protected void speakOut(final String str) {
        if (str == null || str.trim().isEmpty()) {
            return;
        }
        this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda30
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۲۶lambda$speakOut$16$comsparkBaseAssistantActivity(str);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$speakOut$16$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۲۶lambda$speakOut$16$comsparkBaseAssistantActivity(String str) {
        this.speechQueue.add(new SpeechItem(str.trim()));
        if (this.isSpeakingItemActive) {
            return;
        }
        playNextSpeechItem();
    }

    private static String stripDiacritics(String str) {
        return str == null ? "" : str.replaceAll("[\\u064B-\\u065F\\u0670\\u0640\\u06D6-\\u06ED]", "");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playNextSpeechItem() {
        if (this.speechQueue.isEmpty()) {
            onAllSpeechFinished();
            return;
        }
        this.isSpeakingItemActive = true;
        SpeechItem speechItemPoll = this.speechQueue.poll();
        if (speechItemPoll == null) {
            onAllSpeechFinished();
            return;
        }
        this.isAiSpeakingOrProcessing = true;
        setAiState(2);
        TextView textView = this.tvAiText;
        if (textView != null) {
            textView.setVisibility(0);
            animateTextChange(this.tvAiText, stripDiacritics(speechItemPoll.text));
        }
        if (this.ttsWebSocket != null) {
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("action", "send_text");
                jSONObject.put("text", speechItemPoll.text);
                this.ttsWebSocket.send(jSONObject.toString());
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: lambda$new$17$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۰۴lambda$new$17$comsparkBaseAssistantActivity() {
        this.isTtsPlayerRunning = false;
        this.ttsChunkQueue.clear();
        if (this.speechQueue.isEmpty()) {
            onAllSpeechFinished();
        } else {
            this.targetAudioVolume = 0.0f;
            this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda47
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.playNextSpeechItem();
                }
            }, 350L);
        }
    }

    /* JADX INFO: renamed from: lambda$new$18$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۰۵lambda$new$18$comsparkBaseAssistantActivity() {
        this.followUpActive = false;
        if ("true".equals(this.sh.getString("hey", "false"))) {
            this.isWaitingForWakeWord = true;
            updateUserPrompt();
            if ("google".equalsIgnoreCase(this.sh.getString("stt_engine", "vosk"))) {
                stopAllListening();
                if (this.owwReady) {
                    startContinuousAudioLoop();
                }
            }
        }
    }

    private void onAllSpeechFinished() {
        this.micLockUntilTimestamp = Math.max(System.currentTimeMillis(), this.expectedTtsEndTime) + 1000;
        this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۰۶lambda$onAllSpeechFinished$19$comsparkBaseAssistantActivity();
            }
        }, 600L);
    }

    /* JADX INFO: renamed from: lambda$onAllSpeechFinished$19$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۰۶lambda$onAllSpeechFinished$19$comsparkBaseAssistantActivity() {
        this.isSpeakingItemActive = false;
        this.isAiSpeakingOrProcessing = false;
        this.targetAudioVolume = 0.0f;
        if (this.pendingClose) {
            this.pendingClose = false;
            releaseMicForBackground();
            finish();
            return;
        }
        setAiState(0);
        boolean zEquals = "true".equals(this.sh.getString("hey", "false"));
        boolean zEquals2 = "false".equals(this.sh.getString("feat_continuous", "true"));
        if (!zEquals || zEquals2) {
            this.isWaitingForWakeWord = zEquals;
            this.followUpActive = false;
        } else {
            this.isWaitingForWakeWord = false;
            this.followUpActive = true;
            this.mainHandler.removeCallbacks(this.followUpTimeoutRunnable);
            this.mainHandler.postDelayed(this.followUpTimeoutRunnable, 8000L);
        }
        updateUserPrompt();
        TextureView textureView = this.videoBall;
        if (textureView != null) {
            textureView.setScaleX(1.0f);
            this.videoBall.setScaleY(1.0f);
        }
        if (!"google".equalsIgnoreCase(this.sh.getString("stt_engine", "vosk"))) {
            Recognizer recognizer = this.recognizer;
            if (recognizer != null) {
                recognizer.reset();
            }
        } else if (this.isWaitingForWakeWord && this.owwReady) {
            startContinuousAudioLoop();
        } else {
            startGoogleListening();
        }
        if (!this.pendingMyketReview || "true".equals(this.sh.getString("myket_review_done", "false"))) {
            return;
        }
        this.pendingMyketReview = false;
        this.sh.edit().putString("myket_review_done", "true").apply();
        speakOut(isChatPersian() ? "راستی، اگه از اسپارک راضی بودی خیلی خوشحالم می\u200cکنی اگه توی مایکت بهم پنج ستاره بدی و یه نظر قشنگ بنویسی؛ این برام خیلی ارزش داره و کمکم می\u200cکنه بهتر بشم." : "By the way, if you're happy with Spark, it would mean a lot if you gave me five stars and a nice review on Myket. It really helps me grow.");
        this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.openMyketReview();
            }
        }, 5000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openMyketReview() {
        try {
            try {
                Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("myket://comment?id=" + getPackageName()));
                intent.setPackage("ir.mservices.market");
                intent.addFlags(268435456);
                startActivity(intent);
            } catch (Exception unused) {
            }
        } catch (Exception unused2) {
            Intent intent2 = new Intent("android.intent.action.VIEW", Uri.parse("https://myket.ir/app/" + getPackageName()));
            intent2.addFlags(268435456);
            startActivity(intent2);
        }
    }

    private void startTtsPlaybackThread() {
        if (this.isTtsPlayerRunning) {
            return;
        }
        this.isTtsPlayerRunning = true;
        this.executor.execute(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda36
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۳۱lambda$startTtsPlaybackThread$20$comsparkBaseAssistantActivity();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$startTtsPlaybackThread$20$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۳۱lambda$startTtsPlaybackThread$20$comsparkBaseAssistantActivity() {
        while (true) {
            if (!this.isTtsPlayerRunning) {
                break;
            }
            try {
                byte[] bArrPoll = this.ttsChunkQueue.poll(800L, TimeUnit.MILLISECONDS);
                if (bArrPoll == null) {
                    long jCurrentTimeMillis = this.expectedTtsEndTime - System.currentTimeMillis();
                    if (jCurrentTimeMillis > 50) {
                        try {
                            Thread.sleep(Math.min(jCurrentTimeMillis, 100L));
                        } catch (InterruptedException unused) {
                        }
                    } else {
                        if (this.currentAiState == 2) {
                            this.targetAudioVolume = 0.0f;
                            this.mainHandler.post(this.finishSpeakingRunnable);
                            break;
                        }
                        continue;
                    }
                } else {
                    for (int i = 0; i < bArrPoll.length; i += 960) {
                        int iMin = Math.min(960, bArrPoll.length - i);
                        int i2 = iMin / 2;
                        long j = 0;
                        for (int i3 = i; i3 < (i + iMin) - 1; i3 += 2) {
                            long j2 = (short) ((bArrPoll[i3 + 1] << 8) | (bArrPoll[i3] & UByte.MAX_VALUE));
                            j += j2 * j2;
                        }
                        double dSqrt = i2 > 0 ? Math.sqrt(j / ((double) i2)) : 0.0d;
                        if (dSqrt > 300.0d) {
                            this.targetAudioVolume = (float) Math.min(1.0d, (dSqrt - 300.0d) / 6500.0d);
                        } else {
                            this.targetAudioVolume = 0.0f;
                        }
                        AudioTrack audioTrack = this.audioTrack;
                        if (audioTrack != null) {
                            audioTrack.write(bArrPoll, i, iMin);
                        }
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        this.isTtsPlayerRunning = false;
    }

    protected void startSelectedSttEngine() {
        this.sttEngineStarted = true;
        if ("google".equalsIgnoreCase(this.sh.getString("stt_engine", "vosk"))) {
            startGoogleSpeechEngine();
        } else {
            startVoskEngine();
        }
    }

    private void releaseMicForBackground() {
        this.isRecordingThreadRunning = false;
        SpeechRecognizer speechRecognizer = this.googleRecognizer;
        if (speechRecognizer != null) {
            try {
                speechRecognizer.cancel();
            } catch (Exception unused) {
            }
            this.isGoogleListening = false;
        }
        Recognizer recognizer = this.recognizer;
        if (recognizer != null) {
            try {
                recognizer.reset();
            } catch (Exception unused2) {
            }
        }
    }

    private void resumeMicForForeground() {
        if (this.sttEngineStarted) {
            if ("google".equalsIgnoreCase(this.sh.getString("stt_engine", "vosk"))) {
                if (this.isGoogleListening) {
                    return;
                }
                startGoogleSpeechEngine();
            } else if (this.recognizer != null && !this.isRecordingThreadRunning) {
                startContinuousAudioLoop();
            } else if (this.recognizer == null) {
                startVoskEngine();
            }
        }
    }

    private boolean checkWakeWordPrecise(String str) {
        if (str == null) {
            return false;
        }
        String strTrim = str.toLowerCase().trim();
        return strTrim.contains("spark") || strTrim.contains("heyspark") || strTrim.contains("اسپارک") || strTrim.contains("اسپارك");
    }

    private boolean isByeCommand(String str) {
        if (str == null) {
            return false;
        }
        String strTrim = str.toLowerCase().trim();
        return strTrim.equals("bye") || strTrim.equals("bye bye") || strTrim.contains("goodbye") || strTrim.contains("good bye") || strTrim.contains("بای بای") || strTrim.contains("بای") || strTrim.contains("خداحافظ") || strTrim.contains("خدافظ") || strTrim.contains("فعلا") || strTrim.contains("فعلاً");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void processSpokenText(String str) {
        String str2;
        String str3;
        if (this.isAgentRunning || this.isAiSpeakingOrProcessing || str == null || str.trim().isEmpty()) {
            return;
        }
        final String lowerCase = str.trim().toLowerCase();
        boolean zIsChatPersian = isChatPersian();
        boolean zEqualsIgnoreCase = "google".equalsIgnoreCase(this.sh.getString("stt_engine", "vosk"));
        if (this.isWaitingForCallDecision) {
            this.isWaitingForCallDecision = false;
            if (lowerCase.contains("جواب") || lowerCase.contains("وصل") || lowerCase.contains("answer")) {
                acceptIncomingCall();
                speakOut(zIsChatPersian ? "تماس وصل شد." : "Call connected.");
                return;
            } else {
                rejectIncomingCall();
                speakOut(zIsChatPersian ? "تماس رد شد." : "Call rejected.");
                return;
            }
        }
        if (this.isWaitingForReplyBody) {
            this.isWaitingForReplyBody = false;
            sendSmsDirectly(this.lastSmsSenderNumber, lowerCase);
            if (zIsChatPersian) {
                str3 = "پیامک شما به " + this.lastSmsSenderName + " ارسال شد.";
            } else {
                str3 = "Your message was sent to " + this.lastSmsSenderName + ".";
            }
            speakOut(str3);
            return;
        }
        if (this.isWaitingForReplyDecision) {
            this.isWaitingForReplyDecision = false;
            if (lowerCase.contains("آره") || lowerCase.contains("بله") || lowerCase.contains("yes")) {
                this.isWaitingForReplyBody = true;
                speakOut(zIsChatPersian ? "چی براش بفرستم؟ بگو تا ارسال کنم." : "What should I send? Say your message.");
                return;
            } else {
                speakOut(zIsChatPersian ? "باشه، جوابی ارسال نشد." : "Alright, no reply was sent.");
                return;
            }
        }
        if (this.isWaitingForReadConfirmation) {
            this.isWaitingForReadConfirmation = false;
            if (lowerCase.contains("آره") || lowerCase.contains("بله") || lowerCase.contains("بخون") || lowerCase.contains("yes") || lowerCase.contains("read")) {
                speakOut(this.pendingNotificationText);
                if (!this.pendingIsSms || (str2 = this.lastSmsSenderNumber) == null || str2.isEmpty()) {
                    return;
                }
                this.isWaitingForReplyDecision = true;
                speakOut(zIsChatPersian ? "می\u200cخوای براش جواب بفرستم؟" : "Would you like me to reply?");
                return;
            }
            speakOut(zIsChatPersian ? "باشه." : "Alright.");
            return;
        }
        if (this.isWaitingForWakeWord) {
            if (!checkWakeWordPrecise(lowerCase)) {
                if (zEqualsIgnoreCase) {
                    restartGoogleListeningDelayed(150L);
                    return;
                }
                return;
            } else {
                this.isWaitingForWakeWord = false;
                this.targetAudioVolume = 0.4f;
                this.mainHandler.post(new BaseAssistantActivity$$ExternalSyntheticLambda44(this));
                if (zEqualsIgnoreCase) {
                    restartGoogleListeningDelayed(100L);
                    return;
                }
                return;
            }
        }
        this.followUpActive = false;
        this.mainHandler.removeCallbacks(this.followUpTimeoutRunnable);
        if (isByeCommand(lowerCase)) {
            this.pendingClose = true;
            speakOut(zIsChatPersian ? "خداحافظ!" : "Goodbye!");
            return;
        }
        this.isAiSpeakingOrProcessing = true;
        this.targetAudioVolume = 0.0f;
        setAiState(1);
        this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda49
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۱۲lambda$processSpokenText$21$comsparkBaseAssistantActivity(lowerCase);
            }
        });
        int i = this.sh.getInt("assistant_msg_count", 0) + 1;
        this.sh.edit().putInt("assistant_msg_count", i).apply();
        if (i >= 2 && !"true".equals(this.sh.getString("myket_review_done", "false"))) {
            this.pendingMyketReview = true;
        }
        sendTextToAiServer(lowerCase);
    }

    /* JADX INFO: renamed from: lambda$processSpokenText$21$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۱۲lambda$processSpokenText$21$comsparkBaseAssistantActivity(String str) {
        TextView textView = this.tvUserText;
        if (textView != null) {
            textView.setText(str);
        }
    }

    private void startGoogleSpeechEngine() {
        String str;
        if (!SpeechRecognizer.isRecognitionAvailable(this)) {
            if (isUiPersian()) {
                str = "سرویس تشخیص صدای گوگل در دستگاه فعال نیست. از وسک استفاده می\u200cشود.";
            } else {
                str = "Google speech recognition is unavailable. Using Vosk instead.";
            }
            Toast.makeText(this, str, 0).show();
            startVoskEngine();
            return;
        }
        this.isWaitingForWakeWord = initialWaitForWakeWord();
        TextView textView = this.statusIndicator;
        if (textView != null) {
            textView.setVisibility(8);
        }
        TextView textView2 = this.tvUserText;
        if (textView2 != null) {
            textView2.setVisibility(0);
        }
        updateUserPrompt();
        initGoogleRecognizer();
        if (this.isWaitingForWakeWord && this.owwReady) {
            startContinuousAudioLoop();
        } else {
            startGoogleListening();
        }
    }

    private void initGoogleRecognizer() {
        SpeechRecognizer speechRecognizer = this.googleRecognizer;
        if (speechRecognizer != null) {
            try {
                speechRecognizer.destroy();
            } catch (Exception unused) {
            }
        }
        this.googleRecognizer = SpeechRecognizer.createSpeechRecognizer(this);
        Intent intent = new Intent("android.speech.action.RECOGNIZE_SPEECH");
        this.googleSpeechIntent = intent;
        intent.putExtra("android.speech.extra.LANGUAGE_MODEL", "free_form");
        String string = this.sh.getString("c_language", "fa-IR");
        this.googleSpeechIntent.putExtra("android.speech.extra.LANGUAGE", string);
        this.googleSpeechIntent.putExtra("android.speech.extra.LANGUAGE_PREFERENCE", string);
        this.googleSpeechIntent.putExtra("android.speech.extra.PARTIAL_RESULTS", true);
        this.googleSpeechIntent.putExtra("android.speech.extra.MAX_RESULTS", 3);
        this.googleRecognizer.setRecognitionListener(new AnonymousClass6());
    }

    /* JADX INFO: renamed from: com.spark.BaseAssistantActivity$6, reason: invalid class name */
    class AnonymousClass6 implements RecognitionListener {
        @Override // android.speech.RecognitionListener
        public void onBeginningOfSpeech() {
        }

        @Override // android.speech.RecognitionListener
        public void onBufferReceived(byte[] bArr) {
        }

        @Override // android.speech.RecognitionListener
        public void onEvent(int i, Bundle bundle) {
        }

        AnonymousClass6() {
        }

        @Override // android.speech.RecognitionListener
        public void onReadyForSpeech(Bundle bundle) {
            BaseAssistantActivity.this.isGoogleListening = true;
        }

        @Override // android.speech.RecognitionListener
        public void onRmsChanged(float f) {
            if (BaseAssistantActivity.this.isAiSpeakingOrProcessing) {
                return;
            }
            BaseAssistantActivity.this.targetAudioVolume = f > 1.0f ? Math.min(1.0f, (f - 1.0f) / 7.0f) : 0.0f;
        }

        @Override // android.speech.RecognitionListener
        public void onEndOfSpeech() {
            BaseAssistantActivity.this.isGoogleListening = false;
            BaseAssistantActivity.this.targetAudioVolume = 0.0f;
            BaseAssistantActivity.this.muteSystemBeep();
        }

        @Override // android.speech.RecognitionListener
        public void onError(int i) {
            BaseAssistantActivity.this.isGoogleListening = false;
            BaseAssistantActivity.this.targetAudioVolume = 0.0f;
            BaseAssistantActivity.this.muteSystemBeep();
            if (BaseAssistantActivity.this.isAiSpeakingOrProcessing) {
                return;
            }
            BaseAssistantActivity.this.restartGoogleListeningDelayed(100L);
        }

        @Override // android.speech.RecognitionListener
        public void onResults(Bundle bundle) {
            ArrayList<String> stringArrayList;
            BaseAssistantActivity.this.isGoogleListening = false;
            BaseAssistantActivity.this.targetAudioVolume = 0.0f;
            if (bundle != null && (stringArrayList = bundle.getStringArrayList("results_recognition")) != null && !stringArrayList.isEmpty()) {
                BaseAssistantActivity.this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$6$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m۳۴۱lambda$onResults$0$comsparkBaseAssistantActivity$6();
                    }
                }, 250L);
                BaseAssistantActivity.this.processSpokenText(stringArrayList.get(0));
            } else {
                if (BaseAssistantActivity.this.isAiSpeakingOrProcessing) {
                    return;
                }
                BaseAssistantActivity.this.restartGoogleListeningDelayed(100L);
            }
        }

        /* JADX INFO: renamed from: lambda$onResults$0$com-spark-BaseAssistantActivity$6, reason: not valid java name */
        /* synthetic */ void m۳۴۱lambda$onResults$0$comsparkBaseAssistantActivity$6() {
            BaseAssistantActivity.this.unmuteSystemBeep();
        }

        @Override // android.speech.RecognitionListener
        public void onPartialResults(Bundle bundle) {
            ArrayList<String> stringArrayList;
            if (BaseAssistantActivity.this.isAiSpeakingOrProcessing || bundle == null || (stringArrayList = bundle.getStringArrayList("results_recognition")) == null || stringArrayList.isEmpty() || BaseAssistantActivity.this.isWaitingForWakeWord) {
                return;
            }
            final String str = stringArrayList.get(0);
            BaseAssistantActivity.this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$6$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۴۰lambda$onPartialResults$1$comsparkBaseAssistantActivity$6(str);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onPartialResults$1$com-spark-BaseAssistantActivity$6, reason: not valid java name */
        /* synthetic */ void m۳۴۰lambda$onPartialResults$1$comsparkBaseAssistantActivity$6(String str) {
            if (BaseAssistantActivity.this.tvUserText != null) {
                BaseAssistantActivity.this.tvUserText.setText(str);
            }
        }
    }

    private void startGoogleListening() {
        if (this.isAgentRunning || this.isAiSpeakingOrProcessing || this.isGoogleListening || this.googleRecognizer == null) {
            return;
        }
        this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۳۰lambda$startGoogleListening$23$comsparkBaseAssistantActivity();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$startGoogleListening$23$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۳۰lambda$startGoogleListening$23$comsparkBaseAssistantActivity() {
        try {
            muteSystemBeep();
            this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda37
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۲۹lambda$startGoogleListening$22$comsparkBaseAssistantActivity();
                }
            }, 30L);
        } catch (Exception unused) {
            unmuteSystemBeep();
        }
    }

    /* JADX INFO: renamed from: lambda$startGoogleListening$22$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۲۹lambda$startGoogleListening$22$comsparkBaseAssistantActivity() {
        SpeechRecognizer speechRecognizer;
        try {
            if (!this.isAgentRunning && !this.isAiSpeakingOrProcessing && (speechRecognizer = this.googleRecognizer) != null) {
                speechRecognizer.startListening(this.googleSpeechIntent);
                this.isGoogleListening = true;
            } else {
                unmuteSystemBeep();
            }
        } catch (Exception unused) {
            unmuteSystemBeep();
            restartGoogleListeningDelayed(250L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void restartGoogleListeningDelayed(long j) {
        if (this.isAgentRunning || this.isAiSpeakingOrProcessing || isFinishing()) {
            return;
        }
        this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۱۳xc5a3aa10();
            }
        }, j);
    }

    /* JADX INFO: renamed from: lambda$restartGoogleListeningDelayed$24$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۱۳xc5a3aa10() {
        if (this.isAgentRunning || this.isAiSpeakingOrProcessing || isFinishing()) {
            return;
        }
        startGoogleListening();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void muteSystemBeep() {
        try {
            AudioManager audioManager = (AudioManager) getSystemService("audio");
            if (audioManager == null || this.isMutedForGoogle) {
                return;
            }
            audioManager.adjustStreamVolume(1, -100, 0);
            audioManager.adjustStreamVolume(5, -100, 0);
            this.isMutedForGoogle = true;
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void unmuteSystemBeep() {
        try {
            AudioManager audioManager = (AudioManager) getSystemService("audio");
            if (audioManager == null || !this.isMutedForGoogle) {
                return;
            }
            audioManager.adjustStreamVolume(1, 100, 0);
            audioManager.adjustStreamVolume(5, 100, 0);
            this.isMutedForGoogle = false;
        } catch (Exception unused) {
        }
    }

    private void stopAllListening() {
        SpeechRecognizer speechRecognizer = this.googleRecognizer;
        if (speechRecognizer != null) {
            try {
                speechRecognizer.stopListening();
                this.googleRecognizer.cancel();
            } catch (Exception unused) {
            }
            this.isGoogleListening = false;
        }
        this.targetAudioVolume = 0.0f;
    }

    private void startVoskEngine() {
        TextView textView = this.statusIndicator;
        if (textView != null) {
            textView.setVisibility(0);
            this.statusIndicator.setText(isUiPersian() ? "در حال آماده\u200cسازی مدل صوتی..." : "Preparing speech model...");
        }
        this.isWaitingForWakeWord = initialWaitForWakeWord();
        this.executor.execute(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۳۵lambda$startVoskEngine$28$comsparkBaseAssistantActivity();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$startVoskEngine$28$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۳۵lambda$startVoskEngine$28$comsparkBaseAssistantActivity() {
        String[] strArr;
        InputStream inputStreamOpen;
        try {
            boolean zIsChatPersian = isChatPersian();
            File file = new File(getFilesDir(), zIsChatPersian ? "model-fa" : "model-en");
            File fileFindActualModelDir = findActualModelDir(file);
            if (fileFindActualModelDir == null) {
                this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda24
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m۳۳۲lambda$startVoskEngine$25$comsparkBaseAssistantActivity();
                    }
                });
                deleteRecursive(file);
                file.mkdirs();
                if (zIsChatPersian) {
                    strArr = new String[]{"models/fa.model", "models/fa", "fa.model", "models/fa.zip"};
                } else {
                    strArr = new String[]{"models/en.model", "models/en", "en.model", "models/en.zip"};
                }
                int length = strArr.length;
                int i = 0;
                while (true) {
                    if (i >= length) {
                        inputStreamOpen = null;
                        break;
                    } else {
                        try {
                            inputStreamOpen = getAssets().open(strArr[i]);
                            break;
                        } catch (Exception unused) {
                            i++;
                        }
                    }
                }
                if (inputStreamOpen == null) {
                    throw new Exception(zIsChatPersian ? "فایل مدل صوتی در پوشه assets پیدا نشد." : "Speech model file not found in assets.");
                }
                unzipStreamSafely(inputStreamOpen, file);
                File fileFindActualModelDir2 = findActualModelDir(file);
                if (fileFindActualModelDir2 != null) {
                    file = fileFindActualModelDir2;
                }
            } else {
                file = fileFindActualModelDir;
            }
            this.voskModel = new Model(file.getAbsolutePath());
            this.recognizer = new Recognizer(this.voskModel, 16000.0f);
            this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda25
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۳۳lambda$startVoskEngine$26$comsparkBaseAssistantActivity();
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
            final String message = e.getMessage() != null ? e.getMessage() : e.toString();
            this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda26
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۳۴lambda$startVoskEngine$27$comsparkBaseAssistantActivity(message);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$startVoskEngine$25$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۳۲lambda$startVoskEngine$25$comsparkBaseAssistantActivity() {
        TextView textView = this.statusIndicator;
        if (textView != null) {
            textView.setText(isUiPersian() ? "در حال استخراج مدل..." : "Extracting model...");
        }
    }

    /* JADX INFO: renamed from: lambda$startVoskEngine$26$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۳۳lambda$startVoskEngine$26$comsparkBaseAssistantActivity() {
        TextView textView = this.statusIndicator;
        if (textView != null) {
            textView.setVisibility(8);
        }
        TextView textView2 = this.tvUserText;
        if (textView2 != null) {
            textView2.setVisibility(0);
        }
        updateUserPrompt();
        startContinuousAudioLoop();
    }

    /* JADX INFO: renamed from: lambda$startVoskEngine$27$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۳۴lambda$startVoskEngine$27$comsparkBaseAssistantActivity(String str) {
        TextView textView = this.statusIndicator;
        if (textView != null) {
            textView.setVisibility(0);
            TextView textView2 = this.statusIndicator;
            StringBuilder sb = new StringBuilder();
            sb.append(isUiPersian() ? "خطا: " : "Error: ");
            sb.append(str);
            textView2.setText(sb.toString());
        }
    }

    private void startContinuousAudioLoop() {
        if (this.isRecordingThreadRunning) {
            return;
        }
        int iMax = Math.max(AudioRecord.getMinBufferSize(SAMPLE_RATE, 16, 2), 2048);
        if (ActivityCompat.checkSelfPermission(this, "android.permission.RECORD_AUDIO") != 0) {
            return;
        }
        this.audioRecord = new AudioRecord(6, SAMPLE_RATE, 16, 2, iMax);
        int audioSessionId = this.audioRecord.getAudioSessionId();
        if (NoiseSuppressor.isAvailable()) {
            NoiseSuppressor.create(audioSessionId).setEnabled(true);
        }
        if (AutomaticGainControl.isAvailable()) {
            AutomaticGainControl.create(audioSessionId).setEnabled(true);
        }
        if (AcousticEchoCanceler.isAvailable()) {
            AcousticEchoCanceler.create(audioSessionId).setEnabled(true);
        }
        if (this.audioRecord.getState() != 1) {
            return;
        }
        this.audioRecord.startRecording();
        this.isRecordingThreadRunning = true;
        this.executor.execute(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۲۸x4e266b21();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$startContinuousAudioLoop$29$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۲۸x4e266b21() {
        byte[] bArr = new byte[2048];
        boolean zEquals = "false".equals(this.sh.getString("feat_barge", "true"));
        int i = 0;
        while (this.isRecordingThreadRunning) {
            int i2 = this.audioRecord.read(bArr, 0, 2048);
            if (i2 > 0) {
                if (this.isAiSpeakingOrProcessing || this.isSpeakingItemActive || this.isTtsPlayerRunning || !this.speechQueue.isEmpty() || System.currentTimeMillis() < this.micLockUntilTimestamp) {
                    if (zEquals || this.currentAiState != 2 || !this.isTtsPlayerRunning || this.targetAudioVolume >= 0.06f || bufferRms(bArr, i2) <= BARGE_RMS_THRESHOLD) {
                        i = 0;
                    } else {
                        i++;
                        if (i >= 5) {
                            this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda45
                                @Override // java.lang.Runnable
                                public final void run() {
                                    this.f$0.triggerBargeIn();
                                }
                            });
                            i = 0;
                        }
                    }
                    Recognizer recognizer = this.recognizer;
                    if (recognizer != null) {
                        recognizer.reset();
                    }
                } else {
                    int i3 = i2 / 2;
                    long j = 0;
                    for (int i4 = 0; i4 < i2 - 1; i4 += 2) {
                        long j2 = (short) ((bArr[i4 + 1] << 8) | (bArr[i4] & UByte.MAX_VALUE));
                        j += j2 * j2;
                    }
                    processLiveAudioAmplitude(i3 > 0 ? Math.sqrt(j / ((double) i3)) : 0.0d);
                    boolean zEqualsIgnoreCase = "google".equalsIgnoreCase(this.sh.getString("stt_engine", "vosk"));
                    if (this.owwReady && this.owwDetector != null && (!zEqualsIgnoreCase || this.isWaitingForWakeWord)) {
                        short[] sArr = new short[i3];
                        for (int i5 = 0; i5 < i3; i5++) {
                            int i6 = i5 * 2;
                            sArr[i5] = (short) ((bArr[i6] & UByte.MAX_VALUE) | (bArr[i6 + 1] << 8));
                        }
                        this.owwDetector.feed(sArr, i3);
                    }
                    if (this.isWaitingForWakeWord) {
                        Recognizer recognizer2 = this.recognizer;
                        if (recognizer2 != null) {
                            recognizer2.reset();
                        }
                    } else if (zEqualsIgnoreCase) {
                        this.isRecordingThreadRunning = false;
                    } else {
                        Recognizer recognizer3 = this.recognizer;
                        if (recognizer3 != null) {
                            if (recognizer3.acceptWaveForm(bArr, i2)) {
                                handleVoskResult(this.recognizer.getResult());
                            } else {
                                handleVoskPartial(this.recognizer.getPartialResult());
                            }
                        }
                    }
                }
            }
        }
        try {
            AudioRecord audioRecord = this.audioRecord;
            if (audioRecord != null) {
                audioRecord.stop();
            }
        } catch (Exception unused) {
        }
        try {
            AudioRecord audioRecord2 = this.audioRecord;
            if (audioRecord2 != null) {
                audioRecord2.release();
            }
        } catch (Exception unused2) {
        }
        this.audioRecord = null;
    }

    private double bufferRms(byte[] bArr, int i) {
        int i2 = i / 2;
        long j = 0;
        int i3 = 0;
        while (true) {
            int i4 = i3 + 1;
            if (i4 >= i) {
                break;
            }
            long j2 = (short) ((bArr[i4] << 8) | (bArr[i3] & UByte.MAX_VALUE));
            j += j2 * j2;
            i3 += 2;
        }
        if (i2 > 0) {
            return Math.sqrt(j / ((double) i2));
        }
        return 0.0d;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void triggerBargeIn() {
        if (this.currentAiState != 2) {
            return;
        }
        this.isTtsPlayerRunning = false;
        this.ttsChunkQueue.clear();
        this.speechQueue.clear();
        AudioTrack audioTrack = this.audioTrack;
        if (audioTrack != null) {
            try {
                audioTrack.pause();
            } catch (Exception unused) {
            }
            try {
                this.audioTrack.flush();
            } catch (Exception unused2) {
            }
            try {
                this.audioTrack.play();
            } catch (Exception unused3) {
            }
        }
        this.isSpeakingItemActive = false;
        this.isAiSpeakingOrProcessing = false;
        this.micLockUntilTimestamp = 0L;
        this.expectedTtsEndTime = 0L;
        this.targetAudioVolume = 0.0f;
        this.isWaitingForWakeWord = false;
        this.followUpActive = false;
        this.mainHandler.removeCallbacks(this.followUpTimeoutRunnable);
        setAiState(0);
        updateUserPrompt();
        Recognizer recognizer = this.recognizer;
        if (recognizer != null) {
            try {
                recognizer.reset();
            } catch (Exception unused4) {
            }
        }
        if ("google".equalsIgnoreCase(this.sh.getString("stt_engine", "vosk"))) {
            startGoogleListening();
        }
    }

    private void processLiveAudioAmplitude(double d) {
        if (this.isAiSpeakingOrProcessing) {
            this.targetAudioVolume = 0.0f;
        } else {
            this.targetAudioVolume = d >= 300.0d ? (float) Math.min(1.0d, (d - 300.0d) / 6000.0d) : 0.0f;
        }
    }

    private void handleVoskPartial(String str) {
        if (this.isAiSpeakingOrProcessing) {
            return;
        }
        try {
            final String strTrim = new JSONObject(str).optString("partial", "").trim();
            if (strTrim.isEmpty() || this.isWaitingForWakeWord) {
                return;
            }
            this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda19
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۰۱lambda$handleVoskPartial$30$comsparkBaseAssistantActivity(strTrim);
                }
            });
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: lambda$handleVoskPartial$30$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۰۱lambda$handleVoskPartial$30$comsparkBaseAssistantActivity(String str) {
        TextView textView = this.tvUserText;
        if (textView != null) {
            textView.setText(str);
        }
    }

    private void handleVoskResult(String str) {
        if (this.isAiSpeakingOrProcessing) {
            return;
        }
        try {
            String lowerCase = new JSONObject(str).optString("text", "").trim().toLowerCase();
            if (lowerCase.isEmpty()) {
                return;
            }
            processSpokenText(lowerCase);
        } catch (Exception unused) {
        }
    }

    private void sendTextToAiServer(String str) {
        this.okHttpClient.newCall(new Request.Builder().url("https://litebase.ir/assistant/ai.php").post(new FormBody.Builder().add("text", str).add("voice", mapVoice(this.sh.getString("voice", "alloy"))).add("serial", this.sh.getString("serial", "default")).build()).build()).enqueue(new AnonymousClass7());
    }

    /* JADX INFO: renamed from: com.spark.BaseAssistantActivity$7, reason: invalid class name */
    class AnonymousClass7 implements Callback {
        AnonymousClass7() {
        }

        @Override // okhttp3.Callback
        public void onFailure(Call call, IOException iOException) {
            BaseAssistantActivity.this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$7$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۴۲lambda$onFailure$0$comsparkBaseAssistantActivity$7();
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onFailure$0$com-spark-BaseAssistantActivity$7, reason: not valid java name */
        /* synthetic */ void m۳۴۲lambda$onFailure$0$comsparkBaseAssistantActivity$7() {
            BaseAssistantActivity baseAssistantActivity = BaseAssistantActivity.this;
            Toast.makeText(baseAssistantActivity, baseAssistantActivity.isUiPersian() ? "خطا در ارتباط با سرور" : "Server connection error", 0).show();
            BaseAssistantActivity.this.finishSpeakingRunnable.run();
        }

        @Override // okhttp3.Callback
        public void onResponse(Call call, Response response) throws IOException {
            if (!response.isSuccessful() || response.body() == null) {
                BaseAssistantActivity.this.mainHandler.post(BaseAssistantActivity.this.finishSpeakingRunnable);
            } else {
                final String strString = response.body().string();
                BaseAssistantActivity.this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$7$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m۳۴۳lambda$onResponse$1$comsparkBaseAssistantActivity$7(strString);
                    }
                });
            }
        }

        /* JADX INFO: renamed from: lambda$onResponse$1$com-spark-BaseAssistantActivity$7, reason: not valid java name */
        /* synthetic */ void m۳۴۳lambda$onResponse$1$comsparkBaseAssistantActivity$7(String str) {
            BaseAssistantActivity.this.processAiResponse(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void processAiResponse(String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.has("result")) {
                Object obj = jSONObject.get("result");
                jSONObject = obj instanceof JSONObject ? (JSONObject) obj : new JSONObject(obj.toString());
            }
            String strOptString = jSONObject.optString("text", "");
            String strOptString2 = jSONObject.optString("method", "");
            String strOptString3 = jSONObject.optString("data", "");
            if (!strOptString.isEmpty()) {
                speakOut(strOptString);
            }
            if (!strOptString2.isEmpty()) {
                if ("PLAY_MUSIC".equals(strOptString2)) {
                    startMusicSearch(jSONObject);
                } else {
                    executeAssistantAction(strOptString2, strOptString3);
                }
            }
            if (strOptString.isEmpty() && strOptString2.isEmpty()) {
                this.mainHandler.post(this.finishSpeakingRunnable);
            } else {
                this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda33
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.ensureListeningIfIdle();
                    }
                }, 1500L);
            }
        } catch (Exception unused) {
            this.mainHandler.post(this.finishSpeakingRunnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ensureListeningIfIdle() {
        if (this.isAgentRunning || !this.isAiSpeakingOrProcessing || this.isSpeakingItemActive || this.isTtsPlayerRunning || !this.speechQueue.isEmpty()) {
            return;
        }
        this.finishSpeakingRunnable.run();
    }

    /* JADX WARN: Code duplicated, block: B:170:0x051e  */
    /* JADX WARN: Code duplicated, block: B:69:0x0105  */
    private void executeAssistantAction(String str, final String str2) {
        String strValueOf;
        long timeInMillis;
        String str3;
        boolean zIsChatPersian = isChatPersian();
        try {
            switch (str) {
                case "NO_SUB":
                    this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda31
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m۲۹۹lambda$executeAssistantAction$32$comsparkBaseAssistantActivity();
                        }
                    });
                    return;
                case "APP_TASK":
                    if (!isAccessibilityServiceEnabled()) {
                        requestAccessibilityPermission();
                        speakOut(zIsChatPersian ? "لطفاً دسترسی کنترل خودکار را در تنظیمات فعال کنید." : "Please enable Accessibility Service in Settings.");
                        return;
                    }
                    SparkAccessibilityService sparkAccessibilityService = SparkAccessibilityService.getInstance();
                    if (sparkAccessibilityService != null) {
                        startAgentTaskFlow(sparkAccessibilityService, str2);
                        return;
                    } else {
                        speakOut(zIsChatPersian ? "در حال آماده\u200cسازی ابزار خودکار..." : "Preparing autonomous agent...");
                        this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda32
                            @Override // java.lang.Runnable
                            public final void run() {
                                this.f$0.m۳۰۰lambda$executeAssistantAction$33$comsparkBaseAssistantActivity(str2);
                            }
                        }, 600L);
                        return;
                    }
                case "SAVE_NOTE":
                    saveVoiceNote(str2);
                    speakOut(zIsChatPersian ? "یادداشت شما ذخیره شد." : "Your note has been saved.");
                    return;
                case "READ_NOTIF":
                    if (this.pendingNotificationText.isEmpty()) {
                        str3 = zIsChatPersian ? "اعلان جدیدی نداری." : "You have no new notifications.";
                    } else {
                        str3 = this.pendingNotificationText;
                    }
                    speakOut(str3);
                    return;
                case "BRIEFING":
                    speakOut(generateDailyBriefing());
                    return;
                case "TIMER":
                    try {
                        startVoiceTimer(Integer.parseInt(str2.trim()), zIsChatPersian ? "تایمر" : "timer");
                        return;
                    } catch (Exception unused) {
                        speakOut(zIsChatPersian ? "زمان تایمر مشخص نیست." : "Timer duration is unclear.");
                        return;
                    }
                case "REMINDER":
                    try {
                        HashMap map = (HashMap) new Gson().fromJson(str2, new TypeToken<HashMap<String, Object>>() { // from class: com.spark.BaseAssistantActivity.8
                        }.getType());
                        if (map.get("TEXT") != null) {
                            strValueOf = String.valueOf(map.get("TEXT"));
                        } else {
                            strValueOf = zIsChatPersian ? "یادآوری" : "Reminder";
                        }
                        Object obj = map.get("IN");
                        Object obj2 = map.get("AT");
                        if (obj != null && !String.valueOf(obj).trim().isEmpty()) {
                            timeInMillis = System.currentTimeMillis() + (((long) Double.parseDouble(String.valueOf(obj).trim())) * 1000);
                        } else if (obj2 == null || String.valueOf(obj2).trim().isEmpty()) {
                            timeInMillis = -1;
                        } else {
                            String[] strArrSplit = String.valueOf(obj2).replace(" ", "").split(",");
                            if (strArrSplit.length >= 5) {
                                Calendar calendar = Calendar.getInstance();
                                calendar.set(Integer.parseInt(strArrSplit[0]), Integer.parseInt(strArrSplit[1]) - 1, Integer.parseInt(strArrSplit[2]), Integer.parseInt(strArrSplit[3]), Integer.parseInt(strArrSplit[4]), 0);
                                calendar.set(14, 0);
                                timeInMillis = calendar.getTimeInMillis();
                            } else {
                                timeInMillis = -1;
                            }
                        }
                        if (timeInMillis <= System.currentTimeMillis()) {
                            speakOut(zIsChatPersian ? "زمان یادآوری درست مشخص نشد." : "The reminder time was unclear.");
                            return;
                        } else {
                            SparkReminderReceiver.schedule(this, timeInMillis, strValueOf);
                            speakOut(zIsChatPersian ? "باشه، یادت می\u200cندازم." : "Okay, I'll remind you.");
                            return;
                        }
                    } catch (Exception unused2) {
                        speakOut(zIsChatPersian ? "نتونستم یادآوری رو تنظیم کنم." : "I couldn't set the reminder.");
                        return;
                    }
                case "GET_NOTES":
                    speakOut(getAllVoiceNotes());
                    return;
                case "BATTERY":
                    speakOut(getBatteryStatusInfo());
                    return;
                case "VOLUME":
                    AudioManager audioManager = (AudioManager) getSystemService("audio");
                    if (audioManager != null) {
                        if ("up".equalsIgnoreCase(str2)) {
                            audioManager.adjustStreamVolume(3, 1, 1);
                            return;
                        }
                        if ("down".equalsIgnoreCase(str2)) {
                            audioManager.adjustStreamVolume(3, -1, 1);
                            return;
                        } else if ("mute".equalsIgnoreCase(str2)) {
                            audioManager.adjustStreamVolume(3, -100, 1);
                            return;
                        } else {
                            try {
                                audioManager.setStreamVolume(3, (int) (audioManager.getStreamMaxVolume(3) * (Math.min(100, Math.max(0, Integer.parseInt(str2.trim().replace("%", "")))) / 100.0f)), 1);
                                return;
                            } catch (Exception unused3) {
                                return;
                            }
                        }
                    }
                    return;
                case "BRIGHTNESS":
                    WindowManager.LayoutParams attributes = getWindow().getAttributes();
                    float f = attributes.screenBrightness < 0.0f ? 0.5f : attributes.screenBrightness;
                    if ("up".equalsIgnoreCase(str2)) {
                        attributes.screenBrightness = Math.min(1.0f, f + 0.3f);
                    } else if ("down".equalsIgnoreCase(str2)) {
                        attributes.screenBrightness = Math.max(0.1f, f - 0.3f);
                    } else {
                        try {
                            attributes.screenBrightness = Math.min(1.0f, Math.max(0.1f, Integer.parseInt(str2.trim().replace("%", "")) / 100.0f));
                            break;
                        } catch (Exception unused4) {
                        }
                    }
                    getWindow().setAttributes(attributes);
                    return;
                case "READ_SMS":
                    if (this.pendingNotificationText.isEmpty() || !(this.pendingNotificationText.contains("پیامک") || this.pendingNotificationText.toLowerCase().contains("sms"))) {
                        speakOut(getLastSmsMessage());
                        return;
                    } else {
                        speakOut(this.pendingNotificationText);
                        return;
                    }
                case "OPEN_APP":
                    Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage(str2);
                    if (launchIntentForPackage != null) {
                        startActivity(launchIntentForPackage);
                        return;
                    }
                    return;
                case "CALL":
                    if (ContextCompat.checkSelfPermission(this, "android.permission.CALL_PHONE") == 0) {
                        startActivity(new Intent("android.intent.action.CALL", Uri.parse("tel:" + str2)));
                        return;
                    } else {
                        startActivity(new Intent("android.intent.action.DIAL", Uri.parse("tel:" + str2)));
                        return;
                    }
                case "SEARCH_WEB":
                    startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://www.google.com/search?q=" + Uri.encode(str2))));
                    return;
                case "FLASH":
                    CameraManager cameraManager = (CameraManager) getSystemService("camera");
                    if (cameraManager == null || cameraManager.getCameraIdList().length <= 0) {
                        return;
                    }
                    cameraManager.setTorchMode(cameraManager.getCameraIdList()[0], "enable".equalsIgnoreCase(str2));
                    return;
                case "WIFI":
                    if (Build.VERSION.SDK_INT >= 29) {
                        startActivity(new Intent("android.settings.panel.action.WIFI"));
                        return;
                    }
                    WifiManager wifiManager = (WifiManager) getApplicationContext().getSystemService("wifi");
                    if (wifiManager != null) {
                        wifiManager.setWifiEnabled("enable".equalsIgnoreCase(str2));
                        return;
                    }
                    return;
                case "BLUETOOTH":
                    BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
                    if (defaultAdapter != null) {
                        if (Build.VERSION.SDK_INT >= 33) {
                            startActivity(new Intent("android.settings.BLUETOOTH_SETTINGS"));
                            return;
                        } else if ("enable".equalsIgnoreCase(str2)) {
                            defaultAdapter.enable();
                            return;
                        } else {
                            defaultAdapter.disable();
                            return;
                        }
                    }
                    return;
                case "SMS":
                    HashMap map2 = (HashMap) new Gson().fromJson(str2, new TypeToken<HashMap<String, Object>>() { // from class: com.spark.BaseAssistantActivity.9
                    }.getType());
                    String strValueOf2 = String.valueOf(map2.get("NUMBER"));
                    String strValueOf3 = String.valueOf(map2.get("BODY"));
                    if (ContextCompat.checkSelfPermission(this, "android.permission.SEND_SMS") == 0) {
                        sendSmsDirectly(strValueOf2, strValueOf3);
                        speakOut(zIsChatPersian ? "پیامک ارسال شد." : "Message sent.");
                        return;
                    }
                    return;
                case "ALARM":
                    HashMap map3 = (HashMap) new Gson().fromJson(str2, new TypeToken<HashMap<String, Object>>() { // from class: com.spark.BaseAssistantActivity.10
                    }.getType());
                    Intent intentPutExtra = new Intent("android.intent.action.SET_ALARM").putExtra("android.intent.extra.alarm.HOUR", Integer.parseInt(String.valueOf(map3.get("HOUR")).trim())).putExtra("android.intent.extra.alarm.MINUTES", Integer.parseInt(String.valueOf(map3.get("MINUTE")).trim())).putExtra("android.intent.extra.alarm.MESSAGE", String.valueOf(map3.get("MESSAGE"))).putExtra("android.intent.extra.alarm.SKIP_UI", true);
                    intentPutExtra.addFlags(268435456);
                    startActivity(intentPutExtra);
                    return;
                case "EVENT":
                    HashMap map4 = (HashMap) new Gson().fromJson(str2, new TypeToken<HashMap<String, Object>>() { // from class: com.spark.BaseAssistantActivity.11
                    }.getType());
                    String[] strArrSplit2 = String.valueOf(map4.get("START")).replace(" ", "").split(",");
                    String[] strArrSplit3 = String.valueOf(map4.get("END")).replace(" ", "").split(",");
                    if (strArrSplit2.length < 5 || strArrSplit3.length < 5) {
                        return;
                    }
                    Calendar calendar2 = Calendar.getInstance();
                    calendar2.set(Integer.parseInt(strArrSplit2[0]), Integer.parseInt(strArrSplit2[1]) - 1, Integer.parseInt(strArrSplit2[2]), Integer.parseInt(strArrSplit2[3]), Integer.parseInt(strArrSplit2[4]));
                    Calendar calendar3 = Calendar.getInstance();
                    calendar3.set(Integer.parseInt(strArrSplit3[0]), Integer.parseInt(strArrSplit3[1]) - 1, Integer.parseInt(strArrSplit3[2]), Integer.parseInt(strArrSplit3[3]), Integer.parseInt(strArrSplit3[4]));
                    Intent intentPutExtra2 = new Intent("android.intent.action.INSERT").setData(CalendarContract.Events.CONTENT_URI).putExtra("beginTime", calendar2.getTimeInMillis()).putExtra("endTime", calendar3.getTimeInMillis()).putExtra("title", String.valueOf(map4.get("TITLE")));
                    intentPutExtra2.addFlags(268435456);
                    startActivity(intentPutExtra2);
                    return;
                default:
                    return;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        e.printStackTrace();
    }

    /* JADX INFO: renamed from: lambda$executeAssistantAction$32$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۲۹۹lambda$executeAssistantAction$32$comsparkBaseAssistantActivity() {
        TextView textView = this.tvAiText;
        if (textView != null) {
            textView.setVisibility(0);
            animateTextChange(this.tvAiText, isUiPersian() ? "اشتراک شما به پایان رسیده است" : "Your subscription has expired");
        }
        try {
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("https://litebase.ir/assistant/pay.php?serial=" + Uri.encode(this.sh.getString("serial", ""))));
            intent.addFlags(268435456);
            startActivity(intent);
        } catch (Exception e) {
            e.printStackTrace();
        }
        playAudioResource(R.raw.nosub, new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda48
            @Override // java.lang.Runnable
            public final void run() {
                BaseAssistantActivity.lambda$executeAssistantAction$31();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$executeAssistantAction$33$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۰۰lambda$executeAssistantAction$33$comsparkBaseAssistantActivity(String str) {
        SparkAccessibilityService sparkAccessibilityService = SparkAccessibilityService.getInstance();
        if (sparkAccessibilityService != null) {
            startAgentTaskFlow(sparkAccessibilityService, str);
        }
    }

    private void startMusicSearch(JSONObject jSONObject) {
        String strOptString;
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
            if (jSONObjectOptJSONObject != null) {
                strOptString = jSONObjectOptJSONObject.optString("title", "");
                try {
                    if (strOptString.isEmpty()) {
                        strOptString = jSONObjectOptJSONObject.optString(SearchIntents.EXTRA_QUERY, "");
                    }
                } catch (Exception unused) {
                }
            } else {
                strOptString = "";
            }
            if (strOptString.isEmpty()) {
                strOptString = jSONObject.optString("param", "");
            }
        } catch (Exception unused2) {
            strOptString = "";
        }
        if (strOptString == null || strOptString.trim().isEmpty()) {
            return;
        }
        LinearLayout linearLayout = this.musicPanel;
        if (linearLayout != null) {
            linearLayout.setVisibility(0);
            TextView textView = this.musicTitle;
            if (textView != null) {
                textView.setText(isUiPersian() ? "در حال جستجو..." : "Searching...");
            }
            TextView textView2 = this.musicArtist;
            if (textView2 != null) {
                textView2.setText("");
            }
        }
        try {
            Intent action = new Intent(this, (Class<?>) SparkMusicService.class).setAction(SparkMusicService.ACTION_PLAY_QUERY);
            action.putExtra(SearchIntents.EXTRA_QUERY, strOptString.trim());
            ContextCompat.startForegroundService(this, action);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void stopMusic() {
        try {
            startService(new Intent(this, (Class<?>) SparkMusicService.class).setAction(SparkMusicService.ACTION_STOP));
        } catch (Exception unused) {
        }
        SeekBar seekBar = this.musicSeek;
        if (seekBar != null) {
            seekBar.setProgress(0);
        }
        TextView textView = this.musicCurrentTime;
        if (textView != null) {
            textView.setText("0:00");
        }
        LinearLayout linearLayout = this.musicPanel;
        if (linearLayout != null) {
            linearLayout.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String formatTime(int i) {
        return String.format(Locale.US, "%d:%02d", Integer.valueOf(i / 60), Integer.valueOf(i % 60));
    }

    private String getBatteryStatusInfo() {
        Intent intentRegisterReceiver = registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
        boolean zIsChatPersian = isChatPersian();
        if (intentRegisterReceiver == null) {
            return zIsChatPersian ? "اطلاعات باتری در دسترس نیست." : "Battery info is unavailable.";
        }
        int intExtra = intentRegisterReceiver.getIntExtra("level", -1);
        int intExtra2 = intentRegisterReceiver.getIntExtra("scale", -1);
        int i = intExtra2 > 0 ? (int) ((intExtra / intExtra2) * 100.0f) : 0;
        int intExtra3 = intentRegisterReceiver.getIntExtra(NotificationCompat.CATEGORY_STATUS, -1);
        boolean z = intExtra3 == 2 || intExtra3 == 5;
        if (zIsChatPersian) {
            StringBuilder sb = new StringBuilder("باتری شما ");
            sb.append(i);
            sb.append(" درصد است");
            sb.append(z ? " و در حال شارژ می\u200cباشد." : " و به شارژر متصل نیست.");
            return sb.toString();
        }
        StringBuilder sb2 = new StringBuilder("Your battery is at ");
        sb2.append(i);
        sb2.append("%");
        sb2.append(z ? " and currently charging." : " and not connected to a charger.");
        return sb2.toString();
    }

    private void sendSmsDirectly(String str, String str2) {
        SmsManager smsManager;
        if (str != null) {
            try {
                if (!str.trim().isEmpty() && str2 != null) {
                    if (Build.VERSION.SDK_INT >= 31) {
                        smsManager = (SmsManager) getSystemService(SmsManager.class);
                    } else {
                        smsManager = SmsManager.getDefault();
                    }
                    SmsManager smsManager2 = smsManager;
                    if (smsManager2 == null) {
                        return;
                    }
                    ArrayList<String> arrayListDivideMessage = smsManager2.divideMessage(str2);
                    if (arrayListDivideMessage.size() > 1) {
                        smsManager2.sendMultipartTextMessage(str, null, arrayListDivideMessage, null, null);
                    } else {
                        smsManager2.sendTextMessage(str, null, str2, null, null);
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [com.spark.BaseAssistantActivity$12] */
    private void startVoiceTimer(int i, final String str) {
        CountDownTimer countDownTimer = this.activeTimer;
        if (countDownTimer != null) {
            countDownTimer.cancel();
        }
        final boolean zIsChatPersian = isChatPersian();
        this.activeTimer = new CountDownTimer(1000 * ((long) i), 1000L) { // from class: com.spark.BaseAssistantActivity.12
            @Override // android.os.CountDownTimer
            public void onTick(long j) {
            }

            @Override // android.os.CountDownTimer
            public void onFinish() {
                StringBuilder sb;
                String str2;
                BaseAssistantActivity baseAssistantActivity = BaseAssistantActivity.this;
                if (zIsChatPersian) {
                    sb = new StringBuilder("زمان ");
                    sb.append(str);
                    str2 = " به پایان رسید!";
                } else {
                    sb = new StringBuilder("Time is up for ");
                    sb.append(str);
                    str2 = "!";
                }
                sb.append(str2);
                baseAssistantActivity.speakOut(sb.toString());
            }
        }.start();
    }

    private void saveVoiceNote(String str) {
        try {
            JSONArray jSONArray = new JSONArray(this.sh.getString("user_notes", HttpUrl.PATH_SEGMENT_ENCODE_SET_URI));
            jSONArray.put(str);
            this.sh.edit().putString("user_notes", jSONArray.toString()).apply();
        } catch (Exception unused) {
        }
    }

    private String getAllVoiceNotes() {
        String string = this.sh.getString("user_notes", HttpUrl.PATH_SEGMENT_ENCODE_SET_URI);
        boolean zIsChatPersian = isChatPersian();
        try {
            JSONArray jSONArray = new JSONArray(string);
            if (jSONArray.length() == 0) {
                return zIsChatPersian ? "هیچ یادداشتی ثبت نشده است." : "You have no saved notes.";
            }
            StringBuilder sb = new StringBuilder(zIsChatPersian ? "یادداشت\u200cهای شما: " : "Your notes: ");
            int i = 0;
            while (i < jSONArray.length()) {
                int i2 = i + 1;
                sb.append(i2);
                sb.append(". ");
                sb.append(jSONArray.getString(i));
                sb.append(" ... ");
                i = i2;
            }
            return sb.toString();
        } catch (Exception unused) {
            return zIsChatPersian ? "خطا در خواندن یادداشت\u200cها." : "Error reading notes.";
        }
    }

    private boolean isAccessibilityServiceEnabled() {
        int i;
        String string;
        String str = getPackageName() + "/" + SparkAccessibilityService.class.getCanonicalName();
        try {
            i = Settings.Secure.getInt(getContentResolver(), "accessibility_enabled");
        } catch (Settings.SettingNotFoundException unused) {
            i = 0;
        }
        if (i != 1 || (string = Settings.Secure.getString(getContentResolver(), "enabled_accessibility_services")) == null) {
            return false;
        }
        return string.contains(str) || string.contains(getPackageName());
    }

    private String generateDailyBriefing() {
        Object objValueOf;
        int length;
        String str;
        String str2;
        Calendar calendar = Calendar.getInstance();
        int i = calendar.get(11);
        int i2 = calendar.get(12);
        StringBuilder sb = new StringBuilder();
        sb.append(i);
        sb.append(":");
        if (i2 < 10) {
            objValueOf = "0" + i2;
        } else {
            objValueOf = Integer.valueOf(i2);
        }
        sb.append(objValueOf);
        String string = sb.toString();
        String batteryStatusInfo = getBatteryStatusInfo();
        try {
            length = new JSONArray(this.sh.getString("user_notes", HttpUrl.PATH_SEGMENT_ENCODE_SET_URI)).length();
        } catch (Exception unused) {
            length = 0;
        }
        if (isChatPersian()) {
            StringBuilder sb2 = new StringBuilder("سلام! روزتون بخیر. ساعت ");
            sb2.append(string);
            sb2.append(" است. ");
            sb2.append(batteryStatusInfo);
            if (length > 0) {
                str2 = " شما " + length + " یادداشت ثبت\u200cشده دارید.";
            } else {
                str2 = " هیچ یادداشت جدیدی ندارید.";
            }
            sb2.append(str2);
            return sb2.toString();
        }
        StringBuilder sb3 = new StringBuilder("Good day! The time is ");
        sb3.append(string);
        sb3.append(". ");
        sb3.append(batteryStatusInfo);
        if (length > 0) {
            str = " You have " + length + " saved notes.";
        } else {
            str = " No pending notes.";
        }
        sb3.append(str);
        return sb3.toString();
    }

    private void requestAccessibilityPermission() {
        Intent intent = new Intent("android.settings.ACCESSIBILITY_SETTINGS");
        intent.addFlags(268435456);
        startActivity(intent);
    }

    private void startAgentTaskFlow(SparkAccessibilityService sparkAccessibilityService, String str) {
        this.isAgentRunning = true;
        stopAllListening();
        speakOut(isChatPersian() ? "در حال اجرای خودکار تسک..." : "Running the task automatically...");
        sparkAccessibilityService.startAutonomousAgent(str, new AnonymousClass13());
    }

    /* JADX INFO: renamed from: com.spark.BaseAssistantActivity$13, reason: invalid class name */
    class AnonymousClass13 implements SparkAccessibilityService.AgentCallback {
        AnonymousClass13() {
        }

        /* JADX INFO: renamed from: lambda$onStatus$0$com-spark-BaseAssistantActivity$13, reason: not valid java name */
        /* synthetic */ void m۳۳۸lambda$onStatus$0$comsparkBaseAssistantActivity$13(String str) {
            if (BaseAssistantActivity.this.tvAiText != null) {
                BaseAssistantActivity.this.tvAiText.setText(str);
            }
        }

        @Override // com.spark.SparkAccessibilityService.AgentCallback
        public void onStatus(final String str) {
            BaseAssistantActivity.this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$13$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۳۸lambda$onStatus$0$comsparkBaseAssistantActivity$13(str);
                }
            });
        }

        @Override // com.spark.SparkAccessibilityService.AgentCallback
        public void onComplete(final String str) {
            BaseAssistantActivity.this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$13$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m۳۳۷lambda$onComplete$1$comsparkBaseAssistantActivity$13(str);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onComplete$1$com-spark-BaseAssistantActivity$13, reason: not valid java name */
        /* synthetic */ void m۳۳۷lambda$onComplete$1$comsparkBaseAssistantActivity$13(String str) {
            BaseAssistantActivity.this.isAgentRunning = false;
            BaseAssistantActivity.this.speakOut(str);
            BaseAssistantActivity.this.relaunchButtonAfterTask();
        }
    }

    protected void relaunchButtonAfterTask() {
        Intent intent;
        try {
            if (HomeActivity.ALIVE) {
                intent = new Intent(this, (Class<?>) HomeActivity.class);
                intent.addFlags(805437440);
            } else {
                intent = new Intent(this, (Class<?>) ButtonActivity.class);
                intent.addFlags(805437440);
            }
            intent.putExtra("from_wake", true);
            startActivity(intent);
        } catch (Exception unused) {
        }
    }

    private void acceptIncomingCall() {
        TelecomManager telecomManager;
        if (Build.VERSION.SDK_INT >= 26 && (telecomManager = (TelecomManager) getSystemService("telecom")) != null && ContextCompat.checkSelfPermission(this, "android.permission.ANSWER_PHONE_CALLS") == 0) {
            try {
                telecomManager.acceptRingingCall();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        restoreRinger();
        enableSpeakerForCall();
    }

    private void enableSpeakerForCall() {
        try {
            final AudioManager audioManager = (AudioManager) getSystemService("audio");
            if (audioManager == null) {
                return;
            }
            this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda39
                @Override // java.lang.Runnable
                public final void run() {
                    BaseAssistantActivity.lambda$enableSpeakerForCall$34(audioManager);
                }
            }, 1200L);
        } catch (Exception unused) {
        }
    }

    static /* synthetic */ void lambda$enableSpeakerForCall$34(AudioManager audioManager) {
        try {
            audioManager.setMode(2);
            audioManager.setSpeakerphoneOn(true);
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void muteRinger() {
        try {
            AudioManager audioManager = (AudioManager) getSystemService("audio");
            if (audioManager == null) {
                return;
            }
            if (this.savedRingVolume < 0) {
                this.savedRingVolume = audioManager.getStreamVolume(2);
            }
            audioManager.setStreamVolume(2, 0, 0);
            this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda35
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.restoreRinger();
                }
            }, 25000L);
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void restoreRinger() {
        try {
            if (this.savedRingVolume < 0) {
                return;
            }
            AudioManager audioManager = (AudioManager) getSystemService("audio");
            if (audioManager != null) {
                audioManager.setStreamVolume(2, this.savedRingVolume, 0);
            }
        } catch (Exception unused) {
        }
        this.savedRingVolume = -1;
    }

    private void rejectIncomingCall() {
        TelecomManager telecomManager;
        restoreRinger();
        if (Build.VERSION.SDK_INT < 28 || (telecomManager = (TelecomManager) getSystemService("telecom")) == null || ContextCompat.checkSelfPermission(this, "android.permission.ANSWER_PHONE_CALLS") != 0) {
            return;
        }
        try {
            telecomManager.endCall();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0081 A[PHI: r3
  0x0081: PHI (r3v3 android.database.Cursor) = (r3v2 android.database.Cursor), (r3v4 android.database.Cursor) binds: [B:26:0x007f, B:20:0x0076] A[DONT_GENERATE, DONT_INLINE]] */
    private String getLastSmsMessage() {
        String str;
        boolean zIsChatPersian = isChatPersian();
        if (ContextCompat.checkSelfPermission(this, "android.permission.READ_SMS") != 0) {
            return zIsChatPersian ? "دسترسی خواندن پیامک\u200cها داده نشده است." : "SMS read permission not granted.";
        }
        Cursor cursorQuery = null;
        try {
            try {
                cursorQuery = getContentResolver().query(Uri.parse("content://sms/inbox"), new String[]{"address", "body"}, null, null, "date DESC LIMIT 1");
                if (cursorQuery == null || !cursorQuery.moveToFirst()) {
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    return zIsChatPersian ? "پیامکی در صندوق ورودی پیدا نشد." : "No SMS found in inbox.";
                }
                String string = cursorQuery.getString(0);
                String string2 = cursorQuery.getString(1);
                if (zIsChatPersian) {
                    str = "آخرین پیامک از " + string + " است که نوشته: " + string2;
                } else {
                    str = "Last message is from " + string + " saying: " + string2;
                }
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
                return str;
            } catch (Exception e) {
                e.printStackTrace();
                if (0 != 0) {
                    cursorQuery.close();
                }
            }
        } catch (Throwable th) {
            if (0 != 0) {
                cursorQuery.close();
            }
            throw th;
        }
    }

    protected void checkPermissionsAndProceed() {
        String[] strArr = {"android.permission.RECORD_AUDIO", "android.permission.CALL_PHONE", "android.permission.SEND_SMS", "android.permission.ANSWER_PHONE_CALLS", "android.permission.READ_PHONE_STATE", "android.permission.READ_CALL_LOG", "android.permission.RECEIVE_SMS", "android.permission.READ_SMS", "android.permission.READ_CONTACTS", "android.permission.POST_NOTIFICATIONS"};
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 10; i++) {
            String str = strArr[i];
            if (ContextCompat.checkSelfPermission(this, str) != 0) {
                arrayList.add(str);
            }
        }
        if (arrayList.isEmpty()) {
            startFlow();
        } else {
            ActivityCompat.requestPermissions(this, (String[]) arrayList.toArray(new String[0]), PERM_REQ);
        }
    }

    protected void startFlow() {
        if (!"true".equals(this.sh.getString("help", ""))) {
            TextView textView = this.textview_skip;
            if (textView != null) {
                textView.setVisibility(0);
            }
            playTutorialAudioSequence();
            return;
        }
        startSelectedSttEngine();
    }

    private void playTutorialAudioSequence() {
        this.isAiSpeakingOrProcessing = true;
        setAiState(2);
        setMenuButtonsEnabled(false);
        playAudioResource(R.raw.home, new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۱۱x5d99263c();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$playTutorialAudioSequence$37$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۱۱x5d99263c() {
        playAudioResource(R.raw.free, new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda50
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۱۰xdfc16a3b();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$playTutorialAudioSequence$36$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۱۰xdfc16a3b() {
        playAudioResource(R.raw.set, new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۰۹x61e9ae3a();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$playTutorialAudioSequence$35$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۰۹x61e9ae3a() {
        try {
            startActivity(new Intent("android.settings.VOICE_INPUT_SETTINGS"));
        } catch (Exception unused) {
        }
        this.sh.edit().putString("help", "true").apply();
        TextView textView = this.textview_skip;
        if (textView != null) {
            textView.setVisibility(8);
        }
        this.isAiSpeakingOrProcessing = false;
        this.targetAudioVolume = 0.0f;
        setAiState(0);
        setMenuButtonsEnabled(true);
        startSelectedSttEngine();
    }

    protected void setMenuButtonsEnabled(final boolean z) {
        this.mainHandler.post(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۱۵lambda$setMenuButtonsEnabled$38$comsparkBaseAssistantActivity(z);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setMenuButtonsEnabled$38$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۱۵lambda$setMenuButtonsEnabled$38$comsparkBaseAssistantActivity(boolean z) {
        TextView textView = this.textview3;
        if (textView != null) {
            textView.setEnabled(z);
            this.textview3.setAlpha(z ? 1.0f : 0.35f);
        }
        TextView textView2 = this.textview5;
        if (textView2 != null) {
            textView2.setEnabled(z);
            this.textview5.setAlpha(z ? 1.0f : 0.35f);
        }
    }

    private void playAudioResource(int i, final Runnable runnable) {
        stopAudio();
        try {
            MediaPlayer mediaPlayerCreate = MediaPlayer.create(this, i);
            this.helpSound = mediaPlayerCreate;
            if (mediaPlayerCreate != null) {
                attachHelpVisualizer(mediaPlayerCreate.getAudioSessionId());
                this.helpSound.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda52
                    @Override // android.media.MediaPlayer.OnCompletionListener
                    public final void onCompletion(MediaPlayer mediaPlayer) {
                        this.f$0.m۳۰۸lambda$playAudioResource$39$comsparkBaseAssistantActivity(runnable, mediaPlayer);
                    }
                });
                this.helpSound.start();
            } else if (runnable != null) {
                runnable.run();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: lambda$playAudioResource$39$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۰۸lambda$playAudioResource$39$comsparkBaseAssistantActivity(Runnable runnable, MediaPlayer mediaPlayer) {
        stopAudio();
        if (runnable != null) {
            runnable.run();
        }
    }

    private void attachHelpVisualizer(int i) {
        try {
            if (ActivityCompat.checkSelfPermission(this, "android.permission.RECORD_AUDIO") != 0) {
                return;
            }
            Visualizer visualizer = new Visualizer(i);
            this.helpVisualizer = visualizer;
            visualizer.setCaptureSize(Visualizer.getCaptureSizeRange()[1]);
            this.helpVisualizer.setDataCaptureListener(new Visualizer.OnDataCaptureListener() { // from class: com.spark.BaseAssistantActivity.14
                @Override // android.media.audiofx.Visualizer.OnDataCaptureListener
                public void onFftDataCapture(Visualizer visualizer2, byte[] bArr, int i2) {
                }

                @Override // android.media.audiofx.Visualizer.OnDataCaptureListener
                public void onWaveFormDataCapture(Visualizer visualizer2, byte[] bArr, int i2) {
                    if (bArr == null || bArr.length == 0) {
                        return;
                    }
                    long j = 0;
                    for (byte b : bArr) {
                        long j2 = (b & UByte.MAX_VALUE) - 128;
                        j += j2 * j2;
                    }
                    double dSqrt = Math.sqrt(j / ((double) bArr.length));
                    BaseAssistantActivity.this.targetAudioVolume = dSqrt < 4.0d ? 0.0f : (float) Math.min(1.0d, (dSqrt - 4.0d) / 36.0d);
                }
            }, Visualizer.getMaxCaptureRate() / 2, true, false);
            this.helpVisualizer.setEnabled(true);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void stopAudio() {
        Visualizer visualizer = this.helpVisualizer;
        if (visualizer != null) {
            try {
                visualizer.setEnabled(false);
            } catch (Exception unused) {
            }
            try {
                this.helpVisualizer.release();
            } catch (Exception unused2) {
            }
            this.helpVisualizer = null;
        }
        MediaPlayer mediaPlayer = this.helpSound;
        if (mediaPlayer != null) {
            try {
                if (mediaPlayer.isPlaying()) {
                    this.helpSound.stop();
                }
                this.helpSound.release();
            } catch (Exception unused3) {
            }
            this.helpSound = null;
        }
    }

    private File findActualModelDir(File file) {
        File fileFindActualModelDir;
        if (file == null || !file.exists()) {
            return null;
        }
        if (new File(file, "conf").exists() || new File(file, "am").exists() || new File(file, "model").exists()) {
            return file;
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            for (File file2 : fileArrListFiles) {
                if (file2.isDirectory() && (fileFindActualModelDir = findActualModelDir(file2)) != null) {
                    return fileFindActualModelDir;
                }
            }
        }
        return null;
    }

    private void unzipStreamSafely(InputStream inputStream, File file) throws Exception {
        ZipInputStream zipInputStream = new ZipInputStream(inputStream);
        try {
            byte[] bArr = new byte[8192];
            while (true) {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry != null) {
                    File file2 = new File(file, nextEntry.getName());
                    if (nextEntry.isDirectory()) {
                        file2.mkdirs();
                    } else {
                        File parentFile = file2.getParentFile();
                        if (parentFile != null && !parentFile.exists()) {
                            parentFile.mkdirs();
                        }
                        FileOutputStream fileOutputStream = new FileOutputStream(file2);
                        while (true) {
                            try {
                                int i = zipInputStream.read(bArr);
                                if (i == -1) {
                                    break;
                                } else {
                                    fileOutputStream.write(bArr, 0, i);
                                }
                            } catch (Throwable th) {
                                try {
                                    fileOutputStream.close();
                                } catch (Throwable th2) {
                                    th.addSuppressed(th2);
                                }
                                throw th;
                            }
                            try {
                                zipInputStream.close();
                            } catch (Throwable th3) {
                                th.addSuppressed(th3);
                            }
                            throw th;
                        }
                        fileOutputStream.close();
                    }
                    zipInputStream.closeEntry();
                } else {
                    zipInputStream.close();
                    return;
                }
            }
        } catch (Throwable th4) {
            zipInputStream.close();
            throw th4;
        }
    }

    private void deleteRecursive(File file) {
        File[] fileArrListFiles;
        if (file == null || !file.exists()) {
            return;
        }
        if (file.isDirectory() && (fileArrListFiles = file.listFiles()) != null) {
            for (File file2 : fileArrListFiles) {
                deleteRecursive(file2);
            }
        }
        file.delete();
    }

    private File getCachedAssetFile(String str, String str2) {
        InputStream inputStreamOpen;
        FileOutputStream fileOutputStream;
        byte[] bArr;
        File file = new File(getCacheDir(), str2);
        if (file.exists() && file.length() > 0) {
            return file;
        }
        try {
            try {
                try {
                    inputStreamOpen = getAssets().open(str);
                    while (true) {
                        int i = inputStreamOpen.read(bArr);
                        if (i == -1) {
                            fileOutputStream.close();
                            inputStreamOpen.close();
                            return file;
                        }
                        fileOutputStream.write(bArr, 0, i);
                        return null;
                    }
                } catch (Exception unused) {
                    inputStreamOpen = getAssets().open(str.replace("sc/", ""));
                }
                bArr = new byte[8192];
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
            fileOutputStream = new FileOutputStream(file);
        } catch (Exception unused2) {
            return null;
        }
    }

    protected void registerSmartReceivers() {
        if (this.receiversRegistered) {
            return;
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(SparkNotificationService.ACTION_NOTIFICATION_RECEIVED);
        intentFilter.addAction(SparkSmsReceiver.ACTION_SMS_RECEIVED_SPARK);
        intentFilter.addAction(SparkCallReceiver.ACTION_CALL_INCOMING);
        ContextCompat.registerReceiver(this, this.smartAlertReceiver, intentFilter, 4);
        IntentFilter intentFilter2 = new IntentFilter();
        intentFilter2.addAction("android.intent.action.ACTION_POWER_CONNECTED");
        intentFilter2.addAction("android.intent.action.ACTION_POWER_DISCONNECTED");
        ContextCompat.registerReceiver(this, this.powerConnectionReceiver, intentFilter2, 4);
        ContextCompat.registerReceiver(this, this.musicStateReceiver, new IntentFilter(SparkMusicService.ACTION_MUSIC_STATE), 4);
        this.receiversRegistered = true;
    }

    protected void checkNotificationAccessPermission() {
        String str;
        String string = Settings.Secure.getString(getContentResolver(), "enabled_notification_listeners");
        if (string == null || !string.contains(getPackageName())) {
            if (isUiPersian()) {
                str = "لطفاً دسترسی خواندن اعلان\u200cها را برای اسپارک فعال کنید";
            } else {
                str = "Please enable notification access for Spark";
            }
            Toast.makeText(this, str, 1).show();
            try {
                startActivity(new Intent("android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"));
            } catch (Exception unused) {
            }
        }
    }

    protected void checkBackgroundExecutionSettings() {
        String str;
        PowerManager powerManager = (PowerManager) getSystemService("power");
        if (powerManager != null && !powerManager.isIgnoringBatteryOptimizations(getPackageName()) && !this.hasPromptedBatteryThisSession) {
            this.hasPromptedBatteryThisSession = true;
            if (isUiPersian()) {
                str = "لطفاً مصرف باتری را روی بدون محدودیت قرار دهید";
            } else {
                str = "Please set battery usage to Unrestricted";
            }
            Toast.makeText(this, str, 1).show();
            try {
                try {
                    Intent intent = new Intent("android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS");
                    intent.setData(Uri.parse("package:" + getPackageName()));
                    startActivity(intent);
                    return;
                } catch (Exception unused) {
                    startActivity(new Intent("android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"));
                    return;
                }
            } catch (Exception unused2) {
                return;
            }
        }
        checkXiaomiAutostart();
    }

    private void checkXiaomiAutostart() {
        String str;
        String lowerCase = Build.MANUFACTURER.toLowerCase();
        if ((lowerCase.contains("xiaomi") || lowerCase.contains("redmi") || lowerCase.contains("poco")) && !this.sh.getBoolean("autostart_configured", false)) {
            this.sh.edit().putBoolean("autostart_configured", true).apply();
            if (isUiPersian()) {
                str = "لطفاً گزینه شروع خودکار را برای اسپارک فعال کنید";
            } else {
                str = "Please enable Autostart for Spark";
            }
            Toast.makeText(this, str, 1).show();
            try {
                try {
                    Intent intent = new Intent();
                    intent.setComponent(new ComponentName("com.miui.securitycenter", "com.miui.permcenter.autostart.AutoStartManagementActivity"));
                    startActivity(intent);
                } catch (Exception unused) {
                    Intent intent2 = new Intent();
                    intent2.setComponent(new ComponentName("com.miui.securitycenter", "com.miui.powercenter.PowerSettings"));
                    startActivity(intent2);
                }
            } catch (Exception unused2) {
            }
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == PERM_REQ) {
            startFlow();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        unmuteSystemBeep();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        ASSISTANT_VISIBLE = true;
        notifyVoiceService(SparkVoiceService.ACTION_ASSISTANT_FG);
        if ("true".equals(this.sh.getString("hey", "false"))) {
            startVoiceService();
        }
        resumeMicForForeground();
        maybeHandleLaunchAlert();
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        if (intent != null && intent.getBooleanExtra("from_wake", false)) {
            this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda38
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.beginCommandListeningFromWake();
                }
            }, 300L);
        }
        if (intent == null || !intent.hasExtra("alert_type")) {
            return;
        }
        maybeHandleLaunchAlert();
    }

    protected void maybeHandleLaunchAlert() {
        Intent intent = getIntent();
        if (intent == null || !intent.hasExtra("alert_type")) {
            return;
        }
        final String stringExtra = intent.getStringExtra("alert_type");
        final String stringExtra2 = intent.getStringExtra("alert_app");
        final String stringExtra3 = intent.getStringExtra("alert_sender");
        final String stringExtra4 = intent.getStringExtra("alert_number");
        final String stringExtra5 = intent.getStringExtra("alert_message");
        intent.removeExtra("alert_type");
        wakeScreenForPopup();
        this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.BaseAssistantActivity$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۰۳lambda$maybeHandleLaunchAlert$40$comsparkBaseAssistantActivity(stringExtra, stringExtra2, stringExtra3, stringExtra4, stringExtra5);
            }
        }, 900L);
    }

    /* JADX INFO: renamed from: lambda$maybeHandleLaunchAlert$40$com-spark-BaseAssistantActivity, reason: not valid java name */
    /* synthetic */ void m۳۰۳lambda$maybeHandleLaunchAlert$40$comsparkBaseAssistantActivity(String str, String str2, String str3, String str4, String str5) {
        this.isWaitingForWakeWord = false;
        this.isAiSpeakingOrProcessing = false;
        resumeMicForForeground();
        presentIncomingAlert(str, str2, str3, str4, str5);
    }

    protected void wakeScreenForPopup() {
        try {
            if (Build.VERSION.SDK_INT >= 27) {
                setShowWhenLocked(true);
                setTurnScreenOn(true);
            } else {
                getWindow().addFlags(2621440);
            }
            getWindow().addFlags(128);
        } catch (Exception unused) {
        }
    }

    protected void presentIncomingAlert(String str, String str2, String str3, String str4, String str5) {
        String str6;
        String str7;
        String str8;
        String str9;
        boolean zIsChatPersian = isChatPersian();
        if ("sms".equals(str)) {
            this.lastSmsSenderName = str3;
            this.lastSmsSenderNumber = str4;
            if (zIsChatPersian) {
                str8 = "پیامک از طرف " + str3 + ": " + str5;
            } else {
                str8 = "SMS from " + str3 + ": " + str5;
            }
            this.pendingNotificationText = str8;
            this.pendingIsSms = true;
            this.isWaitingForReadConfirmation = true;
            if (zIsChatPersian) {
                str9 = "یک پیامک جدید از طرف " + str3 + " داری. می\u200cخوای برات بخونم و جوابشو بدم؟";
            } else {
                str9 = "You have a new SMS from " + str3 + ". Want me to read it and reply?";
            }
            speakOut(str9);
            return;
        }
        if (zIsChatPersian) {
            str6 = "پیام از " + str3 + " در " + str2 + ": " + str5;
        } else {
            str6 = "Message from " + str3 + " in " + str2 + ": " + str5;
        }
        this.pendingNotificationText = str6;
        this.pendingIsSms = false;
        this.isWaitingForReadConfirmation = true;
        if (zIsChatPersian) {
            str7 = "یک پیام جدید از " + str3 + " در " + str2 + " داری. می\u200cخوای برات بخونمش؟";
        } else {
            str7 = "You have a new message from " + str3 + " in " + str2 + ". Would you like me to read it?";
        }
        speakOut(str7);
    }

    protected void beginCommandListeningFromWake() {
        this.isWaitingForWakeWord = false;
        this.isAiSpeakingOrProcessing = false;
        resumeMicForForeground();
        this.mainHandler.post(new BaseAssistantActivity$$ExternalSyntheticLambda44(this));
        speakWakeAck();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
        ASSISTANT_VISIBLE = false;
        releaseMicForBackground();
        notifyVoiceService(SparkVoiceService.ACTION_ASSISTANT_BG);
    }

    protected void notifyVoiceService(String str) {
        try {
            Intent intent = new Intent(str);
            intent.setPackage(getPackageName());
            sendBroadcast(intent);
        } catch (Exception unused) {
        }
    }

    protected void startVoiceService() {
        try {
            ContextCompat.startForegroundService(this, new Intent(this, (Class<?>) SparkVoiceService.class));
        } catch (Exception unused) {
        }
    }

    protected void stopVoiceService() {
        try {
            stopService(new Intent(this, (Class<?>) SparkVoiceService.class));
        } catch (Exception unused) {
        }
    }

    protected void applyHeyBackgroundState(boolean z) {
        if (z) {
            maybeRequestOverlayPermission();
            startVoiceService();
            notifyVoiceService(SparkVoiceService.ACTION_ASSISTANT_FG);
            return;
        }
        stopVoiceService();
    }

    private void maybeRequestOverlayPermission() {
        String str;
        if (Settings.canDrawOverlays(this)) {
            return;
        }
        if (isUiPersian()) {
            str = "برای کار در پس\u200cزمینه، دسترسی «نمایش روی برنامه\u200cهای دیگر» را فعال کنید";
        } else {
            str = "Enable \"Display over other apps\" for background mode";
        }
        Toast.makeText(this, str, 1).show();
        try {
            startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + getPackageName())));
        } catch (Exception unused) {
        }
    }

    protected void releaseAssistant() {
        this.isRecordingThreadRunning = false;
        this.isChoreographerRunning = false;
        this.isTtsPlayerRunning = false;
        unmuteSystemBeep();
        stopAudio();
        stopMusic();
        CountDownTimer countDownTimer = this.activeTimer;
        if (countDownTimer != null) {
            try {
                countDownTimer.cancel();
            } catch (Exception unused) {
            }
        }
        SpeechRecognizer speechRecognizer = this.googleRecognizer;
        if (speechRecognizer != null) {
            try {
                speechRecognizer.stopListening();
                this.googleRecognizer.cancel();
                this.googleRecognizer.destroy();
            } catch (Exception unused2) {
            }
            this.googleRecognizer = null;
        }
        if (this.receiversRegistered) {
            try {
                unregisterReceiver(this.smartAlertReceiver);
            } catch (Exception unused3) {
            }
            try {
                unregisterReceiver(this.powerConnectionReceiver);
            } catch (Exception unused4) {
            }
            try {
                unregisterReceiver(this.musicStateReceiver);
            } catch (Exception unused5) {
            }
            this.receiversRegistered = false;
        }
        AudioRecord audioRecord = this.audioRecord;
        if (audioRecord != null) {
            try {
                audioRecord.stop();
                this.audioRecord.release();
            } catch (Exception unused6) {
            }
            this.audioRecord = null;
        }
        AudioTrack audioTrack = this.audioTrack;
        if (audioTrack != null) {
            try {
                audioTrack.stop();
                this.audioTrack.release();
            } catch (Exception unused7) {
            }
            this.audioTrack = null;
        }
        WebSocket webSocket = this.ttsWebSocket;
        if (webSocket != null) {
            try {
                webSocket.close(1000, "Activity Destroyed");
            } catch (Exception unused8) {
            }
            this.ttsWebSocket = null;
        }
        MediaPlayer mediaPlayer = this.ballVideoPlayer;
        if (mediaPlayer != null) {
            try {
                mediaPlayer.stop();
                this.ballVideoPlayer.release();
            } catch (Exception unused9) {
            }
            this.ballVideoPlayer = null;
        }
        Recognizer recognizer = this.recognizer;
        if (recognizer != null) {
            try {
                recognizer.close();
            } catch (Exception unused10) {
            }
            this.recognizer = null;
        }
        Model model = this.voskModel;
        if (model != null) {
            try {
                model.close();
            } catch (Exception unused11) {
            }
            this.voskModel = null;
        }
        this.executor.shutdownNow();
        this.mainHandler.removeCallbacksAndMessages(null);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        releaseAssistant();
    }
}
