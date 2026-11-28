package com.spark;

import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Matrix;
import android.graphics.SurfaceTexture;
import android.graphics.drawable.GradientDrawable;
import android.media.MediaPlayer;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.transition.AutoTransition;
import android.transition.TransitionManager;
import android.view.Choreographer;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.text.util.LocalePreferences;
import androidx.core.view.ViewCompat;
import androidx.exifinterface.media.ExifInterface;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class WelcomeActivity extends AppCompatActivity {
    private MediaPlayer backgroundMedia;
    private CheckBox checkboxTerms;
    private FrameLayout featuresContainer;
    private TextView featuresTitle;
    private LinearLayout layoutFeaturesA;
    private LinearLayout layoutFeaturesB;
    private LinearLayout layoutModelA;
    private LinearLayout layoutModelB;
    private LinearLayout layoutModelC;
    private LinearLayout layoutModelD;
    private LinearLayout linear4;
    private LinearLayout linearTerms;
    private ViewGroup rootContainer;
    private SharedPreferences sh;
    private Switch switchAutoAlert;
    private Switch switchBubble;
    private Switch switchCalls;
    private Switch switchCharger;
    private Switch switchNotif;
    private Switch switchSms;
    private TextView termsBody;
    private TextView termsTitle;
    private TextView textModelA;
    private TextView textModelB;
    private TextView textModelC;
    private TextView textModelD;
    private TextView text_stt_google;
    private TextView text_stt_vosk;
    private TextView text_voice_all;
    private TextView text_voice_owner;
    private TextView text_voice_reenroll;
    private TextView textview1;
    private TextView textview11;
    private TextView textview12;
    private TextView textview13;
    private TextView textview17;
    private TextView textview18;
    private TextView textview19;
    private TextView textview2;
    private TextView textview20;
    private TextView textview21;
    private TextView textview22;
    private TextView textview23;
    private TextView textview3;
    private TextView textview5;
    private TextView textview6;
    private TextView textview7;
    private TextView textview_model_title;
    private TextView textview_stt_title;
    private TextView textview_voice_title;
    private TextureView videoMain;
    private TextureView videoModelA;
    private TextureView videoModelB;
    private TextureView videoModelC;
    private TextureView videoModelD;
    private View viewFadeBottom;
    private View viewFadeTop;
    private String slide = "1";
    private boolean isAutoscrolling = false;
    private float scrollOffset = 0.0f;
    private float totalPanelHeight = 0.0f;
    private final List<MediaPlayer> videoPlayers = new ArrayList();
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final Choreographer.FrameCallback infiniteScrollFrameCallback = new Choreographer.FrameCallback() { // from class: com.spark.WelcomeActivity.1
        @Override // android.view.Choreographer.FrameCallback
        public void doFrame(long j) {
            if (!WelcomeActivity.this.isAutoscrolling || WelcomeActivity.this.totalPanelHeight <= 0.0f) {
                return;
            }
            WelcomeActivity.access$216(WelcomeActivity.this, 0.8f);
            if (WelcomeActivity.this.scrollOffset >= WelcomeActivity.this.totalPanelHeight) {
                WelcomeActivity welcomeActivity = WelcomeActivity.this;
                WelcomeActivity.access$224(welcomeActivity, welcomeActivity.totalPanelHeight);
            }
            WelcomeActivity.this.layoutFeaturesA.setTranslationY(-WelcomeActivity.this.scrollOffset);
            WelcomeActivity.this.layoutFeaturesB.setTranslationY(WelcomeActivity.this.totalPanelHeight - WelcomeActivity.this.scrollOffset);
            Choreographer.getInstance().postFrameCallback(this);
        }
    };

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
    }

    static /* synthetic */ float access$216(WelcomeActivity welcomeActivity, float f) {
        float f2 = welcomeActivity.scrollOffset + f;
        welcomeActivity.scrollOffset = f2;
        return f2;
    }

    static /* synthetic */ float access$224(WelcomeActivity welcomeActivity, float f) {
        float f2 = welcomeActivity.scrollOffset - f;
        welcomeActivity.scrollOffset = f2;
        return f2;
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.welcome);
        initViews();
        initData();
        setupFadeOverlays();
        setupMainVideo();
        setupModelVideos();
        handleIntentAndStart();
        ScrollHintHelper.attach((ScrollView) findViewById(R.id.welcomeScroll));
    }

    private void initViews() {
        this.rootContainer = (ViewGroup) findViewById(R.id.linear1);
        this.videoMain = (TextureView) findViewById(R.id.video_main);
        this.textview1 = (TextView) findViewById(R.id.textview1);
        this.textview2 = (TextView) findViewById(R.id.textview2);
        this.featuresContainer = (FrameLayout) findViewById(R.id.features_container);
        this.layoutFeaturesA = (LinearLayout) findViewById(R.id.layout_features_a);
        this.layoutFeaturesB = (LinearLayout) findViewById(R.id.layout_features_b);
        this.viewFadeTop = findViewById(R.id.view_fade_top);
        this.viewFadeBottom = findViewById(R.id.view_fade_bottom);
        this.textview_stt_title = (TextView) findViewById(R.id.textview_stt_title);
        this.text_stt_vosk = (TextView) findViewById(R.id.text_stt_vosk);
        this.text_stt_google = (TextView) findViewById(R.id.text_stt_google);
        this.textview_voice_title = (TextView) findViewById(R.id.textview_voice_title);
        this.text_voice_owner = (TextView) findViewById(R.id.text_voice_owner);
        this.text_voice_all = (TextView) findViewById(R.id.text_voice_all);
        this.text_voice_reenroll = (TextView) findViewById(R.id.text_voice_reenroll);
        this.linear4 = (LinearLayout) findViewById(R.id.linear4);
        this.linearTerms = (LinearLayout) findViewById(R.id.linear_terms);
        this.termsTitle = (TextView) findViewById(R.id.textview_terms_title);
        this.termsBody = (TextView) findViewById(R.id.textview_terms_body);
        this.checkboxTerms = (CheckBox) findViewById(R.id.checkbox_terms);
        this.featuresTitle = (TextView) findViewById(R.id.textview_features_title);
        this.switchCalls = (Switch) findViewById(R.id.switch_calls);
        this.switchSms = (Switch) findViewById(R.id.switch_sms);
        this.switchNotif = (Switch) findViewById(R.id.switch_notif);
        this.switchCharger = (Switch) findViewById(R.id.switch_charger);
        this.switchBubble = (Switch) findViewById(R.id.switch_bubble);
        this.switchAutoAlert = (Switch) findViewById(R.id.switch_auto_alert);
        this.textview3 = (TextView) findViewById(R.id.textview3);
        this.layoutModelA = (LinearLayout) findViewById(R.id.layout_model_a);
        this.layoutModelB = (LinearLayout) findViewById(R.id.layout_model_b);
        this.layoutModelC = (LinearLayout) findViewById(R.id.layout_model_c);
        this.layoutModelD = (LinearLayout) findViewById(R.id.layout_model_d);
        this.videoModelA = (TextureView) findViewById(R.id.video_model_a);
        this.videoModelB = (TextureView) findViewById(R.id.video_model_b);
        this.videoModelC = (TextureView) findViewById(R.id.video_model_c);
        this.videoModelD = (TextureView) findViewById(R.id.video_model_d);
        this.textModelA = (TextView) findViewById(R.id.text_model_a);
        this.textModelB = (TextView) findViewById(R.id.text_model_b);
        this.textModelC = (TextView) findViewById(R.id.text_model_c);
        this.textModelD = (TextView) findViewById(R.id.text_model_d);
        this.textview_model_title = (TextView) findViewById(R.id.textview_model_title);
        this.textview7 = (TextView) findViewById(R.id.textview7);
        this.textview5 = (TextView) findViewById(R.id.textview5);
        this.textview6 = (TextView) findViewById(R.id.textview6);
        this.textview11 = (TextView) findViewById(R.id.textview11);
        this.textview12 = (TextView) findViewById(R.id.textview12);
        this.textview13 = (TextView) findViewById(R.id.textview13);
        this.textview17 = (TextView) findViewById(R.id.textview17);
        this.textview18 = (TextView) findViewById(R.id.textview18);
        this.textview19 = (TextView) findViewById(R.id.textview19);
        this.textview23 = (TextView) findViewById(R.id.textview23);
        this.textview20 = (TextView) findViewById(R.id.textview20);
        this.textview21 = (TextView) findViewById(R.id.textview21);
        this.textview22 = (TextView) findViewById(R.id.textview22);
        setupClickListeners();
    }

    private void initData() {
        this.sh = getSharedPreferences("sh", 0);
        if (getWindow() != null) {
            getWindow().setStatusBarColor(ViewCompat.MEASURED_STATE_MASK);
            getWindow().setNavigationBarColor(ViewCompat.MEASURED_STATE_MASK);
        }
        applyPersianTextsIfNeeded();
    }

    private void setupFadeOverlays() {
        this.viewFadeTop.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{ViewCompat.MEASURED_STATE_MASK, 0}));
        this.viewFadeBottom.setBackground(new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{ViewCompat.MEASURED_STATE_MASK, 0}));
    }

    private List<String> getCapabilitiesList(boolean z) {
        ArrayList arrayList = new ArrayList();
        if (z) {
            arrayList.add("• اجرای خودکار کارها در اپ\u200cها (تلگرام، واتساپ، اینستاگرام و…)");
            arrayList.add("• برقراری تماس و پاسخ یا رد صوتی تماس\u200cهای ورودی");
            arrayList.add("• ارسال، خواندن و پاسخ صوتی به پیامک\u200cها");
            arrayList.add("• اعلام و خواندن اعلان\u200cهای همه\u200cی برنامه\u200cها");
            arrayList.add("• باز کردن سریع هر برنامه و بازی نصب\u200cشده");
            arrayList.add("• پخش آنلاین موسیقی از ساندکلاد با پلیر اختصاصی");
            arrayList.add("• آب\u200cوهوای زنده و پیش\u200cبینی روزهای آینده");
            arrayList.add("• نرخ لحظه\u200cای دلار، یورو، طلا، سکه و رمزارزها");
            arrayList.add("• جستجوی هوشمند در گوگل و پاسخ به سوال\u200cها");
            arrayList.add("• تنظیم آلارم و تایمر معکوس صوتی");
            arrayList.add("• ثبت رویداد، جلسه و قرار در تقویم");
            arrayList.add("• یادآورِ زمان\u200cدار که بعداً خودش نوتیف می\u200cزند");
            arrayList.add("• کنترل چراغ\u200cقوه، وای\u200cفای و بلوتوث");
            arrayList.add("• بررسی شارژ باتری و اعلام اتصال و قطع شارژر");
            arrayList.add("• کنترل بلندی صدا و روشنایی صفحه");
            arrayList.add("• ذخیره و خواندن یادداشت\u200cهای صوتی");
            arrayList.add("• گزارش صبحگاهی (ساعت، باتری و یادداشت\u200cها)");
            arrayList.add("• اعلام ساعت، تاریخ و روز هفته (شمسی و میلادی)");
            arrayList.add("• گفتگوی طبیعی، ترجمه و نوشتن متن");
            arrayList.add("• تحلیل و توضیح تصاویر");
            arrayList.add("• تشخیص «هی اسپارک» و کار در پس\u200cزمینه حتی با صفحه خاموش");
            arrayList.add("• فعال\u200cسازی فقط با صدای صاحب گوشی");
            arrayList.add("• حافظه\u200cی هوشمند و صدا زدن شما با نام خودتان");
            arrayList.add("• پشتیبانی کامل دوزبانه (فارسی و انگلیسی)");
        } else {
            arrayList.add("• Autonomous in-app tasks (Telegram, WhatsApp, Instagram, …)");
            arrayList.add("• Place calls and answer or reject incoming calls by voice");
            arrayList.add("• Send, read, and voice-reply to text messages");
            arrayList.add("• Read incoming notifications from any app aloud");
            arrayList.add("• Fast launch for any installed app or game");
            arrayList.add("• Online music streaming via SoundCloud with a native player");
            arrayList.add("• Live weather and multi-day forecasts");
            arrayList.add("• Real-time USD, EUR, gold, coin, and crypto rates");
            arrayList.add("• Smart Google web search and Q&A");
            arrayList.add("• Set alarms and spoken countdown timers");
            arrayList.add("• Add events, meetings, and appointments to the calendar");
            arrayList.add("• Time-based reminders that notify you later");
            arrayList.add("• Toggle flashlight, Wi-Fi, and Bluetooth");
            arrayList.add("• Battery status and charger connect/disconnect alerts");
            arrayList.add("• Control media volume and screen brightness");
            arrayList.add("• Dictate, save, and recite voice notes");
            arrayList.add("• Daily morning briefing (time, battery, notes)");
            arrayList.add("• Announce time, date, and weekday");
            arrayList.add("• Natural conversation, translation, and writing");
            arrayList.add("• Image analysis and description");
            arrayList.add("• “Hey Spark” wake word, works in background even screen-off");
            arrayList.add("• Wake only to the owner's voice");
            arrayList.add("• Smart memory and greeting you by your name");
            arrayList.add("• Full bilingual support (Persian and English)");
        }
        return arrayList;
    }

    private void setupInfiniteAutoscroll() {
        stopAutoscroll();
        this.layoutFeaturesA.removeAllViews();
        this.layoutFeaturesB.removeAllViews();
        boolean zEquals = LocalePreferences.CalendarType.PERSIAN.equals(this.sh.getString("s_language", LocalePreferences.CalendarType.PERSIAN));
        for (String str : getCapabilitiesList(zEquals)) {
            this.layoutFeaturesA.addView(createFeatureTextView(str, zEquals));
            this.layoutFeaturesB.addView(createFeatureTextView(str, zEquals));
        }
        this.layoutFeaturesA.post(new Runnable() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۴۲۳lambda$setupInfiniteAutoscroll$0$comsparkWelcomeActivity();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setupInfiniteAutoscroll$0$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۲۳lambda$setupInfiniteAutoscroll$0$comsparkWelcomeActivity() {
        float height = this.layoutFeaturesA.getHeight();
        this.totalPanelHeight = height;
        if (height <= 0.0f) {
            return;
        }
        this.scrollOffset = 0.0f;
        this.layoutFeaturesA.setTranslationY(0.0f);
        this.layoutFeaturesB.setTranslationY(this.totalPanelHeight);
        this.isAutoscrolling = true;
        Choreographer.getInstance().postFrameCallback(this.infiniteScrollFrameCallback);
    }

    private TextView createFeatureTextView(String str, boolean z) {
        TextView textView = new TextView(this);
        textView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        textView.setText(str);
        textView.setTextColor(-3355444);
        textView.setTextSize(2, 12.0f);
        textView.setPadding(0, 7, 0, 7);
        textView.setSingleLine(false);
        textView.setEllipsize(null);
        textView.setGravity(z ? 5 : 3);
        return textView;
    }

    private void stopAutoscroll() {
        this.isAutoscrolling = false;
        Choreographer.getInstance().removeFrameCallback(this.infiniteScrollFrameCallback);
    }

    private void setSttEngine(String str) {
        this.sh.edit().putString("stt_engine", str).apply();
        highlightSttEngine(str);
    }

    private void setVoiceMode(String str) {
        this.sh.edit().putString("voice_mode", str).apply();
        highlightVoiceMode(str);
        if ("owner".equals(str) && OpenWakeWordDetector.loadProfile(this) == null) {
            startActivity(new Intent(this, (Class<?>) VoiceEnrollActivity.class));
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        TextView textView = this.text_voice_reenroll;
        if (textView != null) {
            textView.setVisibility(OpenWakeWordDetector.loadProfile(this) != null ? 0 : 8);
        }
    }

    private void highlightVoiceMode(String str) {
        boolean zEquals = "owner".equals(str);
        TextView textView = this.text_voice_owner;
        if (textView != null) {
            textView.setTextColor(zEquals ? -1 : -9079435);
        }
        TextView textView2 = this.text_voice_all;
        if (textView2 != null) {
            textView2.setTextColor(zEquals ? -9079435 : -1);
        }
    }

    private void highlightSttEngine(String str) {
        boolean zEquals = "vosk".equals(str);
        TextView textView = this.text_stt_vosk;
        if (textView != null) {
            textView.setTextColor(zEquals ? -1 : -9079435);
        }
        TextView textView2 = this.text_stt_google;
        if (textView2 != null) {
            textView2.setTextColor(zEquals ? -9079435 : -1);
        }
    }

    private void setupClickListeners() {
        this.layoutModelA.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۰۱lambda$setupClickListeners$1$comsparkWelcomeActivity(view);
            }
        });
        this.layoutModelB.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۱۲lambda$setupClickListeners$2$comsparkWelcomeActivity(view);
            }
        });
        this.layoutModelC.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۱۴lambda$setupClickListeners$3$comsparkWelcomeActivity(view);
            }
        });
        this.layoutModelD.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۱۵lambda$setupClickListeners$4$comsparkWelcomeActivity(view);
            }
        });
        this.text_stt_vosk.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۱۶lambda$setupClickListeners$5$comsparkWelcomeActivity(view);
            }
        });
        this.text_stt_google.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۱۷lambda$setupClickListeners$6$comsparkWelcomeActivity(view);
            }
        });
        TextView textView = this.text_voice_owner;
        if (textView != null) {
            textView.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۴۱۸lambda$setupClickListeners$7$comsparkWelcomeActivity(view);
                }
            });
        }
        TextView textView2 = this.text_voice_all;
        if (textView2 != null) {
            textView2.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۴۱۹lambda$setupClickListeners$8$comsparkWelcomeActivity(view);
                }
            });
        }
        TextView textView3 = this.text_voice_reenroll;
        if (textView3 != null) {
            textView3.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda10
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m۴۲۰lambda$setupClickListeners$9$comsparkWelcomeActivity(view);
                }
            });
        }
        this.textview3.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۰۲lambda$setupClickListeners$10$comsparkWelcomeActivity(view);
            }
        });
        this.textview5.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۰۳lambda$setupClickListeners$11$comsparkWelcomeActivity(view);
            }
        });
        this.textview6.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۰۴lambda$setupClickListeners$12$comsparkWelcomeActivity(view);
            }
        });
        this.textview12.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۰۵lambda$setupClickListeners$13$comsparkWelcomeActivity(view);
            }
        });
        this.textview13.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۰۶lambda$setupClickListeners$14$comsparkWelcomeActivity(view);
            }
        });
        this.textview18.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۰۷lambda$setupClickListeners$15$comsparkWelcomeActivity(view);
            }
        });
        this.textview19.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۰۸lambda$setupClickListeners$16$comsparkWelcomeActivity(view);
            }
        });
        this.textview23.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۰۹lambda$setupClickListeners$17$comsparkWelcomeActivity(view);
            }
        });
        this.textview20.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۱۰lambda$setupClickListeners$18$comsparkWelcomeActivity(view);
            }
        });
        this.textview21.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۱۱lambda$setupClickListeners$19$comsparkWelcomeActivity(view);
            }
        });
        this.textview22.setOnClickListener(new View.OnClickListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۴۱۳lambda$setupClickListeners$20$comsparkWelcomeActivity(view);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$1$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۰۱lambda$setupClickListeners$1$comsparkWelcomeActivity(View view) {
        selectModel("a");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$2$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۱۲lambda$setupClickListeners$2$comsparkWelcomeActivity(View view) {
        selectModel("b");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$3$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۱۴lambda$setupClickListeners$3$comsparkWelcomeActivity(View view) {
        selectModel("c");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$4$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۱۵lambda$setupClickListeners$4$comsparkWelcomeActivity(View view) {
        selectModel("d");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$5$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۱۶lambda$setupClickListeners$5$comsparkWelcomeActivity(View view) {
        setSttEngine("vosk");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$6$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۱۷lambda$setupClickListeners$6$comsparkWelcomeActivity(View view) {
        setSttEngine("google");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$7$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۱۸lambda$setupClickListeners$7$comsparkWelcomeActivity(View view) {
        setVoiceMode("owner");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$8$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۱۹lambda$setupClickListeners$8$comsparkWelcomeActivity(View view) {
        setVoiceMode("all");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$9$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۲۰lambda$setupClickListeners$9$comsparkWelcomeActivity(View view) {
        startActivity(new Intent(this, (Class<?>) VoiceEnrollActivity.class));
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$10$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۰۲lambda$setupClickListeners$10$comsparkWelcomeActivity(View view) {
        onNextClicked();
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$11$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۰۳lambda$setupClickListeners$11$comsparkWelcomeActivity(View view) {
        setAppLanguage("english");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$12$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۰۴lambda$setupClickListeners$12$comsparkWelcomeActivity(View view) {
        setAppLanguage(LocalePreferences.CalendarType.PERSIAN);
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$13$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۰۵lambda$setupClickListeners$13$comsparkWelcomeActivity(View view) {
        setChatLanguage("en-US");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$14$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۰۶lambda$setupClickListeners$14$comsparkWelcomeActivity(View view) {
        setChatLanguage("fa-IR");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$15$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۰۷lambda$setupClickListeners$15$comsparkWelcomeActivity(View view) {
        setVoice("alloy");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$16$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۰۸lambda$setupClickListeners$16$comsparkWelcomeActivity(View view) {
        setVoice("echo");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$17$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۰۹lambda$setupClickListeners$17$comsparkWelcomeActivity(View view) {
        setVoice("fable");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$18$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۱۰lambda$setupClickListeners$18$comsparkWelcomeActivity(View view) {
        setVoice("onyx");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$19$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۱۱lambda$setupClickListeners$19$comsparkWelcomeActivity(View view) {
        setVoice("nova");
    }

    /* JADX INFO: renamed from: lambda$setupClickListeners$20$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۱۳lambda$setupClickListeners$20$comsparkWelcomeActivity(View view) {
        setVoice("shimmer");
    }

    private void handleIntentAndStart() {
        restoreSavedSettings();
        if ("settings".equals(getIntent().getStringExtra("slide"))) {
            goToSlide4();
        } else {
            playBackgroundAudio(R.raw.welcome);
        }
    }

    private void restoreSavedSettings() {
        highlightSttEngine(this.sh.getString("stt_engine", "google"));
        highlightVoiceMode(this.sh.getString("voice_mode", "all"));
        TextView textView = this.text_voice_reenroll;
        if (textView != null) {
            textView.setVisibility(OpenWakeWordDetector.loadProfile(this) != null ? 0 : 8);
        }
        highlightAppLanguage(this.sh.getString("s_language", LocalePreferences.CalendarType.PERSIAN));
        highlightChatLanguage(this.sh.getString("c_language", "fa-IR"));
        selectModel(this.sh.getString("model", "a"));
        highlightVoice(this.sh.getString("voice", "alloy"));
        setupFeatureToggle(this.switchCalls, "feat_calls");
        setupFeatureToggle(this.switchSms, "feat_sms_read");
        setupFeatureToggle(this.switchNotif, "feat_notif_read");
        setupFeatureToggle(this.switchCharger, "feat_charger");
        setupFeatureToggle(this.switchBubble, "feat_bubble");
        setupFeatureToggleOff(this.switchAutoAlert, "feat_auto_alert");
    }

    private void setupFeatureToggleOff(Switch r3, final String str) {
        if (r3 == null) {
            return;
        }
        r3.setLayoutDirection(0);
        r3.setGravity(19);
        r3.setChecked("true".equals(this.sh.getString(str, "false")));
        r3.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda13
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                this.f$0.m۴۲۲lambda$setupFeatureToggleOff$21$comsparkWelcomeActivity(str, compoundButton, z);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setupFeatureToggleOff$21$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۲۲lambda$setupFeatureToggleOff$21$comsparkWelcomeActivity(String str, CompoundButton compoundButton, boolean z) {
        this.sh.edit().putString(str, z ? "true" : "false").apply();
    }

    private void setupFeatureToggle(Switch r3, final String str) {
        if (r3 == null) {
            return;
        }
        r3.setLayoutDirection(0);
        r3.setGravity(19);
        r3.setChecked(!"false".equals(this.sh.getString(str, "true")));
        r3.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.spark.WelcomeActivity$$ExternalSyntheticLambda14
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                this.f$0.m۴۲۱lambda$setupFeatureToggle$22$comsparkWelcomeActivity(str, compoundButton, z);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setupFeatureToggle$22$com-spark-WelcomeActivity, reason: not valid java name */
    /* synthetic */ void m۴۲۱lambda$setupFeatureToggle$22$comsparkWelcomeActivity(String str, CompoundButton compoundButton, boolean z) {
        this.sh.edit().putString(str, z ? "true" : "false").apply();
    }

    private void setAppLanguage(String str) {
        this.sh.edit().putString("s_language", str).apply();
        highlightAppLanguage(str);
    }

    private void highlightAppLanguage(String str) {
        boolean zEquals = "english".equals(str);
        this.textview5.setTextColor(zEquals ? -1 : -9079435);
        this.textview6.setTextColor(zEquals ? -9079435 : -1);
    }

    private void setChatLanguage(String str) {
        this.sh.edit().putString("c_language", str).apply();
        highlightChatLanguage(str);
    }

    private void highlightChatLanguage(String str) {
        boolean zEquals = "en-US".equals(str);
        this.textview12.setTextColor(zEquals ? -1 : -9079435);
        this.textview13.setTextColor(zEquals ? -9079435 : -1);
    }

    private void setVoice(String str) {
        this.sh.edit().putString("voice", str).apply();
        highlightVoice(str);
    }

    private void highlightVoice(String str) {
        this.textview18.setTextColor(-9079435);
        this.textview19.setTextColor(-9079435);
        this.textview23.setTextColor(-9079435);
        this.textview20.setTextColor(-9079435);
        this.textview21.setTextColor(-9079435);
        this.textview22.setTextColor(-9079435);
        str.hashCode();
        switch (str) {
            case "echo":
                this.textview19.setTextColor(-1);
                break;
            case "nova":
                this.textview21.setTextColor(-1);
                break;
            case "onyx":
                this.textview20.setTextColor(-1);
                break;
            case "alloy":
                this.textview18.setTextColor(-1);
                break;
            case "fable":
                this.textview23.setTextColor(-1);
                break;
            case "shimmer":
                this.textview22.setTextColor(-1);
                break;
        }
    }

    private void setupMainVideo() {
        bindLooperVideoToTextureView(this.videoMain, getCachedAssetFile("sc/st", "video_st.mp4"));
    }

    private void setupModelVideos() {
        bindLooperVideoToTextureView(this.videoModelA, getCachedAssetFile("sc/a", "video_a.mp4"));
        bindLooperVideoToTextureView(this.videoModelB, getCachedAssetFile("sc/b", "video_b.mp4"));
        bindLooperVideoToTextureView(this.videoModelC, getCachedAssetFile("sc/c", "video_c.mp4"));
        bindLooperVideoToTextureView(this.videoModelD, getCachedAssetFile("sc/d", "video_d.mp4"));
    }

    private void bindLooperVideoToTextureView(TextureView textureView, File file) {
        if (file == null || !file.exists()) {
            return;
        }
        textureView.setSurfaceTextureListener(new AnonymousClass2(file, textureView));
    }

    /* JADX INFO: renamed from: com.spark.WelcomeActivity$2, reason: invalid class name */
    class AnonymousClass2 implements TextureView.SurfaceTextureListener {
        final /* synthetic */ File val$file;
        final /* synthetic */ TextureView val$textureView;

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

        AnonymousClass2(File file, TextureView textureView) {
            this.val$file = file;
            this.val$textureView = textureView;
        }

        @Override // android.view.TextureView.SurfaceTextureListener
        public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
            try {
                Surface surface = new Surface(surfaceTexture);
                MediaPlayer mediaPlayer = new MediaPlayer();
                mediaPlayer.setDataSource(this.val$file.getAbsolutePath());
                mediaPlayer.setSurface(surface);
                mediaPlayer.setLooping(true);
                mediaPlayer.setVolume(0.0f, 0.0f);
                final TextureView textureView = this.val$textureView;
                mediaPlayer.setOnVideoSizeChangedListener(new MediaPlayer.OnVideoSizeChangedListener() { // from class: com.spark.WelcomeActivity$2$$ExternalSyntheticLambda0
                    @Override // android.media.MediaPlayer.OnVideoSizeChangedListener
                    public final void onVideoSizeChanged(MediaPlayer mediaPlayer2, int i3, int i4) {
                        this.f$0.m۴۲۴lambda$onSurfaceTextureAvailable$0$comsparkWelcomeActivity$2(textureView, mediaPlayer2, i3, i4);
                    }
                });
                mediaPlayer.setOnPreparedListener(new BaseAssistantActivity$3$$ExternalSyntheticLambda0());
                mediaPlayer.prepareAsync();
                synchronized (WelcomeActivity.this.videoPlayers) {
                    try {
                        WelcomeActivity.this.videoPlayers.add(mediaPlayer);
                    } catch (Throwable th) {
                        throw th;
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        /* JADX INFO: renamed from: lambda$onSurfaceTextureAvailable$0$com-spark-WelcomeActivity$2, reason: not valid java name */
        /* synthetic */ void m۴۲۴lambda$onSurfaceTextureAvailable$0$comsparkWelcomeActivity$2(TextureView textureView, MediaPlayer mediaPlayer, int i, int i2) {
            if (i <= 0 || i2 <= 0) {
                return;
            }
            WelcomeActivity.this.adjustTextureViewAspectRatio(textureView, i, i2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void adjustTextureViewAspectRatio(TextureView textureView, int i, int i2) {
        float f;
        int width = textureView.getWidth();
        int height = textureView.getHeight();
        if (width == 0 || height == 0 || i == 0 || i2 == 0) {
            return;
        }
        float f2 = width;
        float f3 = height;
        float f4 = f2 / f3;
        float f5 = i / i2;
        float f6 = 1.0f;
        if (f4 > f5) {
            float f7 = f5 / f4;
            f = 1.0f;
            f6 = f7;
        } else {
            f = f4 / f5;
        }
        Matrix matrix = new Matrix();
        matrix.setScale(f6, f, f2 / 2.0f, f3 / 2.0f);
        textureView.setTransform(matrix);
    }

    private File getCachedAssetFile(String str, String str2) {
        InputStream inputStreamOpen;
        File file = new File(getCacheDir(), str2);
        if (file.exists() && file.length() > 0) {
            return file;
        }
        try {
            try {
                inputStreamOpen = getAssets().open(str);
            } catch (Exception unused) {
                inputStreamOpen = getAssets().open(str.replace("sc/", ""));
            }
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                byte[] bArr = new byte[8192];
                while (true) {
                    int i = inputStreamOpen.read(bArr);
                    if (i != -1) {
                        fileOutputStream.write(bArr, 0, i);
                    } else {
                        fileOutputStream.flush();
                        fileOutputStream.close();
                        inputStreamOpen.close();
                        return file;
                    }
                    return null;
                }
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Exception unused2) {
            return null;
        }
    }

    private void onNextClicked() {
        String str;
        boolean zEquals = LocalePreferences.CalendarType.PERSIAN.equals(this.sh.getString("s_language", ""));
        String str2 = this.slide;
        str2.hashCode();
        switch (str2) {
            case "1":
                this.slide = ExifInterface.GPS_MEASUREMENT_2D;
                animateTransition();
                this.featuresContainer.setVisibility(0);
                setupInfiniteAutoscroll();
                if (zEquals) {
                    this.textview1.setText("همیشه در کنار شما");
                    this.textview2.setText("اسپارک تنها یک ابزار نیست؛ بلکه دستیار هوشمند و همراه شما در تمامی کارهای روزمره است.");
                    break;
                } else {
                    this.textview1.setText("Always by your side");
                    this.textview2.setText("Spark is not just a tool; it is your autonomous companion in daily tasks.");
                    break;
                }
                break;
            case "2":
                this.slide = ExifInterface.GPS_MEASUREMENT_3D;
                animateTransition();
                stopAutoscroll();
                this.featuresContainer.setVisibility(8);
                if (zEquals) {
                    this.textview1.setText("هوشمند، سریع و قابل اعتماد");
                    this.textview2.setText("با بهره\u200cگیری از هوش مصنوعی نسل جدید، انجام کارهای گوشی و دریافت پاسخ\u200cها سریع\u200cتر و ساده\u200cتر از همیشه است.");
                    this.textview3.setText("تنظیمات اولیه");
                    break;
                } else {
                    this.textview1.setText("Intelligent and Reliable");
                    this.textview2.setText("Powered by advanced AI technology, handling device actions and finding answers is faster than ever.");
                    this.textview3.setText("Initial Settings");
                    break;
                }
                break;
            case "3":
                goToSlide4();
                break;
            case "4":
                if ("true".equals(this.sh.getString("terms_accepted", "false"))) {
                    finishOnboarding();
                    break;
                } else {
                    goToSlide5();
                    break;
                }
                break;
            case "5":
                CheckBox checkBox = this.checkboxTerms;
                if (checkBox == null || !checkBox.isChecked()) {
                    if (zEquals) {
                        str = "برای ادامه باید قوانین و مقررات را بپذیرید";
                    } else {
                        str = "You must accept the terms to continue";
                    }
                    Toast.makeText(this, str, 0).show();
                    break;
                } else {
                    this.sh.edit().putString("terms_accepted", "true").putLong("terms_accepted_at", System.currentTimeMillis()).putString("terms_version", "1").apply();
                    finishOnboarding();
                    break;
                }
                break;
        }
    }

    private void finishOnboarding() {
        this.sh.edit().putString("login", "true").apply();
        releaseAudio();
        startActivity(new Intent(this, (Class<?>) HomeActivity.class));
        finish();
    }

    private void goToSlide5() {
        this.slide = "5";
        stopAutoscroll();
        FrameLayout frameLayout = this.featuresContainer;
        if (frameLayout != null) {
            frameLayout.setVisibility(8);
        }
        animateTransition();
        this.linear4.setVisibility(8);
        this.linearTerms.setVisibility(0);
        boolean zEquals = LocalePreferences.CalendarType.PERSIAN.equals(this.sh.getString("s_language", ""));
        this.textview3.setText(zEquals ? "پذیرش و ادامه" : "Accept & Continue");
        applyTermsTexts(zEquals);
    }

    private void goToSlide4() {
        this.slide = "4";
        stopAutoscroll();
        FrameLayout frameLayout = this.featuresContainer;
        if (frameLayout != null) {
            frameLayout.setVisibility(8);
        }
        animateTransition();
        this.linear4.setVisibility(0);
        this.textview3.setText(LocalePreferences.CalendarType.PERSIAN.equals(this.sh.getString("s_language", "")) ? "شروع کنید" : "Get Started");
        playBackgroundAudio(R.raw.setting);
    }

    private void animateTransition() {
        AutoTransition autoTransition = new AutoTransition();
        autoTransition.setDuration(300L);
        TransitionManager.beginDelayedTransition(this.rootContainer, autoTransition);
    }

    private void selectModel(String str) {
        this.sh.edit().putString("model", str).apply();
        this.textModelA.setTextColor(-9079435);
        this.textModelB.setTextColor(-9079435);
        this.textModelC.setTextColor(-9079435);
        this.textModelD.setTextColor(-9079435);
        this.videoModelA.setAlpha(0.4f);
        this.videoModelB.setAlpha(0.4f);
        this.videoModelC.setAlpha(0.4f);
        this.videoModelD.setAlpha(0.4f);
        str.hashCode();
        switch (str) {
            case "a":
                this.textModelA.setTextColor(-2039584);
                this.videoModelA.setAlpha(1.0f);
                break;
            case "b":
                this.textModelB.setTextColor(-2039584);
                this.videoModelB.setAlpha(1.0f);
                break;
            case "c":
                this.textModelC.setTextColor(-2039584);
                this.videoModelC.setAlpha(1.0f);
                break;
            case "d":
                this.textModelD.setTextColor(-2039584);
                this.videoModelD.setAlpha(1.0f);
                break;
        }
    }

    private void applyPersianTextsIfNeeded() {
        if (LocalePreferences.CalendarType.PERSIAN.equals(this.sh.getString("s_language", LocalePreferences.CalendarType.PERSIAN))) {
            if ("1".equals(this.slide)) {
                this.textview1.setText("به اسپارک خوش آمدید");
                this.textview2.setText("به اسپارک خوش آمدید، دستیار صوتی قدرتمندی که برای ساده\u200cسازی زندگی شما طراحی شده است. با اسپارک، فقط صحبت کنید و او بقیه کارها را انجام می\u200cدهد.");
            }
            this.textview7.setText("زبان نرم\u200cافزار را انتخاب کنید");
            TextView textView = this.textview_stt_title;
            if (textView != null) {
                textView.setText("موتور تشخیص گفتار را انتخاب کنید");
            }
            TextView textView2 = this.text_stt_vosk;
            if (textView2 != null) {
                textView2.setText("وسک (آفلاین)");
            }
            TextView textView3 = this.text_stt_google;
            if (textView3 != null) {
                textView3.setText("گوگل (آنلاین)");
            }
            TextView textView4 = this.textview_voice_title;
            if (textView4 != null) {
                textView4.setText("فقط با صدای من بیدار شو");
            }
            TextView textView5 = this.text_voice_owner;
            if (textView5 != null) {
                textView5.setText("صدای من");
            }
            TextView textView6 = this.text_voice_all;
            if (textView6 != null) {
                textView6.setText("همه");
            }
            TextView textView7 = this.text_voice_reenroll;
            if (textView7 != null) {
                textView7.setText("ضبط دوباره\u200cی صدای من");
            }
            this.textview5.setText("انگلیسی");
            this.textview6.setText("فارسی");
            this.textview11.setText("زبان گفتگو را انتخاب کنید");
            this.textview12.setText("انگلیسی");
            this.textview13.setText("فارسی");
            this.textview_model_title.setText("مدل خود را انتخاب کنید");
            this.textModelA.setText("لوما");
            this.textModelB.setText("فلوکسا");
            this.textModelC.setText("سولا");
            this.textModelD.setText("ایرا");
            this.textview17.setText("سبک گفتگو را انتخاب کنید");
            this.textview18.setText("کودا");
            this.textview19.setText("نکسا");
            this.textview23.setText("ولورا");
            this.textview20.setText("استراتا");
            this.textview21.setText("اوریل");
            this.textview22.setText("زایرا");
            if (!"5".equals(this.slide)) {
                this.textview3.setText("4".equals(this.slide) ? "شروع کنید" : "بعدی");
            } else {
                this.textview3.setText("پذیرش و ادامه");
            }
            applyTermsTexts(true);
            applyFeatureTexts(true);
            return;
        }
        if ("1".equals(this.slide)) {
            this.textview1.setText("Welcome to Spark");
            this.textview2.setText("Welcome to Spark, the powerful voice assistant designed to simplify your life. With Spark, just speak, and it will handle the rest.");
        }
        this.textview7.setText("Choose the software language");
        TextView textView8 = this.textview_stt_title;
        if (textView8 != null) {
            textView8.setText("Choose voice recognition engine");
        }
        TextView textView9 = this.text_stt_vosk;
        if (textView9 != null) {
            textView9.setText("Vosk (Offline)");
        }
        TextView textView10 = this.text_stt_google;
        if (textView10 != null) {
            textView10.setText("Google (Online)");
        }
        TextView textView11 = this.textview_voice_title;
        if (textView11 != null) {
            textView11.setText("Wake only to my voice");
        }
        TextView textView12 = this.text_voice_owner;
        if (textView12 != null) {
            textView12.setText("My voice");
        }
        TextView textView13 = this.text_voice_all;
        if (textView13 != null) {
            textView13.setText("Everyone");
        }
        TextView textView14 = this.text_voice_reenroll;
        if (textView14 != null) {
            textView14.setText("Re-record my voice");
        }
        this.textview5.setText("English");
        this.textview6.setText("Persian");
        this.textview11.setText("Choose the conversation language");
        this.textview12.setText("English");
        this.textview13.setText("Persian");
        this.textview_model_title.setText("Choose Your Model");
        this.textModelA.setText("Luma");
        this.textModelB.setText("Fluxa");
        this.textModelC.setText("Sola");
        this.textModelD.setText("Aera");
        this.textview17.setText("Choose Your Conversation Style");
        this.textview18.setText("Coda");
        this.textview19.setText("Nexa");
        this.textview23.setText("Velora");
        this.textview20.setText("Strata");
        this.textview21.setText("Oriel");
        this.textview22.setText("Zyra");
        if (!"5".equals(this.slide)) {
            this.textview3.setText("4".equals(this.slide) ? "Get Started" : "Next");
        } else {
            this.textview3.setText("Accept & Continue");
        }
        applyTermsTexts(false);
        applyFeatureTexts(false);
    }

    private void applyFeatureTexts(boolean z) {
        TextView textView = this.featuresTitle;
        if (textView != null) {
            textView.setText(z ? "قابلیت\u200cها (روشن/خاموش)" : "Features (On/Off)");
        }
        Switch r0 = this.switchCalls;
        if (r0 != null) {
            r0.setText(z ? "مدیریت تماس\u200cهای ورودی" : "Handle incoming calls");
        }
        Switch r1 = this.switchSms;
        if (r1 != null) {
            r1.setText(z ? "خواندن پیامک\u200cهای دریافتی" : "Read incoming SMS");
        }
        Switch r2 = this.switchNotif;
        if (r2 != null) {
            r2.setText(z ? "خواندن اعلان\u200cها" : "Read notifications");
        }
        Switch r3 = this.switchCharger;
        if (r3 != null) {
            r3.setText(z ? "اعلام اتصال شارژر" : "Charger announcements");
        }
        Switch r4 = this.switchBubble;
        if (r4 != null) {
            r4.setText(z ? "دکمه\u200cی شناور" : "Floating button");
        }
        Switch r5 = this.switchAutoAlert;
        if (r5 != null) {
            r5.setText(z ? "باز شدن خودکار برای پیام\u200cهای جدید" : "Pop up for new messages");
        }
    }

    private void applyTermsTexts(boolean z) {
        TextView textView = this.termsTitle;
        if (textView == null || this.termsBody == null || this.checkboxTerms == null) {
            return;
        }
        if (z) {
            textView.setText("قوانین، مقررات و حریم خصوصی");
            this.checkboxTerms.setText("قوانین و مقررات و سیاست حریم خصوصی را خوانده\u200cام و می\u200cپذیرم");
            this.termsBody.setText("با استفاده از اسپارک، شما می\u200cپذیرید که این برنامه برای ارائه\u200cی خدمات دستیار صوتی به دسترسی\u200cهای زیر نیاز دارد و با فعال\u200cسازی آن\u200cها موافقت می\u200cکنید:\n\n• میکروفون: برای شنیدن فرمان\u200cهای صوتی و تشخیص کلمه\u200cی «هی اسپارک»، از جمله در پس\u200cزمینه.\n• مخاطبین: برای برقراری تماس یا ارسال پیام با نام افراد.\n• تلفن و گزارش تماس: برای تشخیص، پاسخ یا رد تماس\u200cهای ورودی با دستور صوتی.\n• پیامک (ارسال/دریافت/خواندن): برای ارسال، خواندن و پاسخ صوتی به پیامک\u200cها.\n• دسترسی به اعلان\u200cها: برای خواندن اعلان\u200cهای دریافتی در صورت درخواست شما.\n• سرویس دسترسی\u200cپذیری (Accessibility): فقط برای اجرای خودکار کارهایی که خودتان درخواست می\u200cکنید (مثل باز کردن اپ و تایپ).\n• نمایش روی برنامه\u200cهای دیگر و اجرای پس\u200cزمینه: برای دکمه\u200cی شناور و فعال بودن دستیار از هر صفحه.\n\nداده\u200cهای صوتی و متنی لازم برای پاسخ\u200cگویی به سرورهای سرویس ارسال و پردازش می\u200cشوند. اطلاعات شما فقط برای ارائه\u200cی همین خدمات استفاده می\u200cشود و بدون رضایت شما در اختیار اشخاص ثالث قرار نمی\u200cگیرد. استفاده از دستیار و همه\u200cی دسترسی\u200cها کاملاً اختیاری است و می\u200cتوانید هر زمان آن\u200cها را از تنظیمات گوشی غیرفعال کنید. مسئولیت استفاده از قابلیت\u200cهایی مانند تماس، پیامک و اجرای خودکار بر عهده\u200cی کاربر است.");
        } else {
            textView.setText("Terms, Conditions & Privacy");
            this.checkboxTerms.setText("I have read and accept the Terms and the Privacy Policy");
            this.termsBody.setText("By using Spark, you acknowledge and agree that the app requires the following permissions to provide its voice assistant features, and you consent to enabling them:\n\n• Microphone: to hear your voice commands and detect the “Hey Spark” wake word, including in the background.\n• Contacts: to call or message people by name.\n• Phone & Call Log: to detect, answer, or reject incoming calls by voice.\n• SMS (send/receive/read): to send, read, and voice-reply to text messages.\n• Notification access: to read incoming notifications when you ask.\n• Accessibility service: only to automate tasks you explicitly request (opening apps, typing).\n• Display over other apps & background execution: for the floating button and anywhere activation.\n\nVoice and text data needed to answer you are sent to and processed by the service servers. Your information is used only to provide these features and is not shared with third parties without your consent. Using the assistant and all permissions is entirely optional, and you can disable them anytime from your device settings. You are responsible for your use of features such as calling, messaging, and automation.");
        }
    }

    private void playBackgroundAudio(int i) {
        releaseAudio();
        try {
            MediaPlayer mediaPlayerCreate = MediaPlayer.create(getApplicationContext(), i);
            this.backgroundMedia = mediaPlayerCreate;
            if (mediaPlayerCreate != null) {
                mediaPlayerCreate.start();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void releaseAudio() {
        MediaPlayer mediaPlayer = this.backgroundMedia;
        if (mediaPlayer != null) {
            try {
                if (mediaPlayer.isPlaying()) {
                    this.backgroundMedia.stop();
                }
                this.backgroundMedia.release();
            } catch (Exception unused) {
            }
            this.backgroundMedia = null;
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        stopAutoscroll();
        releaseAudio();
        synchronized (this.videoPlayers) {
            for (MediaPlayer mediaPlayer : this.videoPlayers) {
                try {
                    mediaPlayer.stop();
                    mediaPlayer.release();
                } catch (Exception unused) {
                }
            }
            this.videoPlayers.clear();
        }
        this.mainHandler.removeCallbacksAndMessages(null);
    }
}
