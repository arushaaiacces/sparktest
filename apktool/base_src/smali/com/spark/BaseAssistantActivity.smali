.class public abstract Lcom/spark/BaseAssistantActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "BaseAssistantActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/spark/BaseAssistantActivity$SpeechItem;
    }
.end annotation


# static fields
.field public static volatile ASSISTANT_VISIBLE:Z = false

.field private static final BARGE_RMS_THRESHOLD:D = 1100.0

.field protected static final PERM_REQ:I = 0x1389

.field private static final SAMPLE_RATE:I = 0x3e80

.field protected static final STATE_LISTENING:I = 0x0

.field protected static final STATE_SPEAKING:I = 0x2

.field protected static final STATE_THINKING:I = 0x1

.field private static final WAKE_ACK_EN:[Ljava/lang/String;

.field private static final WAKE_ACK_FA:[Ljava/lang/String;

.field private static final WS_API_KEY:Ljava/lang/String; = "AIzaSyCXEyCPsGTKGbfEBQ5RkVUlAW3CLTY9d4U"


# instance fields
.field private activeTimer:Landroid/os/CountDownTimer;

.field private audioRecord:Landroid/media/AudioRecord;

.field private audioTrack:Landroid/media/AudioTrack;

.field protected ballContainer:Landroid/widget/FrameLayout;

.field private final ballPaint:Landroid/graphics/Paint;

.field private ballVideoPlayer:Landroid/media/MediaPlayer;

.field protected btnCloseMusic:Landroid/widget/TextView;

.field protected btnMusicNext:Landroid/widget/TextView;

.field protected btnMusicPlayPause:Landroid/widget/TextView;

.field protected btnMusicPrev:Landroid/widget/TextView;

.field protected volatile currentAiState:I

.field protected final executor:Ljava/util/concurrent/ExecutorService;

.field private expectedTtsEndTime:J

.field private final finishSpeakingRunnable:Ljava/lang/Runnable;

.field private volatile followUpActive:Z

.field private final followUpTimeoutRunnable:Ljava/lang/Runnable;

.field private googleRecognizer:Landroid/speech/SpeechRecognizer;

.field private googleSpeechIntent:Landroid/content/Intent;

.field private hasPromptedBatteryThisSession:Z

.field private helpSound:Landroid/media/MediaPlayer;

.field private helpVisualizer:Landroid/media/audiofx/Visualizer;

.field private final hueColorMatrix:Landroid/graphics/ColorMatrix;

.field private final hueMatrixValues:[F

.field protected volatile isAgentRunning:Z

.field protected volatile isAiSpeakingOrProcessing:Z

.field private isChoreographerRunning:Z

.field private volatile isGoogleListening:Z

.field protected isMenuVisible:Z

.field private isMutedForGoogle:Z

.field private volatile isRecordingThreadRunning:Z

.field private volatile isSpeakingItemActive:Z

.field private volatile isTtsPlayerRunning:Z

.field private isWaitingForCallDecision:Z

.field private isWaitingForReadConfirmation:Z

.field private isWaitingForReplyBody:Z

.field private isWaitingForReplyDecision:Z

.field protected volatile isWaitingForWakeWord:Z

.field private lastSmsSenderName:Ljava/lang/String;

.field private lastSmsSenderNumber:Ljava/lang/String;

.field protected layoutSettings:Landroid/view/View;

.field protected final mainHandler:Landroid/os/Handler;

.field private volatile micLockUntilTimestamp:J

.field protected musicArtist:Landroid/widget/TextView;

.field protected musicCover:Landroid/widget/ImageView;

.field protected musicCurrentTime:Landroid/widget/TextView;

.field protected musicPanel:Landroid/widget/LinearLayout;

.field protected musicSeek:Landroid/widget/SeekBar;

.field private musicSeeking:Z

.field private final musicStateReceiver:Landroid/content/BroadcastReceiver;

.field protected musicTitle:Landroid/widget/TextView;

.field protected musicTotalTime:Landroid/widget/TextView;

.field private okHttpClient:Lokhttp3/OkHttpClient;

.field private owwDetector:Lcom/spark/OpenWakeWordDetector;

.field private volatile owwReady:Z

.field private volatile pendingClose:Z

.field private pendingIsSms:Z

.field private pendingMyketReview:Z

.field private pendingNotificationText:Ljava/lang/String;

.field private final powerConnectionReceiver:Landroid/content/BroadcastReceiver;

.field private receiversRegistered:Z

.field private recognizer:Lorg/vosk/Recognizer;

.field protected rootLayout:Landroid/view/ViewGroup;

.field private savedRingVolume:I

.field protected sh:Landroid/content/SharedPreferences;

.field private final smartAlertReceiver:Landroid/content/BroadcastReceiver;

.field private smoothedVolume:F

.field private final speechQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/spark/BaseAssistantActivity$SpeechItem;",
            ">;"
        }
    .end annotation
.end field

.field protected statusIndicator:Landroid/widget/TextView;

.field private volatile sttEngineStarted:Z

.field protected volatile targetAudioVolume:F

.field protected textview10:Landroid/widget/TextView;

.field protected textview2:Landroid/widget/TextView;

.field protected textview3:Landroid/widget/TextView;

.field protected textview5:Landroid/widget/TextView;

.field protected textview8:Landroid/widget/TextView;

.field protected textview9:Landroid/widget/TextView;

.field protected textview_skip:Landroid/widget/TextView;

.field private final ttsChunkQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private ttsWebSocket:Lokhttp3/WebSocket;

.field protected tvAiText:Landroid/widget/TextView;

.field protected tvUserText:Landroid/widget/TextView;

.field protected videoBall:Landroid/view/TextureView;

.field private voskModel:Lorg/vosk/Model;


# direct methods
.method public static synthetic $r8$lambda$05noyhOHsBSzDtooONgTXUPGZzE(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->openMyketReview()V

    return-void
.end method

.method public static synthetic $r8$lambda$LVGHtzWo1N_L6EY43434GL40Mck(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->triggerBargeIn()V

    return-void
.end method

.method public static synthetic $r8$lambda$YGcULHZBUY6nnAMGt72vUfUzhXs(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->playNextSpeechItem()V

    return-void
.end method

.method public static synthetic $r8$lambda$aDVnWZBoBemOIwOIA_F-oLsqSKw(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->restoreRinger()V

    return-void
.end method

.method public static synthetic $r8$lambda$hBr0tzQy-BmOfGc9OOs9Q2Zll9g(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->onInAppWake()V

    return-void
.end method

.method public static synthetic $r8$lambda$nquRAncenuKHWPP3sXKAKy-BAUQ(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->ensureListeningIfIdle()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 245
    const-string v4, "\u06af\u0648\u0634 \u0645\u06cc\u200c\u062f\u0645"

    const-string v5, "\u062c\u0627\u0646\u0645\u060c \u0628\u06af\u0648"

    const-string v0, "\u062c\u0627\u0646\u0645\u061f"

    const-string v1, "\u0628\u0644\u0647\u061f"

    const-string v2, "\u0628\u0641\u0631\u0645\u0627\u06cc\u06cc\u062f"

    const-string v3, "\u062f\u0631 \u062e\u062f\u0645\u062a\u0645"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/spark/BaseAssistantActivity;->WAKE_ACK_FA:[Ljava/lang/String;

    .line 246
    const-string v0, "Go ahead"

    const-string v1, "Yeah?"

    const-string v2, "Yes?"

    const-string v3, "I\'m listening"

    const-string v4, "At your service"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/spark/BaseAssistantActivity;->WAKE_ACK_EN:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 82
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 91
    iput v0, p0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    .line 103
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->musicSeeking:Z

    .line 104
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isMenuVisible:Z

    .line 107
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    .line 108
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->executor:Ljava/util/concurrent/ExecutorService;

    .line 112
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isGoogleListening:Z

    .line 113
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isMutedForGoogle:Z

    .line 118
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->owwReady:Z

    .line 120
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isRecordingThreadRunning:Z

    .line 121
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->sttEngineStarted:Z

    const/4 v1, -0x1

    .line 122
    iput v1, p0, Lcom/spark/BaseAssistantActivity;->savedRingVolume:I

    .line 123
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    const/4 v1, 0x1

    .line 124
    iput-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 130
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->ttsChunkQueue:Ljava/util/concurrent/BlockingQueue;

    .line 131
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    const-wide/16 v1, 0x0

    .line 132
    iput-wide v1, p0, Lcom/spark/BaseAssistantActivity;->expectedTtsEndTime:J

    .line 133
    iput-wide v1, p0, Lcom/spark/BaseAssistantActivity;->micLockUntilTimestamp:J

    .line 135
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->followUpActive:Z

    .line 136
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->pendingClose:Z

    .line 138
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->speechQueue:Ljava/util/Queue;

    .line 139
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isSpeakingItemActive:Z

    const/4 v1, 0x0

    .line 141
    iput v1, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 142
    iput v1, p0, Lcom/spark/BaseAssistantActivity;->smoothedVolume:F

    .line 143
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isChoreographerRunning:Z

    .line 145
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->ballPaint:Landroid/graphics/Paint;

    const/16 v1, 0x14

    .line 146
    new-array v1, v1, [F

    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->hueMatrixValues:[F

    .line 147
    new-instance v1, Landroid/graphics/ColorMatrix;

    invoke-direct {v1}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->hueColorMatrix:Landroid/graphics/ColorMatrix;

    .line 152
    new-instance v1, Lcom/spark/BaseAssistantActivity$1;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$1;-><init>(Lcom/spark/BaseAssistantActivity;)V

    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->musicStateReceiver:Landroid/content/BroadcastReceiver;

    .line 166
    const-string v1, ""

    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->lastSmsSenderNumber:Ljava/lang/String;

    .line 167
    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->lastSmsSenderName:Ljava/lang/String;

    .line 168
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReplyDecision:Z

    .line 169
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReplyBody:Z

    .line 170
    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->pendingNotificationText:Ljava/lang/String;

    .line 171
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReadConfirmation:Z

    .line 172
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->pendingIsSms:Z

    .line 173
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForCallDecision:Z

    .line 174
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->pendingMyketReview:Z

    .line 176
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAgentRunning:Z

    .line 177
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->hasPromptedBatteryThisSession:Z

    .line 178
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->receiversRegistered:Z

    .line 690
    new-instance v0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda22;-><init>(Lcom/spark/BaseAssistantActivity;)V

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->finishSpeakingRunnable:Ljava/lang/Runnable;

    .line 701
    new-instance v0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda23;-><init>(Lcom/spark/BaseAssistantActivity;)V

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->followUpTimeoutRunnable:Ljava/lang/Runnable;

    .line 2037
    new-instance v0, Lcom/spark/BaseAssistantActivity$15;

    invoke-direct {v0, p0}, Lcom/spark/BaseAssistantActivity$15;-><init>(Lcom/spark/BaseAssistantActivity;)V

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->smartAlertReceiver:Landroid/content/BroadcastReceiver;

    .line 2062
    new-instance v0, Lcom/spark/BaseAssistantActivity$16;

    invoke-direct {v0, p0}, Lcom/spark/BaseAssistantActivity$16;-><init>(Lcom/spark/BaseAssistantActivity;)V

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->powerConnectionReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private acceptIncomingCall()V
    .locals 2

    .line 1766
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 1767
    const-string v0, "telecom"

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    if-eqz v0, :cond_0

    .line 1768
    const-string v1, "android.permission.ANSWER_PHONE_CALLS"

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    .line 1769
    :try_start_0
    invoke-static {v0}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/telecom/TelecomManager;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1772
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->restoreRinger()V

    .line 1773
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->enableSpeakerForCall()V

    return-void
.end method

.method static synthetic access$000(Lcom/spark/BaseAssistantActivity;Landroid/content/Intent;)V
    .locals 0

    .line 82
    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->updateMusicPanel(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$100(Lcom/spark/BaseAssistantActivity;I)Ljava/lang/String;
    .locals 0

    .line 82
    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->formatTime(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1002(Lcom/spark/BaseAssistantActivity;Z)Z
    .locals 0

    .line 82
    iput-boolean p1, p0, Lcom/spark/BaseAssistantActivity;->isGoogleListening:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->muteSystemBeep()V

    return-void
.end method

.method static synthetic access$1200(Lcom/spark/BaseAssistantActivity;J)V
    .locals 0

    .line 82
    invoke-direct {p0, p1, p2}, Lcom/spark/BaseAssistantActivity;->restartGoogleListeningDelayed(J)V

    return-void
.end method

.method static synthetic access$1300(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V
    .locals 0

    .line 82
    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->processSpokenText(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->unmuteSystemBeep()V

    return-void
.end method

.method static synthetic access$1500(Lcom/spark/BaseAssistantActivity;)Ljava/lang/Runnable;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/spark/BaseAssistantActivity;->finishSpeakingRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V
    .locals 0

    .line 82
    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->processAiResponse(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->muteRinger()V

    return-void
.end method

.method static synthetic access$1802(Lcom/spark/BaseAssistantActivity;Z)Z
    .locals 0

    .line 82
    iput-boolean p1, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForCallDecision:Z

    return p1
.end method

.method static synthetic access$202(Lcom/spark/BaseAssistantActivity;Z)Z
    .locals 0

    .line 82
    iput-boolean p1, p0, Lcom/spark/BaseAssistantActivity;->musicSeeking:Z

    return p1
.end method

.method static synthetic access$300(Lcom/spark/BaseAssistantActivity;)Landroid/media/MediaPlayer;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/spark/BaseAssistantActivity;->ballVideoPlayer:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$302(Lcom/spark/BaseAssistantActivity;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity;->ballVideoPlayer:Landroid/media/MediaPlayer;

    return-object p1
.end method

.method static synthetic access$400(Lcom/spark/BaseAssistantActivity;)Z
    .locals 0

    .line 82
    iget-boolean p0, p0, Lcom/spark/BaseAssistantActivity;->isChoreographerRunning:Z

    return p0
.end method

.method static synthetic access$500(Lcom/spark/BaseAssistantActivity;)F
    .locals 0

    .line 82
    iget p0, p0, Lcom/spark/BaseAssistantActivity;->smoothedVolume:F

    return p0
.end method

.method static synthetic access$516(Lcom/spark/BaseAssistantActivity;F)F
    .locals 1

    .line 82
    iget v0, p0, Lcom/spark/BaseAssistantActivity;->smoothedVolume:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/spark/BaseAssistantActivity;->smoothedVolume:F

    return v0
.end method

.method static synthetic access$600(Lcom/spark/BaseAssistantActivity;F)V
    .locals 0

    .line 82
    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->applyHueShift(F)V

    return-void
.end method

.method static synthetic access$700(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->resetHueShift()V

    return-void
.end method

.method static synthetic access$800(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 82
    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->mapVoice(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V
    .locals 0

    .line 82
    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->handleTtsSocketMessage(Ljava/lang/String;)V

    return-void
.end method

.method private applyHueShift(F)V
    .locals 11

    float-to-double v0, p1

    .line 455
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float p1, v0

    float-to-double v0, p1

    .line 456
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float p1, v2

    .line 457
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 460
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->hueMatrixValues:[F

    const v2, 0x3f4978d5    # 0.787f

    mul-float/2addr v2, p1

    const v3, 0x3e5a1cac    # 0.213f

    add-float/2addr v2, v3

    const v4, -0x41a5e354    # -0.213f

    mul-float v5, v0, v4

    add-float/2addr v2, v5

    const/4 v5, 0x0

    aput v2, v1, v5

    const v2, -0x40c8f5c3    # -0.715f

    mul-float v5, p1, v2

    const v6, 0x3f370a3d    # 0.715f

    add-float/2addr v5, v6

    mul-float/2addr v2, v0

    add-float/2addr v2, v5

    const/4 v7, 0x1

    .line 461
    aput v2, v1, v7

    const v2, -0x426c8b44    # -0.072f

    mul-float/2addr v2, p1

    const v7, 0x3d9374bc    # 0.072f

    add-float/2addr v2, v7

    const v8, 0x3f6d9168    # 0.928f

    mul-float v9, v0, v8

    add-float/2addr v9, v2

    const/4 v10, 0x2

    .line 462
    aput v9, v1, v10

    const/4 v9, 0x3

    const/4 v10, 0x0

    .line 463
    aput v10, v1, v9

    const/4 v9, 0x4

    .line 464
    aput v10, v1, v9

    mul-float/2addr v4, p1

    add-float/2addr v4, v3

    const v3, 0x3e126e98    # 0.143f

    mul-float/2addr v3, v0

    add-float/2addr v3, v4

    const/4 v9, 0x5

    .line 465
    aput v3, v1, v9

    const v3, 0x3e91eb86    # 0.28500003f

    mul-float/2addr v3, p1

    add-float/2addr v3, v6

    const v9, 0x3e0f5c29    # 0.14f

    mul-float/2addr v9, v0

    add-float/2addr v3, v9

    const/4 v9, 0x6

    .line 466
    aput v3, v1, v9

    const v3, -0x416f1aa0    # -0.283f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    const/4 v3, 0x7

    .line 467
    aput v2, v1, v3

    const/16 v2, 0x8

    .line 468
    aput v10, v1, v2

    const/16 v2, 0x9

    .line 469
    aput v10, v1, v2

    const v2, -0x40b6872b    # -0.787f

    mul-float/2addr v2, v0

    add-float/2addr v4, v2

    const/16 v2, 0xa

    .line 470
    aput v4, v1, v2

    mul-float/2addr v6, v0

    add-float/2addr v5, v6

    const/16 v2, 0xb

    .line 471
    aput v5, v1, v2

    mul-float/2addr v8, p1

    add-float/2addr v8, v7

    mul-float/2addr v0, p1

    add-float/2addr v8, v0

    const/16 p1, 0xc

    .line 472
    aput v8, v1, p1

    const/16 p1, 0xd

    .line 473
    aput v10, v1, p1

    const/16 p1, 0xe

    .line 474
    aput v10, v1, p1

    const/16 p1, 0xf

    .line 475
    aput v10, v1, p1

    const/16 p1, 0x10

    .line 476
    aput v10, v1, p1

    const/16 p1, 0x11

    .line 477
    aput v10, v1, p1

    const/16 p1, 0x12

    const/high16 v0, 0x3f800000    # 1.0f

    .line 478
    aput v0, v1, p1

    const/16 p1, 0x13

    .line 479
    aput v10, v1, p1

    .line 481
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->hueColorMatrix:Landroid/graphics/ColorMatrix;

    invoke-virtual {p1, v1}, Landroid/graphics/ColorMatrix;->set([F)V

    .line 482
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->ballPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->hueColorMatrix:Landroid/graphics/ColorMatrix;

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 483
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->videoBall:Landroid/view/TextureView;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ballPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->setLayerPaint(Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private attachHelpVisualizer(I)V
    .locals 4

    .line 1930
    :try_start_0
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1931
    :cond_0
    new-instance v0, Landroid/media/audiofx/Visualizer;

    invoke-direct {v0, p1}, Landroid/media/audiofx/Visualizer;-><init>(I)V

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->helpVisualizer:Landroid/media/audiofx/Visualizer;

    .line 1932
    invoke-static {}, Landroid/media/audiofx/Visualizer;->getCaptureSizeRange()[I

    move-result-object p1

    const/4 v1, 0x1

    aget p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Visualizer;->setCaptureSize(I)I

    .line 1933
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->helpVisualizer:Landroid/media/audiofx/Visualizer;

    new-instance v0, Lcom/spark/BaseAssistantActivity$14;

    invoke-direct {v0, p0}, Lcom/spark/BaseAssistantActivity$14;-><init>(Lcom/spark/BaseAssistantActivity;)V

    .line 1948
    invoke-static {}, Landroid/media/audiofx/Visualizer;->getMaxCaptureRate()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    const/4 v3, 0x0

    .line 1933
    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/media/audiofx/Visualizer;->setDataCaptureListener(Landroid/media/audiofx/Visualizer$OnDataCaptureListener;IZZ)I

    .line 1949
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->helpVisualizer:Landroid/media/audiofx/Visualizer;

    invoke-virtual {p1, v1}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1951
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private bufferRms([BI)D
    .locals 6

    .line 1228
    div-int/lit8 v0, p2, 0x2

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    add-int/lit8 v4, v3, 0x1

    if-ge v4, p2, :cond_0

    .line 1230
    aget-byte v4, p1, v4

    shl-int/lit8 v4, v4, 0x8

    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v4, v5

    int-to-short v4, v4

    int-to-long v4, v4

    mul-long/2addr v4, v4

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x2

    goto :goto_0

    :cond_0
    if-lez v0, :cond_1

    long-to-double p1, v1

    int-to-double v0, v0

    div-double/2addr p1, v0

    .line 1233
    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    goto :goto_1

    :cond_1
    const-wide/16 p1, 0x0

    :goto_1
    return-wide p1
.end method

.method private checkWakeWordPrecise(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 855
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 856
    const-string v1, "spark"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "heyspark"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u0627\u0633\u067e\u0627\u0631\u06a9"

    .line 857
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u0627\u0633\u067e\u0627\u0631\u0643"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private checkXiaomiAutostart()V
    .locals 4

    .line 2130
    const-string v0, "com.miui.securitycenter"

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 2131
    const-string v2, "xiaomi"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "redmi"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "poco"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2132
    :cond_0
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "autostart_configured"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_2

    .line 2133
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2134
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2135
    const-string v1, "\u0644\u0637\u0641\u0627\u064b \u06af\u0632\u06cc\u0646\u0647 \u0634\u0631\u0648\u0639 \u062e\u0648\u062f\u06a9\u0627\u0631 \u0631\u0627 \u0628\u0631\u0627\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9 \u0641\u0639\u0627\u0644 \u06a9\u0646\u06cc\u062f"

    goto :goto_0

    .line 2136
    :cond_1
    const-string v1, "Please enable Autostart for Spark"

    .line 2134
    :goto_0
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 2136
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 2138
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 2139
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.miui.permcenter.autostart.AutoStartManagementActivity"

    invoke-direct {v2, v0, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 2142
    invoke-virtual {p0, v1}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 2145
    :catch_0
    :try_start_1
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 2146
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.miui.powercenter.PowerSettings"

    invoke-direct {v2, v0, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 2149
    invoke-virtual {p0, v1}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_2
    :goto_1
    return-void
.end method

.method private deleteRecursive(Ljava/io/File;)V
    .locals 4

    if-eqz p1, :cond_1

    .line 2007
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2008
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2009
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2011
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-direct {p0, v3}, Lcom/spark/BaseAssistantActivity;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2014
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_1
    return-void
.end method

.method private enableSpeakerForCall()V
    .locals 5

    .line 1778
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-nez v0, :cond_0

    return-void

    .line 1780
    :cond_0
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda39;

    invoke-direct {v2, v0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda39;-><init>(Landroid/media/AudioManager;)V

    const-wide/16 v3, 0x4b0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private ensureListeningIfIdle()V
    .locals 1

    .line 1348
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAgentRunning:Z

    if-eqz v0, :cond_0

    return-void

    .line 1349
    :cond_0
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isSpeakingItemActive:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->speechQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1350
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->finishSpeakingRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method

.method private executeAssistantAction(Ljava/lang/String;Ljava/lang/String;)V
    .locals 23

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    .line 1355
    const-string v3, "TEXT"

    .line 0
    const-string v4, "https://www.google.com/search?q="

    .line 1355
    invoke-virtual/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v5

    .line 1357
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v10, 0x5

    const/4 v12, 0x0

    const/4 v14, 0x1

    sparse-switch v6, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v6, "APP_TASK"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v14

    goto/16 :goto_1

    :sswitch_1
    const-string v6, "READ_NOTIF"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto/16 :goto_1

    :sswitch_2
    const-string v6, "BRIGHTNESS"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_3
    const-string v6, "BRIEFING"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto/16 :goto_1

    :sswitch_4
    const-string v6, "GET_NOTES"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_5
    const-string v6, "BLUETOOTH"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_6
    const-string v6, "BATTERY"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_7
    const-string v6, "OPEN_APP"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_8
    const-string v6, "REMINDER"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_9
    const-string v6, "TIMER"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v10

    goto/16 :goto_1

    :sswitch_a
    const-string v6, "FLASH"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_b
    const-string v6, "EVENT"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_c
    const-string v6, "ALARM"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto :goto_1

    :sswitch_d
    const-string v6, "WIFI"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto :goto_1

    :sswitch_e
    const-string v6, "CALL"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto :goto_1

    :sswitch_f
    const-string v6, "SMS"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto :goto_1

    :sswitch_10
    const-string v6, "READ_SMS"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto :goto_1

    :sswitch_11
    const-string v6, "SEARCH_WEB"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto :goto_1

    :sswitch_12
    const-string v6, "SAVE_NOTE"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_13
    const-string v6, "VOLUME"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto :goto_1

    :sswitch_14
    const-string v6, "NO_SUB"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    if-eqz v0, :cond_0

    move v0, v12

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    const-string v7, "%"

    const-string v8, "down"

    const-string v15, "up"

    const-string v6, ","

    const-string v9, " "

    const-string v13, "enable"

    const-string v11, ""

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_10

    .line 1553
    :pswitch_0
    :try_start_1
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    new-instance v3, Lcom/spark/BaseAssistantActivity$11;

    invoke-direct {v3, v1}, Lcom/spark/BaseAssistantActivity$11;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v3}, Lcom/spark/BaseAssistantActivity$11;->getType()Ljava/lang/reflect/Type;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    .line 1554
    const-string v2, "START"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v9, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1555
    const-string v3, "END"

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v9, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1556
    array-length v4, v2

    if-lt v4, v10, :cond_1f

    array-length v4, v3

    if-lt v4, v10, :cond_1f

    .line 1557
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 1558
    aget-object v5, v2, v12

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v17

    aget-object v5, v2, v14

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v18, v5, -0x1

    const/4 v5, 0x2

    aget-object v6, v2, v5

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v19

    const/4 v5, 0x3

    aget-object v6, v2, v5

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v20

    const/4 v5, 0x4

    aget-object v2, v2, v5

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v21

    move-object/from16 v16, v4

    invoke-virtual/range {v16 .. v21}, Ljava/util/Calendar;->set(IIIII)V

    .line 1559
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 1560
    aget-object v5, v3, v12

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    aget-object v5, v3, v14

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v7, v5, -0x1

    const/4 v5, 0x2

    aget-object v5, v3, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 v5, 0x3

    aget-object v5, v3, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/4 v5, 0x4

    aget-object v3, v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    move-object v5, v2

    invoke-virtual/range {v5 .. v10}, Ljava/util/Calendar;->set(IIIII)V

    .line 1561
    new-instance v3, Landroid/content/Intent;

    const-string v5, "android.intent.action.INSERT"

    invoke-direct {v3, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v5, Landroid/provider/CalendarContract$Events;->CONTENT_URI:Landroid/net/Uri;

    .line 1562
    invoke-virtual {v3, v5}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v3

    const-string v5, "beginTime"

    .line 1563
    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v3, v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v3

    const-string v4, "endTime"

    .line 1564
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "title"

    const-string v4, "TITLE"

    .line 1565
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v2, 0x10000000

    .line 1566
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1567
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_10

    .line 1542
    :pswitch_1
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    new-instance v3, Lcom/spark/BaseAssistantActivity$10;

    invoke-direct {v3, v1}, Lcom/spark/BaseAssistantActivity$10;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v3}, Lcom/spark/BaseAssistantActivity$10;->getType()Ljava/lang/reflect/Type;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    .line 1543
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SET_ALARM"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.extra.alarm.HOUR"

    const-string v4, "HOUR"

    .line 1544
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "android.intent.extra.alarm.MINUTES"

    const-string v4, "MINUTE"

    .line 1545
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "android.intent.extra.alarm.MESSAGE"

    const-string v4, "MESSAGE"

    .line 1546
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "android.intent.extra.alarm.SKIP_UI"

    .line 1547
    invoke-virtual {v0, v2, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    const/high16 v2, 0x10000000

    .line 1548
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1549
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_10

    .line 1532
    :pswitch_2
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    new-instance v3, Lcom/spark/BaseAssistantActivity$9;

    invoke-direct {v3, v1}, Lcom/spark/BaseAssistantActivity$9;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v3}, Lcom/spark/BaseAssistantActivity$9;->getType()Ljava/lang/reflect/Type;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    .line 1533
    const-string v2, "NUMBER"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1534
    const-string v3, "BODY"

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1535
    const-string v3, "android.permission.SEND_SMS"

    invoke-static {v1, v3}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_1f

    .line 1536
    invoke-direct {v1, v2, v0}, Lcom/spark/BaseAssistantActivity;->sendSmsDirectly(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v5, :cond_1

    .line 1537
    const-string v0, "\u067e\u06cc\u0627\u0645\u06a9 \u0627\u0631\u0633\u0627\u0644 \u0634\u062f."

    goto :goto_2

    :cond_1
    const-string v0, "Message sent."

    :goto_2
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto/16 :goto_10

    .line 1521
    :pswitch_3
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 1523
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v3, v4, :cond_2

    .line 1524
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.BLUETOOTH_SETTINGS"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_10

    .line 1526
    :cond_2
    invoke-virtual {v13, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    goto/16 :goto_10

    :cond_3
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    goto/16 :goto_10

    .line 1513
    :pswitch_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v0, v3, :cond_4

    .line 1514
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.panel.action.WIFI"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_10

    .line 1516
    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "wifi"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_1f

    .line 1517
    invoke-virtual {v13, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    goto/16 :goto_10

    .line 1506
    :pswitch_5
    const-string v0, "camera"

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    if-eqz v0, :cond_1f

    .line 1507
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v3

    array-length v3, v3

    if-lez v3, :cond_1f

    .line 1508
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v12

    invoke-virtual {v13, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v0, v3, v2}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V

    goto/16 :goto_10

    .line 1503
    :pswitch_6
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p2 .. p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_10

    .line 1496
    :pswitch_7
    const-string v0, "android.permission.CALL_PHONE"

    invoke-static {v1, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    const-string v3, "tel:"

    if-nez v0, :cond_5

    .line 1497
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.intent.action.CALL"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v4, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_10

    .line 1499
    :cond_5
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.intent.action.DIAL"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v4, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_10

    .line 1491
    :pswitch_8
    invoke-virtual/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 1492
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_10

    .line 1484
    :pswitch_9
    iget-object v0, v1, Lcom/spark/BaseAssistantActivity;->pendingNotificationText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, v1, Lcom/spark/BaseAssistantActivity;->pendingNotificationText:Ljava/lang/String;

    const-string v2, "\u067e\u06cc\u0627\u0645\u06a9"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v1, Lcom/spark/BaseAssistantActivity;->pendingNotificationText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, "sms"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1485
    :cond_6
    iget-object v0, v1, Lcom/spark/BaseAssistantActivity;->pendingNotificationText:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto/16 :goto_10

    .line 1487
    :cond_7
    invoke-direct/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->getLastSmsMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto/16 :goto_10

    .line 1468
    :pswitch_a
    invoke-virtual/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1469
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_8

    const/high16 v3, 0x3f000000    # 0.5f

    goto :goto_3

    :cond_8
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 1470
    :goto_3
    invoke-virtual {v15, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    const v5, 0x3e99999a    # 0.3f

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v4, :cond_9

    add-float/2addr v3, v5

    .line 1471
    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    goto :goto_4

    .line 1472
    :cond_9
    invoke-virtual {v8, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    const v8, 0x3dcccccd    # 0.1f

    if-eqz v4, :cond_a

    sub-float/2addr v3, v5

    .line 1473
    invoke-static {v8, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_4

    .line 1476
    :cond_a
    :try_start_3
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v7, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    .line 1477
    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 1480
    :catch_0
    :goto_4
    :try_start_4
    invoke-virtual/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    goto/16 :goto_10

    .line 1448
    :pswitch_b
    const-string v0, "audio"

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-eqz v0, :cond_1f

    .line 1450
    invoke-virtual {v15, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    const/4 v3, 0x3

    .line 1451
    invoke-virtual {v0, v3, v14, v14}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    goto/16 :goto_10

    :cond_b
    const/4 v3, 0x3

    .line 1452
    invoke-virtual {v8, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v4, -0x1

    .line 1453
    invoke-virtual {v0, v3, v4, v14}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    goto/16 :goto_10

    .line 1454
    :cond_c
    const-string v4, "mute"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    const/16 v2, -0x64

    .line 1455
    invoke-virtual {v0, v3, v2, v14}, Landroid/media/AudioManager;->adjustStreamVolume(III)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto/16 :goto_10

    .line 1458
    :cond_d
    :try_start_5
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v7, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 1459
    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v4

    int-to-float v3, v4

    .line 1460
    invoke-static {v12, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v4, 0x64

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v2, v4

    mul-float/2addr v3, v2

    float-to-int v2, v3

    const/4 v3, 0x3

    .line 1461
    invoke-virtual {v0, v3, v2, v14}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    goto/16 :goto_10

    .line 1445
    :pswitch_c
    :try_start_6
    invoke-direct/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->getBatteryStatusInfo()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto/16 :goto_10

    .line 1442
    :pswitch_d
    invoke-direct/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->getAllVoiceNotes()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    goto/16 :goto_10

    .line 1412
    :pswitch_e
    :try_start_7
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    new-instance v4, Lcom/spark/BaseAssistantActivity$8;

    invoke-direct {v4, v1}, Lcom/spark/BaseAssistantActivity$8;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v4}, Lcom/spark/BaseAssistantActivity$8;->getType()Ljava/lang/reflect/Type;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    .line 1413
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_e

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    :cond_e
    if-eqz v5, :cond_f

    const-string v2, "\u06cc\u0627\u062f\u0622\u0648\u0631\u06cc"

    goto :goto_5

    :cond_f
    const-string v2, "Reminder"

    .line 1415
    :goto_5
    const-string v3, "IN"

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1416
    const-string v4, "AT"

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v3, :cond_10

    .line 1417
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_10

    .line 1418
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-long v3, v3

    .line 1419
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    mul-long/2addr v3, v8

    add-long/2addr v6, v3

    goto :goto_6

    :cond_10
    if-eqz v0, :cond_11

    .line 1420
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_11

    .line 1421
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v9, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1422
    array-length v3, v0

    if-lt v3, v10, :cond_11

    .line 1423
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    .line 1424
    aget-object v4, v0, v12

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v17

    aget-object v4, v0, v14

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v18, v4, -0x1

    const/4 v4, 0x2

    aget-object v4, v0, v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v19

    const/4 v4, 0x3

    aget-object v4, v0, v4

    .line 1425
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v20

    const/4 v4, 0x4

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v21

    const/16 v22, 0x0

    move-object/from16 v16, v3

    .line 1424
    invoke-virtual/range {v16 .. v22}, Ljava/util/Calendar;->set(IIIIII)V

    const/16 v0, 0xe

    .line 1426
    invoke-virtual {v3, v0, v12}, Ljava/util/Calendar;->set(II)V

    .line 1427
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    goto :goto_6

    :cond_11
    const-wide/16 v6, -0x1

    .line 1430
    :goto_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v0, v6, v3

    if-gtz v0, :cond_13

    if-eqz v5, :cond_12

    .line 1431
    const-string v0, "\u0632\u0645\u0627\u0646 \u06cc\u0627\u062f\u0622\u0648\u0631\u06cc \u062f\u0631\u0633\u062a \u0645\u0634\u062e\u0635 \u0646\u0634\u062f."

    goto :goto_7

    :cond_12
    const-string v0, "The reminder time was unclear."

    :goto_7
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto/16 :goto_10

    .line 1433
    :cond_13
    invoke-static {v1, v6, v7, v2}, Lcom/spark/SparkReminderReceiver;->schedule(Landroid/content/Context;JLjava/lang/String;)I

    if-eqz v5, :cond_14

    .line 1434
    const-string v0, "\u0628\u0627\u0634\u0647\u060c \u06cc\u0627\u062f\u062a \u0645\u06cc\u200c\u0646\u062f\u0627\u0632\u0645."

    goto :goto_8

    :cond_14
    const-string v0, "Okay, I\'ll remind you."

    :goto_8
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    goto/16 :goto_10

    :catch_1
    if-eqz v5, :cond_15

    .line 1437
    :try_start_8
    const-string v0, "\u0646\u062a\u0648\u0646\u0633\u062a\u0645 \u06cc\u0627\u062f\u0622\u0648\u0631\u06cc \u0631\u0648 \u062a\u0646\u0638\u06cc\u0645 \u06a9\u0646\u0645."

    goto :goto_9

    :cond_15
    const-string v0, "I couldn\'t set the reminder."

    :goto_9
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3

    goto/16 :goto_10

    .line 1405
    :pswitch_f
    :try_start_9
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-eqz v5, :cond_16

    const-string v2, "\u062a\u0627\u06cc\u0645\u0631"

    goto :goto_a

    :cond_16
    const-string v2, "timer"

    :goto_a
    invoke-direct {v1, v0, v2}, Lcom/spark/BaseAssistantActivity;->startVoiceTimer(ILjava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    goto/16 :goto_10

    :catch_2
    if-eqz v5, :cond_17

    .line 1407
    :try_start_a
    const-string v0, "\u0632\u0645\u0627\u0646 \u062a\u0627\u06cc\u0645\u0631 \u0645\u0634\u062e\u0635 \u0646\u06cc\u0633\u062a."

    goto :goto_b

    :cond_17
    const-string v0, "Timer duration is unclear."

    :goto_b
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto/16 :goto_10

    .line 1401
    :pswitch_10
    invoke-direct/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->generateDailyBriefing()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto/16 :goto_10

    .line 1397
    :pswitch_11
    iget-object v0, v1, Lcom/spark/BaseAssistantActivity;->pendingNotificationText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, v1, Lcom/spark/BaseAssistantActivity;->pendingNotificationText:Ljava/lang/String;

    goto :goto_c

    :cond_18
    if-eqz v5, :cond_19

    .line 1398
    const-string v0, "\u0627\u0639\u0644\u0627\u0646 \u062c\u062f\u06cc\u062f\u06cc \u0646\u062f\u0627\u0631\u06cc."

    goto :goto_c

    :cond_19
    const-string v0, "You have no new notifications."

    .line 1397
    :goto_c
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto :goto_10

    .line 1393
    :pswitch_12
    invoke-direct {v1, v2}, Lcom/spark/BaseAssistantActivity;->saveVoiceNote(Ljava/lang/String;)V

    if-eqz v5, :cond_1a

    .line 1394
    const-string v0, "\u06cc\u0627\u062f\u062f\u0627\u0634\u062a \u0634\u0645\u0627 \u0630\u062e\u06cc\u0631\u0647 \u0634\u062f."

    goto :goto_d

    :cond_1a
    const-string v0, "Your note has been saved."

    :goto_d
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto :goto_10

    .line 1376
    :pswitch_13
    invoke-direct/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->isAccessibilityServiceEnabled()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 1377
    invoke-direct/range {p0 .. p0}, Lcom/spark/BaseAssistantActivity;->requestAccessibilityPermission()V

    if-eqz v5, :cond_1b

    .line 1378
    const-string v0, "\u0644\u0637\u0641\u0627\u064b \u062f\u0633\u062a\u0631\u0633\u06cc \u06a9\u0646\u062a\u0631\u0644 \u062e\u0648\u062f\u06a9\u0627\u0631 \u0631\u0627 \u062f\u0631 \u062a\u0646\u0638\u06cc\u0645\u0627\u062a \u0641\u0639\u0627\u0644 \u06a9\u0646\u06cc\u062f."

    goto :goto_e

    :cond_1b
    const-string v0, "Please enable Accessibility Service in Settings."

    :goto_e
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto :goto_10

    .line 1381
    :cond_1c
    invoke-static {}, Lcom/spark/SparkAccessibilityService;->getInstance()Lcom/spark/SparkAccessibilityService;

    move-result-object v0

    if-nez v0, :cond_1e

    if-eqz v5, :cond_1d

    .line 1383
    const-string v0, "\u062f\u0631 \u062d\u0627\u0644 \u0622\u0645\u0627\u062f\u0647\u200c\u0633\u0627\u0632\u06cc \u0627\u0628\u0632\u0627\u0631 \u062e\u0648\u062f\u06a9\u0627\u0631..."

    goto :goto_f

    :cond_1d
    const-string v0, "Preparing autonomous agent..."

    :goto_f
    invoke-virtual {v1, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    .line 1384
    iget-object v0, v1, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda32;

    invoke-direct {v3, v1, v2}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda32;-><init>(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V

    const-wide/16 v4, 0x258

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_10

    .line 1390
    :cond_1e
    invoke-direct {v1, v0, v2}, Lcom/spark/BaseAssistantActivity;->startAgentTaskFlow(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;)V

    goto :goto_10

    .line 1359
    :pswitch_14
    iget-object v0, v1, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda31;

    invoke-direct {v2, v1}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda31;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3

    goto :goto_10

    :catch_3
    move-exception v0

    .line 1573
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :catch_4
    :cond_1f
    :goto_10
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x76604d5e -> :sswitch_14
        -0x68c224e6 -> :sswitch_13
        -0x4d2df28c -> :sswitch_12
        -0xd5b3be3 -> :sswitch_11
        -0x4fbf8f0 -> :sswitch_10
        0x14139 -> :sswitch_f
        0x1f725e -> :sswitch_e
        0x28a715 -> :sswitch_d
        0x3b78231 -> :sswitch_c
        0x3f47a7a -> :sswitch_b
        0x3fdf7d0 -> :sswitch_a
        0x4c20f25 -> :sswitch_9
        0xfbcb072 -> :sswitch_8
        0x10a5168c -> :sswitch_7
        0x170d39ed -> :sswitch_6
        0x1b72d28e -> :sswitch_5
        0x20c40c58 -> :sswitch_4
        0x3a4b9528 -> :sswitch_3
        0x438c1851 -> :sswitch_2
        0x49d90327 -> :sswitch_1
        0x76048103 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private findActualModelDir(Ljava/io/File;)Ljava/io/File;
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 1971
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 1972
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "conf"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_4

    new-instance v1, Ljava/io/File;

    const-string v2, "am"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_4

    new-instance v1, Ljava/io/File;

    const-string v2, "model"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 1973
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1975
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 1976
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1977
    invoke-direct {p0, v3}, Lcom/spark/BaseAssistantActivity;->findActualModelDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0

    :cond_4
    :goto_1
    return-object p1

    :cond_5
    :goto_2
    return-object v0
.end method

.method private formatTime(I)Ljava/lang/String;
    .locals 4

    .line 1613
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-int/lit8 v1, p1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    rem-int/lit8 p1, p1, 0x3c

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object p1, v2, v1

    const-string p1, "%d:%02d"

    invoke-static {v0, p1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private generateDailyBriefing()Ljava/lang/String;
    .locals 6

    .line 1705
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    .line 1706
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/16 v2, 0xc

    .line 1707
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 1708
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "0"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1709
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->getBatteryStatusInfo()Ljava/lang/String;

    move-result-object v1

    .line 1712
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    iget-object v3, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v4, "user_notes"

    const-string v5, "[]"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 v2, 0x0

    .line 1714
    :goto_1
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1716
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0633\u0644\u0627\u0645! \u0631\u0648\u0632\u062a\u0648\u0646 \u0628\u062e\u06cc\u0631. \u0633\u0627\u0639\u062a "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0627\u0633\u062a. "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v2, :cond_1

    .line 1717
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " \u0634\u0645\u0627 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u06cc\u0627\u062f\u062f\u0627\u0634\u062a \u062b\u0628\u062a\u200c\u0634\u062f\u0647 \u062f\u0627\u0631\u06cc\u062f."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_1
    const-string v0, " \u0647\u06cc\u0686 \u06cc\u0627\u062f\u062f\u0627\u0634\u062a \u062c\u062f\u06cc\u062f\u06cc \u0646\u062f\u0627\u0631\u06cc\u062f."

    :goto_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1719
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Good day! The time is "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v2, :cond_3

    .line 1720
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " You have "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " saved notes."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_3
    const-string v0, " No pending notes."

    :goto_3
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getAllVoiceNotes()Ljava/lang/String;
    .locals 6

    .line 1674
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "user_notes"

    const-string v2, "[]"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1675
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v1

    .line 1677
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1678
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_1

    if-eqz v1, :cond_0

    const-string v0, "\u0647\u06cc\u0686 \u06cc\u0627\u062f\u062f\u0627\u0634\u062a\u06cc \u062b\u0628\u062a \u0646\u0634\u062f\u0647 \u0627\u0633\u062a."

    goto :goto_0

    :cond_0
    const-string v0, "You have no saved notes."

    :goto_0
    return-object v0

    .line 1679
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    if-eqz v1, :cond_2

    const-string v3, "\u06cc\u0627\u062f\u062f\u0627\u0634\u062a\u200c\u0647\u0627\u06cc \u0634\u0645\u0627: "

    goto :goto_1

    :cond_2
    const-string v3, "Your notes: "

    :goto_1
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 1680
    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_3

    add-int/lit8 v4, v3, 0x1

    .line 1681
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ". "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ... "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v3, v4

    goto :goto_2

    .line 1683
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    if-eqz v1, :cond_4

    .line 1685
    const-string v0, "\u062e\u0637\u0627 \u062f\u0631 \u062e\u0648\u0627\u0646\u062f\u0646 \u06cc\u0627\u062f\u062f\u0627\u0634\u062a\u200c\u0647\u0627."

    goto :goto_3

    :cond_4
    const-string v0, "Error reading notes."

    :goto_3
    return-object v0
.end method

.method private getBatteryStatusInfo()Ljava/lang/String;
    .locals 6

    .line 1617
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 1618
    invoke-virtual {p0, v1, v0}, Lcom/spark/BaseAssistantActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    .line 1619
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v1

    if-eqz v0, :cond_6

    .line 1621
    const-string v2, "level"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 1622
    const-string v4, "scale"

    invoke-virtual {v0, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x0

    if-lez v4, :cond_0

    int-to-float v2, v2

    int-to-float v4, v4

    div-float/2addr v2, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    goto :goto_0

    :cond_0
    move v2, v5

    .line 1624
    :goto_0
    const-string v4, "status"

    invoke-virtual {v0, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 v3, 0x5

    if-ne v0, v3, :cond_2

    :cond_1
    const/4 v5, 0x1

    :cond_2
    if-eqz v1, :cond_4

    .line 1628
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0628\u0627\u062a\u0631\u06cc \u0634\u0645\u0627 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u062f\u0631\u0635\u062f \u0627\u0633\u062a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_3

    const-string v1, " \u0648 \u062f\u0631 \u062d\u0627\u0644 \u0634\u0627\u0631\u0698 \u0645\u06cc\u200c\u0628\u0627\u0634\u062f."

    goto :goto_1

    :cond_3
    const-string v1, " \u0648 \u0628\u0647 \u0634\u0627\u0631\u0698\u0631 \u0645\u062a\u0635\u0644 \u0646\u06cc\u0633\u062a."

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1630
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Your battery is at "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_5

    const-string v1, " and currently charging."

    goto :goto_2

    :cond_5
    const-string v1, " and not connected to a charger."

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_6
    if-eqz v1, :cond_7

    .line 1632
    const-string v0, "\u0627\u0637\u0644\u0627\u0639\u0627\u062a \u0628\u0627\u062a\u0631\u06cc \u062f\u0631 \u062f\u0633\u062a\u0631\u0633 \u0646\u06cc\u0633\u062a."

    goto :goto_3

    :cond_7
    const-string v0, "Battery info is unavailable."

    :goto_3
    return-object v0
.end method

.method private getCachedAssetFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 2019
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2020
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p2, v1, v3

    if-lez p2, :cond_0

    return-object v0

    .line 2023
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2024
    :catch_0
    :try_start_1
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string v1, "sc/"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 2025
    :goto_0
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/16 v1, 0x2000

    .line 2026
    :try_start_2
    new-array v1, v1, [B

    .line 2028
    :goto_1
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    invoke-virtual {p2, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 2029
    :cond_1
    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 2030
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    return-object v0

    :catchall_0
    move-exception p1

    .line 2025
    :try_start_4
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    :try_start_5
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private getLastSmsMessage()Ljava/lang/String;
    .locals 10

    const-string v0, "\u0622\u062e\u0631\u06cc\u0646 \u067e\u06cc\u0627\u0645\u06a9 \u0627\u0632 "

    const-string v1, "Last message is from "

    .line 1819
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v2

    .line 1820
    const-string v3, "android.permission.READ_SMS"

    invoke-static {p0, v3}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_1

    if-eqz v2, :cond_0

    .line 1821
    const-string v0, "\u062f\u0633\u062a\u0631\u0633\u06cc \u062e\u0648\u0627\u0646\u062f\u0646 \u067e\u06cc\u0627\u0645\u06a9\u200c\u0647\u0627 \u062f\u0627\u062f\u0647 \u0646\u0634\u062f\u0647 \u0627\u0633\u062a."

    goto :goto_0

    :cond_0
    const-string v0, "SMS read permission not granted."

    :goto_0
    return-object v0

    :cond_1
    const/4 v3, 0x0

    .line 1825
    :try_start_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "content://sms/inbox"

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    const-string v6, "address"

    const-string v7, "body"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const-string v9, "date DESC LIMIT 1"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 1827
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_4

    const/4 v4, 0x0

    .line 1828
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    .line 1829
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v2, :cond_2

    .line 1830
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0627\u0633\u062a \u06a9\u0647 \u0646\u0648\u0634\u062a\u0647: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 1831
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " saying: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    if-eqz v3, :cond_3

    .line 1836
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_3
    return-object v0

    :cond_4
    if-eqz v3, :cond_5

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_4

    :catch_0
    move-exception v0

    .line 1834
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_5

    .line 1836
    :goto_2
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_5
    if-eqz v2, :cond_6

    .line 1838
    const-string v0, "\u067e\u06cc\u0627\u0645\u06a9\u06cc \u062f\u0631 \u0635\u0646\u062f\u0648\u0642 \u0648\u0631\u0648\u062f\u06cc \u067e\u06cc\u062f\u0627 \u0646\u0634\u062f."

    goto :goto_3

    :cond_6
    const-string v0, "No SMS found in inbox."

    :goto_3
    return-object v0

    :goto_4
    if-eqz v3, :cond_7

    .line 1836
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 1837
    :cond_7
    throw v0
.end method

.method private handleTtsSocketMessage(Ljava/lang/String;)V
    .locals 11

    .line 610
    const-string v0, "parts"

    const-string v1, "data"

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 611
    const-string p1, "audio"

    const-string v3, "action"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 612
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 613
    const-string v2, "modelTurn"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 614
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    move v3, v2

    .line 615
    :goto_0
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 616
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 617
    const-string v5, "inlineData"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 618
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 619
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v4

    .line 620
    array-length v5, v4

    int-to-long v5, v5

    const-wide/16 v7, 0x2

    div-long/2addr v5, v7

    const-wide/16 v7, 0x3e8

    mul-long/2addr v5, v7

    const-wide/16 v7, 0x5dc0

    div-long/2addr v5, v7

    .line 621
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/spark/BaseAssistantActivity;->expectedTtsEndTime:J

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    add-long/2addr v7, v5

    iput-wide v7, p0, Lcom/spark/BaseAssistantActivity;->expectedTtsEndTime:J

    const-wide/16 v5, 0x258

    add-long/2addr v7, v5

    .line 622
    iput-wide v7, p0, Lcom/spark/BaseAssistantActivity;->micLockUntilTimestamp:J

    .line 623
    iget v5, p0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_0

    const/4 v5, 0x2

    invoke-virtual {p0, v5}, Lcom/spark/BaseAssistantActivity;->setAiState(I)V

    .line 624
    :cond_0
    iget-object v5, p0, Lcom/spark/BaseAssistantActivity;->ttsChunkQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v5, v4}, Ljava/util/concurrent/BlockingQueue;->add(Ljava/lang/Object;)Z

    .line 625
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startTtsPlaybackThread()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 631
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    return-void
.end method

.method private handleVoskPartial(Ljava/lang/String;)V
    .locals 2

    .line 1269
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-eqz v0, :cond_0

    return-void

    .line 1271
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1272
    const-string p1, "partial"

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1273
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    if-nez v0, :cond_1

    .line 1274
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p1}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda19;-><init>(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private handleVoskResult(Ljava/lang/String;)V
    .locals 2

    .line 1280
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-eqz v0, :cond_0

    return-void

    .line 1282
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1283
    const-string p1, "text"

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 1284
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->processSpokenText(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private initGoogleRecognizer()V
    .locals 3

    .line 966
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    .line 967
    :try_start_0
    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 969
    :catch_0
    :cond_0
    invoke-static {p0}, Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    .line 970
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->googleSpeechIntent:Landroid/content/Intent;

    .line 971
    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 972
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "c_language"

    const-string v2, "fa-IR"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 973
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->googleSpeechIntent:Landroid/content/Intent;

    const-string v2, "android.speech.extra.LANGUAGE"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 974
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->googleSpeechIntent:Landroid/content/Intent;

    const-string v2, "android.speech.extra.LANGUAGE_PREFERENCE"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 975
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->googleSpeechIntent:Landroid/content/Intent;

    const-string v1, "android.speech.extra.PARTIAL_RESULTS"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 976
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->googleSpeechIntent:Landroid/content/Intent;

    const-string v1, "android.speech.extra.MAX_RESULTS"

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 977
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    new-instance v1, Lcom/spark/BaseAssistantActivity$6;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$6;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    return-void
.end method

.method private initOwwWake()V
    .locals 2

    .line 211
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda29;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private isAccessibilityServiceEnabled()Z
    .locals 5

    .line 1691
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v1, Lcom/spark/SparkAccessibilityService;

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 1693
    :try_start_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "accessibility_enabled"

    invoke-static {v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 1696
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v4, "enabled_accessibility_services"

    invoke-static {v2, v4}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 1698
    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move v1, v3

    :cond_1
    return v1
.end method

.method private isByeCommand(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 862
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 863
    const-string v1, "bye"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "bye bye"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "goodbye"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "good bye"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u0628\u0627\u06cc \u0628\u0627\u06cc"

    .line 864
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u0628\u0627\u06cc"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u062e\u062f\u0627\u062d\u0627\u0641\u0638"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u062e\u062f\u0627\u0641\u0638"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u0641\u0639\u0644\u0627"

    .line 865
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u0641\u0639\u0644\u0627\u064b"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method static synthetic lambda$animateTextChange$13(Landroid/widget/TextView;)V
    .locals 1

    .line 536
    const-string v0, ""

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0x8

    .line 537
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$animateTextChange$14(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    .line 549
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 550
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTranslationY(F)V

    const p1, 0x3f75c28f    # 0.96f

    .line 551
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setScaleX(F)V

    .line 552
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setScaleY(F)V

    .line 553
    invoke-virtual {p0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xf0

    .line 554
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 555
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 556
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method static synthetic lambda$enableSpeakerForCall$34(Landroid/media/AudioManager;)V
    .locals 1

    const/4 v0, 0x2

    .line 1782
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->setMode(I)V

    const/4 v0, 0x1

    .line 1783
    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic lambda$executeAssistantAction$31()V
    .locals 0

    return-void
.end method

.method private mapVoice(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 597
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "shimmer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_1
    const-string v0, "fable"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_2
    const-string v0, "onyx"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_3
    const-string v0, "nova"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_4
    const-string v0, "echo"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 604
    const-string p1, "Achernar"

    return-object p1

    .line 603
    :pswitch_0
    const-string p1, "Sadachbia"

    return-object p1

    .line 600
    :pswitch_1
    const-string p1, "Laomedeia"

    return-object p1

    .line 601
    :pswitch_2
    const-string p1, "Enceladus"

    return-object p1

    .line 602
    :pswitch_3
    const-string p1, "Erinome"

    return-object p1

    .line 599
    :pswitch_4
    const-string p1, "Schedar"

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x2f6a25 -> :sswitch_4
        0x33b02c -> :sswitch_3
        0x34213e -> :sswitch_2
        0x5caf2c0 -> :sswitch_1
        0x7adf7501 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private maybeRequestOverlayPermission()V
    .locals 4

    const-string v0, "package:"

    .line 2292
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2293
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2294
    const-string v1, "\u0628\u0631\u0627\u06cc \u06a9\u0627\u0631 \u062f\u0631 \u067e\u0633\u200c\u0632\u0645\u06cc\u0646\u0647\u060c \u062f\u0633\u062a\u0631\u0633\u06cc \u00ab\u0646\u0645\u0627\u06cc\u0634 \u0631\u0648\u06cc \u0628\u0631\u0646\u0627\u0645\u0647\u200c\u0647\u0627\u06cc \u062f\u06cc\u06af\u0631\u00bb \u0631\u0627 \u0641\u0639\u0627\u0644 \u06a9\u0646\u06cc\u062f"

    goto :goto_0

    .line 2295
    :cond_0
    const-string v1, "Enable \"Display over other apps\" for background mode"

    :goto_0
    const/4 v2, 0x1

    .line 2293
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 2295
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 2297
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2298
    invoke-virtual {p0, v1}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private muteRinger()V
    .locals 4

    .line 1791
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-nez v0, :cond_0

    return-void

    .line 1793
    :cond_0
    iget v1, p0, Lcom/spark/BaseAssistantActivity;->savedRingVolume:I

    const/4 v2, 0x2

    if-gez v1, :cond_1

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v1

    iput v1, p0, Lcom/spark/BaseAssistantActivity;->savedRingVolume:I

    :cond_1
    const/4 v1, 0x0

    .line 1794
    invoke-virtual {v0, v2, v1, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 1795
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda35;-><init>(Lcom/spark/BaseAssistantActivity;)V

    const-wide/16 v2, 0x61a8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private muteSystemBeep()V
    .locals 5

    .line 1057
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    .line 1058
    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isMutedForGoogle:Z

    if-nez v1, :cond_0

    const/4 v1, 0x0

    const/16 v2, -0x64

    const/4 v3, 0x1

    .line 1060
    invoke-virtual {v0, v3, v2, v1}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    const/4 v4, 0x5

    .line 1061
    invoke-virtual {v0, v4, v2, v1}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 1066
    iput-boolean v3, p0, Lcom/spark/BaseAssistantActivity;->isMutedForGoogle:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private onAllSpeechFinished()V
    .locals 4

    .line 714
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/spark/BaseAssistantActivity;->expectedTtsEndTime:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/spark/BaseAssistantActivity;->micLockUntilTimestamp:J

    .line 715
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda20;-><init>(Lcom/spark/BaseAssistantActivity;)V

    const-wide/16 v2, 0x258

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private onInAppWake()V
    .locals 2

    .line 225
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda18;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private openMyketReview()V
    .locals 6

    .line 765
    const-string v0, "android.intent.action.VIEW"

    .line 0
    const-string v1, "https://myket.ir/app/"

    const-string v2, "myket://comment?id="

    const/high16 v3, 0x10000000

    .line 765
    :try_start_0
    new-instance v4, Landroid/content/Intent;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v4, v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 766
    const-string v2, "ir.mservices.market"

    invoke-virtual {v4, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 767
    invoke-virtual {v4, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 768
    invoke-virtual {p0, v4}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 771
    :catch_0
    :try_start_1
    new-instance v2, Landroid/content/Intent;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 772
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 773
    invoke-virtual {p0, v2}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_0
    return-void
.end method

.method private playAudioResource(ILjava/lang/Runnable;)V
    .locals 1

    .line 1910
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->stopAudio()V

    .line 1912
    :try_start_0
    invoke-static {p0, p1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object p1

    iput-object p1, p0, Lcom/spark/BaseAssistantActivity;->helpSound:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_0

    .line 1914
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->attachHelpVisualizer(I)V

    .line 1915
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->helpSound:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda52;

    invoke-direct {v0, p0, p2}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda52;-><init>(Lcom/spark/BaseAssistantActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 1919
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->helpSound:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 1921
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1924
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method private playNextSpeechItem()V
    .locals 4

    .line 662
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->speechQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 663
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->onAllSpeechFinished()V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 666
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isSpeakingItemActive:Z

    .line 667
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->speechQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/spark/BaseAssistantActivity$SpeechItem;

    if-nez v1, :cond_1

    .line 669
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->onAllSpeechFinished()V

    return-void

    .line 672
    :cond_1
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    const/4 v0, 0x2

    .line 673
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->setAiState(I)V

    .line 674
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->tvAiText:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    .line 675
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 676
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->tvAiText:Landroid/widget/TextView;

    iget-object v2, v1, Lcom/spark/BaseAssistantActivity$SpeechItem;->text:Ljava/lang/String;

    invoke-static {v2}, Lcom/spark/BaseAssistantActivity;->stripDiacritics(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/spark/BaseAssistantActivity;->animateTextChange(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 678
    :cond_2
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ttsWebSocket:Lokhttp3/WebSocket;

    if-eqz v0, :cond_3

    .line 680
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 681
    const-string v2, "action"

    const-string v3, "send_text"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 682
    const-string v2, "text"

    iget-object v1, v1, Lcom/spark/BaseAssistantActivity$SpeechItem;->text:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 683
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->ttsWebSocket:Lokhttp3/WebSocket;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lokhttp3/WebSocket;->send(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 685
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_0
    return-void
.end method

.method private playTutorialAudioSequence()V
    .locals 2

    const/4 v0, 0x1

    .line 1875
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    const/4 v0, 0x2

    .line 1876
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->setAiState(I)V

    const/4 v0, 0x0

    .line 1877
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->setMenuButtonsEnabled(Z)V

    .line 1878
    sget v0, Lcom/spark/R$raw;->home:I

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda17;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-direct {p0, v0, v1}, Lcom/spark/BaseAssistantActivity;->playAudioResource(ILjava/lang/Runnable;)V

    return-void
.end method

.method private processAiResponse(Ljava/lang/String;)V
    .locals 4

    .line 1318
    const-string v0, "result"

    const-string v1, ""

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1320
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1321
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1322
    instance-of v0, p1, Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/json/JSONObject;

    move-object v2, p1

    goto :goto_0

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v2, v0

    .line 1326
    :cond_1
    :goto_0
    const-string p1, "text"

    invoke-virtual {v2, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1327
    const-string v0, "method"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1328
    const-string v3, "data"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1329
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    .line 1330
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    .line 1331
    const-string v3, "PLAY_MUSIC"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1332
    invoke-direct {p0, v2}, Lcom/spark/BaseAssistantActivity;->startMusicSearch(Lorg/json/JSONObject;)V

    goto :goto_1

    .line 1334
    :cond_3
    invoke-direct {p0, v0, v1}, Lcom/spark/BaseAssistantActivity;->executeAssistantAction(Ljava/lang/String;Ljava/lang/String;)V

    .line 1337
    :cond_4
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1338
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->finishSpeakingRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 1340
    :cond_5
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda33;-><init>(Lcom/spark/BaseAssistantActivity;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 1343
    :catch_0
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->finishSpeakingRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_2
    return-void
.end method

.method private processLiveAudioAmplitude(D)V
    .locals 4

    .line 1261
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1262
    iput v1, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    return-void

    :cond_0
    const-wide v2, 0x4072c00000000000L    # 300.0

    cmpg-double v0, p1, v2

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    sub-double/2addr p1, v2

    const-wide v0, 0x40b7700000000000L    # 6000.0

    div-double/2addr p1, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 1265
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    double-to-float v1, p1

    :goto_0
    iput v1, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    return-void
.end method

.method private processSpokenText(Ljava/lang/String;)V
    .locals 8

    .line 869
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAgentRunning:Z

    if-nez v0, :cond_19

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-nez v0, :cond_19

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_f

    .line 870
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 871
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v0

    .line 872
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v2, "stt_engine"

    const-string v3, "vosk"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "google"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    .line 874
    iget-boolean v2, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForCallDecision:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_5

    .line 875
    iput-boolean v3, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForCallDecision:Z

    .line 876
    const-string v1, "\u062c\u0648\u0627\u0628"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "\u0648\u0635\u0644"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "answer"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    .line 880
    :cond_1
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->rejectIncomingCall()V

    if-eqz v0, :cond_2

    .line 881
    const-string p1, "\u062a\u0645\u0627\u0633 \u0631\u062f \u0634\u062f."

    goto :goto_0

    :cond_2
    const-string p1, "Call rejected."

    :goto_0
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto :goto_3

    .line 877
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->acceptIncomingCall()V

    if-eqz v0, :cond_4

    .line 878
    const-string p1, "\u062a\u0645\u0627\u0633 \u0648\u0635\u0644 \u0634\u062f."

    goto :goto_2

    :cond_4
    const-string p1, "Call connected."

    :goto_2
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    :goto_3
    return-void

    .line 885
    :cond_5
    iget-boolean v2, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReplyBody:Z

    if-eqz v2, :cond_7

    .line 886
    iput-boolean v3, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReplyBody:Z

    .line 887
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->lastSmsSenderNumber:Ljava/lang/String;

    invoke-direct {p0, v1, p1}, Lcom/spark/BaseAssistantActivity;->sendSmsDirectly(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_6

    .line 888
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u067e\u06cc\u0627\u0645\u06a9 \u0634\u0645\u0627 \u0628\u0647 "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->lastSmsSenderName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0627\u0631\u0633\u0627\u0644 \u0634\u062f."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    .line 889
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Your message was sent to "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->lastSmsSenderName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 888
    :goto_4
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    return-void

    .line 892
    :cond_7
    iget-boolean v2, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReplyDecision:Z

    const-string v4, "yes"

    const-string v5, "\u0628\u0644\u0647"

    const-string v6, "\u0622\u0631\u0647"

    const/4 v7, 0x1

    if-eqz v2, :cond_c

    .line 893
    iput-boolean v3, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReplyDecision:Z

    .line 894
    invoke-virtual {p1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_8

    goto :goto_6

    :cond_8
    if-eqz v0, :cond_9

    .line 898
    const-string p1, "\u0628\u0627\u0634\u0647\u060c \u062c\u0648\u0627\u0628\u06cc \u0627\u0631\u0633\u0627\u0644 \u0646\u0634\u062f."

    goto :goto_5

    :cond_9
    const-string p1, "Alright, no reply was sent."

    :goto_5
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto :goto_8

    .line 895
    :cond_a
    :goto_6
    iput-boolean v7, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReplyBody:Z

    if-eqz v0, :cond_b

    .line 896
    const-string p1, "\u0686\u06cc \u0628\u0631\u0627\u0634 \u0628\u0641\u0631\u0633\u062a\u0645\u061f \u0628\u06af\u0648 \u062a\u0627 \u0627\u0631\u0633\u0627\u0644 \u06a9\u0646\u0645."

    goto :goto_7

    :cond_b
    const-string p1, "What should I send? Say your message."

    :goto_7
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    :goto_8
    return-void

    .line 902
    :cond_c
    iget-boolean v2, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReadConfirmation:Z

    if-eqz v2, :cond_12

    .line 903
    iput-boolean v3, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReadConfirmation:Z

    .line 904
    invoke-virtual {p1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "\u0628\u062e\u0648\u0646"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "read"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_a

    :cond_d
    if-eqz v0, :cond_e

    .line 911
    const-string p1, "\u0628\u0627\u0634\u0647."

    goto :goto_9

    :cond_e
    const-string p1, "Alright."

    :goto_9
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto :goto_c

    .line 905
    :cond_f
    :goto_a
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->pendingNotificationText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    .line 906
    iget-boolean p1, p0, Lcom/spark/BaseAssistantActivity;->pendingIsSms:Z

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->lastSmsSenderNumber:Ljava/lang/String;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_11

    .line 907
    iput-boolean v7, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReplyDecision:Z

    if-eqz v0, :cond_10

    .line 908
    const-string p1, "\u0645\u06cc\u200c\u062e\u0648\u0627\u06cc \u0628\u0631\u0627\u0634 \u062c\u0648\u0627\u0628 \u0628\u0641\u0631\u0633\u062a\u0645\u061f"

    goto :goto_b

    :cond_10
    const-string p1, "Would you like me to reply?"

    :goto_b
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    :cond_11
    :goto_c
    return-void

    .line 915
    :cond_12
    iget-boolean v2, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    if-eqz v2, :cond_15

    .line 916
    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->checkWakeWordPrecise(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 917
    iput-boolean v3, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    const p1, 0x3ecccccd    # 0.4f

    .line 918
    iput p1, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 919
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda44;

    invoke-direct {v0, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda44;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    if-eqz v1, :cond_14

    const-wide/16 v0, 0x64

    .line 920
    invoke-direct {p0, v0, v1}, Lcom/spark/BaseAssistantActivity;->restartGoogleListeningDelayed(J)V

    goto :goto_d

    :cond_13
    if-eqz v1, :cond_14

    const-wide/16 v0, 0x96

    .line 922
    invoke-direct {p0, v0, v1}, Lcom/spark/BaseAssistantActivity;->restartGoogleListeningDelayed(J)V

    :cond_14
    :goto_d
    return-void

    .line 926
    :cond_15
    iput-boolean v3, p0, Lcom/spark/BaseAssistantActivity;->followUpActive:Z

    .line 927
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/spark/BaseAssistantActivity;->followUpTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 928
    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->isByeCommand(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 929
    iput-boolean v7, p0, Lcom/spark/BaseAssistantActivity;->pendingClose:Z

    if-eqz v0, :cond_16

    .line 930
    const-string p1, "\u062e\u062f\u0627\u062d\u0627\u0641\u0638!"

    goto :goto_e

    :cond_16
    const-string p1, "Goodbye!"

    :goto_e
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    return-void

    .line 933
    :cond_17
    iput-boolean v7, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    const/4 v0, 0x0

    .line 934
    iput v0, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 935
    invoke-virtual {p0, v7}, Lcom/spark/BaseAssistantActivity;->setAiState(I)V

    .line 936
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda49;

    invoke-direct {v1, p0, p1}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda49;-><init>(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 937
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "assistant_msg_count"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    add-int/2addr v0, v7

    .line 938
    iget-object v2, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x2

    if-lt v0, v1, :cond_18

    .line 939
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "myket_review_done"

    const-string v2, "false"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 940
    iput-boolean v7, p0, Lcom/spark/BaseAssistantActivity;->pendingMyketReview:Z

    .line 942
    :cond_18
    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->sendTextToAiServer(Ljava/lang/String;)V

    :cond_19
    :goto_f
    return-void
.end method

.method private rejectIncomingCall()V
    .locals 2

    .line 1809
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->restoreRinger()V

    .line 1810
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 1811
    const-string v0, "telecom"

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    if-eqz v0, :cond_0

    .line 1812
    const-string v1, "android.permission.ANSWER_PHONE_CALLS"

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    .line 1813
    :try_start_0
    invoke-static {v0}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/telecom/TelecomManager;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private releaseMicForBackground()V
    .locals 2

    const/4 v0, 0x0

    .line 833
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isRecordingThreadRunning:Z

    .line 834
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v1, :cond_0

    .line 835
    :try_start_0
    invoke-virtual {v1}, Landroid/speech/SpeechRecognizer;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 836
    :catch_0
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isGoogleListening:Z

    .line 838
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    if-eqz v0, :cond_1

    .line 839
    :try_start_1
    invoke-virtual {v0}, Lorg/vosk/Recognizer;->reset()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    return-void
.end method

.method private requestAccessibilityPermission()V
    .locals 2

    .line 1724
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 1725
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1726
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private resetHueShift()V
    .locals 2

    .line 487
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ballPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 488
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ballPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 489
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->videoBall:Landroid/view/TextureView;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->ballPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setLayerPaint(Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private restartGoogleListeningDelayed(J)V
    .locals 2

    .line 1049
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAgentRunning:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1050
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda10;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private restoreRinger()V
    .locals 4

    .line 1801
    :try_start_0
    iget v0, p0, Lcom/spark/BaseAssistantActivity;->savedRingVolume:I

    if-gez v0, :cond_0

    return-void

    .line 1802
    :cond_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    .line 1803
    iget v1, p0, Lcom/spark/BaseAssistantActivity;->savedRingVolume:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v1, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    const/4 v0, -0x1

    .line 1805
    iput v0, p0, Lcom/spark/BaseAssistantActivity;->savedRingVolume:I

    return-void
.end method

.method private resumeMicForForeground()V
    .locals 3

    .line 844
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->sttEngineStarted:Z

    if-nez v0, :cond_0

    return-void

    .line 845
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "stt_engine"

    const-string v2, "vosk"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "google"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 846
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isGoogleListening:Z

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startGoogleSpeechEngine()V

    goto :goto_0

    .line 848
    :cond_1
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isRecordingThreadRunning:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startContinuousAudioLoop()V

    goto :goto_0

    .line 849
    :cond_2
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startVoskEngine()V

    :cond_3
    :goto_0
    return-void
.end method

.method private saveVoiceNote(Ljava/lang/String;)V
    .locals 3

    .line 1665
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "[]"

    const-string v2, "user_notes"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1667
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1668
    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1669
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private sendMusicAction(Ljava/lang/String;)V
    .locals 2

    .line 313
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/SparkMusicService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 314
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private sendSmsDirectly(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    if-eqz p1, :cond_4

    .line 1637
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    if-nez p2, :cond_0

    goto :goto_1

    .line 1638
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    .line 1639
    const-class v0, Landroid/telephony/SmsManager;

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SmsManager;

    goto :goto_0

    .line 1640
    :cond_1
    invoke-static {}, Landroid/telephony/SmsManager;->getDefault()Landroid/telephony/SmsManager;

    move-result-object v0

    :goto_0
    move-object v1, v0

    if-nez v1, :cond_2

    return-void

    .line 1642
    :cond_2
    invoke-virtual {v1, p2}, Landroid/telephony/SmsManager;->divideMessage(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    .line 1643
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v2, p1

    .line 1644
    invoke-virtual/range {v1 .. v6}, Landroid/telephony/SmsManager;->sendMultipartTextMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v2, p1

    move-object v4, p2

    .line 1646
    invoke-virtual/range {v1 .. v6}, Landroid/telephony/SmsManager;->sendTextMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1649
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_1
    return-void
.end method

.method private sendTextToAiServer(Ljava/lang/String;)V
    .locals 3

    .line 1289
    new-instance v0, Lokhttp3/FormBody$Builder;

    invoke-direct {v0}, Lokhttp3/FormBody$Builder;-><init>()V

    const-string v1, "text"

    .line 1290
    invoke-virtual {v0, v1, p1}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "alloy"

    .line 1291
    const-string v2, "voice"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/spark/BaseAssistantActivity;->mapVoice(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "default"

    .line 1292
    const-string v2, "serial"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    move-result-object p1

    .line 1293
    invoke-virtual {p1}, Lokhttp3/FormBody$Builder;->build()Lokhttp3/FormBody;

    move-result-object p1

    .line 1294
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    const-string v1, "https://litebase.ir/assistant/ai.php"

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 1295
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->okHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    new-instance v0, Lcom/spark/BaseAssistantActivity$7;

    invoke-direct {v0, p0}, Lcom/spark/BaseAssistantActivity$7;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-interface {p1, v0}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method

.method private setupMusicControls()V
    .locals 2

    .line 290
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->btnMusicPlayPause:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda13;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 291
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->btnMusicNext:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda14;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 292
    :cond_1
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->btnMusicPrev:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda15;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 293
    :cond_2
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->btnCloseMusic:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda16;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    :cond_3
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicSeek:Landroid/widget/SeekBar;

    if-eqz v0, :cond_4

    new-instance v1, Lcom/spark/BaseAssistantActivity$2;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$2;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    :cond_4
    return-void
.end method

.method private startAgentTaskFlow(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 1730
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAgentRunning:Z

    .line 1731
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->stopAllListening()V

    .line 1732
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u062f\u0631 \u062d\u0627\u0644 \u0627\u062c\u0631\u0627\u06cc \u062e\u0648\u062f\u06a9\u0627\u0631 \u062a\u0633\u06a9..."

    goto :goto_0

    :cond_0
    const-string v0, "Running the task automatically..."

    :goto_0
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    .line 1733
    new-instance v0, Lcom/spark/BaseAssistantActivity$13;

    invoke-direct {v0, p0}, Lcom/spark/BaseAssistantActivity$13;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {p1, p2, v0}, Lcom/spark/SparkAccessibilityService;->startAutonomousAgent(Ljava/lang/String;Lcom/spark/SparkAccessibilityService$AgentCallback;)V

    return-void
.end method

.method private startContinuousAudioLoop()V
    .locals 8

    .line 1153
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isRecordingThreadRunning:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x10

    const/4 v1, 0x2

    const/16 v2, 0x3e80

    .line 1154
    invoke-static {v2, v0, v1}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v0

    const/16 v1, 0x800

    .line 1155
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 1156
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 1157
    :cond_1
    new-instance v0, Landroid/media/AudioRecord;

    const/16 v5, 0x10

    const/4 v6, 0x2

    const/4 v3, 0x6

    const/16 v4, 0x3e80

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioRecord;-><init>(IIIII)V

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    .line 1159
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->getAudioSessionId()I

    move-result v0

    .line 1160
    invoke-static {}, Landroid/media/audiofx/NoiseSuppressor;->isAvailable()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 1161
    invoke-static {v0}, Landroid/media/audiofx/NoiseSuppressor;->create(I)Landroid/media/audiofx/NoiseSuppressor;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/media/audiofx/NoiseSuppressor;->setEnabled(Z)I

    .line 1162
    :cond_2
    invoke-static {}, Landroid/media/audiofx/AutomaticGainControl;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1163
    invoke-static {v0}, Landroid/media/audiofx/AutomaticGainControl;->create(I)Landroid/media/audiofx/AutomaticGainControl;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/media/audiofx/AutomaticGainControl;->setEnabled(Z)I

    .line 1164
    :cond_3
    invoke-static {}, Landroid/media/audiofx/AcousticEchoCanceler;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1165
    invoke-static {v0}, Landroid/media/audiofx/AcousticEchoCanceler;->create(I)Landroid/media/audiofx/AcousticEchoCanceler;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/media/audiofx/AcousticEchoCanceler;->setEnabled(Z)I

    .line 1167
    :cond_4
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->getState()I

    move-result v0

    if-eq v0, v2, :cond_5

    return-void

    .line 1168
    :cond_5
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->startRecording()V

    .line 1169
    iput-boolean v2, p0, Lcom/spark/BaseAssistantActivity;->isRecordingThreadRunning:Z

    .line 1170
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda12;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startGoogleListening()V
    .locals 2

    .line 1025
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAgentRunning:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isGoogleListening:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1026
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda27;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private startGoogleSpeechEngine()V
    .locals 3

    .line 946
    invoke-static {p0}, Landroid/speech/SpeechRecognizer;->isRecognitionAvailable(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 947
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 948
    const-string v0, "\u0633\u0631\u0648\u06cc\u0633 \u062a\u0634\u062e\u06cc\u0635 \u0635\u062f\u0627\u06cc \u06af\u0648\u06af\u0644 \u062f\u0631 \u062f\u0633\u062a\u06af\u0627\u0647 \u0641\u0639\u0627\u0644 \u0646\u06cc\u0633\u062a. \u0627\u0632 \u0648\u0633\u06a9 \u0627\u0633\u062a\u0641\u0627\u062f\u0647 \u0645\u06cc\u200c\u0634\u0648\u062f."

    goto :goto_0

    .line 949
    :cond_0
    const-string v0, "Google speech recognition is unavailable. Using Vosk instead."

    .line 947
    :goto_0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 949
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 950
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startVoskEngine()V

    return-void

    .line 953
    :cond_1
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->initialWaitForWakeWord()Z

    move-result v0

    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 954
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->statusIndicator:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 955
    :cond_2
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->tvUserText:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 956
    :cond_3
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->updateUserPrompt()V

    .line 957
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->initGoogleRecognizer()V

    .line 958
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->owwReady:Z

    if-eqz v0, :cond_4

    .line 959
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startContinuousAudioLoop()V

    goto :goto_1

    .line 961
    :cond_4
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startGoogleListening()V

    :goto_1
    return-void
.end method

.method private startMusicSearch(Lorg/json/JSONObject;)V
    .locals 5

    .line 1578
    const-string v0, "query"

    const-string v1, ""

    .line 1580
    :try_start_0
    const-string v2, "data"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1582
    const-string v3, "title"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1583
    :try_start_1
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    goto :goto_0

    :cond_0
    move-object v3, v1

    .line 1585
    :cond_1
    :goto_0
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "param"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move-object v3, v1

    :catch_1
    :cond_2
    :goto_1
    if-eqz v3, :cond_7

    .line 1587
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_3

    .line 1588
    :cond_3
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->musicPanel:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_6

    const/4 v2, 0x0

    .line 1589
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1590
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->musicTitle:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "\u062f\u0631 \u062d\u0627\u0644 \u062c\u0633\u062a\u062c\u0648..."

    goto :goto_2

    :cond_4
    const-string v2, "Searching..."

    :goto_2
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1591
    :cond_5
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->musicArtist:Landroid/widget/TextView;

    if-eqz p1, :cond_6

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1594
    :cond_6
    :try_start_2
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/spark/SparkMusicService;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.spark.music.PLAY_QUERY"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1595
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1596
    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception p1

    .line 1598
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_7
    :goto_3
    return-void
.end method

.method private startTtsPlaybackThread()V
    .locals 2

    .line 779
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 780
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    .line 781
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda36;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startVoiceTimer(ILjava/lang/String;)V
    .locals 9

    .line 1654
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->activeTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 1655
    :cond_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v7

    .line 1656
    new-instance v0, Lcom/spark/BaseAssistantActivity$12;

    int-to-long v1, p1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v3, v1

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    move-object v8, p2

    invoke-direct/range {v1 .. v8}, Lcom/spark/BaseAssistantActivity$12;-><init>(Lcom/spark/BaseAssistantActivity;JJZLjava/lang/String;)V

    .line 1661
    invoke-virtual {v0}, Lcom/spark/BaseAssistantActivity$12;->start()Landroid/os/CountDownTimer;

    move-result-object p1

    iput-object p1, p0, Lcom/spark/BaseAssistantActivity;->activeTimer:Landroid/os/CountDownTimer;

    return-void
.end method

.method private startVoskEngine()V
    .locals 2

    .line 1099
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->statusIndicator:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1100
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1101
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->statusIndicator:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u062f\u0631 \u062d\u0627\u0644 \u0622\u0645\u0627\u062f\u0647\u200c\u0633\u0627\u0632\u06cc \u0645\u062f\u0644 \u0635\u0648\u062a\u06cc..."

    goto :goto_0

    :cond_0
    const-string v1, "Preparing speech model..."

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1103
    :cond_1
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->initialWaitForWakeWord()Z

    move-result v0

    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 1104
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda11;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private stopAllListening()V
    .locals 1

    .line 1088
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    .line 1090
    :try_start_0
    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->stopListening()V

    .line 1091
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    .line 1093
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isGoogleListening:Z

    :cond_0
    const/4 v0, 0x0

    .line 1095
    iput v0, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    return-void
.end method

.method private stopAudio()V
    .locals 3

    .line 1956
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->helpVisualizer:Landroid/media/audiofx/Visualizer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    .line 1957
    :try_start_0
    invoke-virtual {v0, v2}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1958
    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->helpVisualizer:Landroid/media/audiofx/Visualizer;

    invoke-virtual {v0}, Landroid/media/audiofx/Visualizer;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1959
    :catch_1
    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->helpVisualizer:Landroid/media/audiofx/Visualizer;

    .line 1961
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->helpSound:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    .line 1963
    :try_start_2
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->helpSound:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 1964
    :cond_1
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->helpSound:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 1966
    :catch_2
    iput-object v1, p0, Lcom/spark/BaseAssistantActivity;->helpSound:Landroid/media/MediaPlayer;

    :cond_2
    return-void
.end method

.method private static stripDiacritics(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 657
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 658
    :cond_0
    const-string v1, "[\\u064B-\\u065F\\u0670\\u0640\\u06D6-\\u06ED]"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private triggerBargeIn()V
    .locals 3

    .line 1237
    iget v0, p0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 1238
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    .line 1239
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->ttsChunkQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->clear()V

    .line 1240
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->speechQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->clear()V

    .line 1241
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->audioTrack:Landroid/media/AudioTrack;

    if-eqz v1, :cond_1

    .line 1242
    :try_start_0
    invoke-virtual {v1}, Landroid/media/AudioTrack;->pause()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1243
    :catch_0
    :try_start_1
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v1}, Landroid/media/AudioTrack;->flush()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1244
    :catch_1
    :try_start_2
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v1}, Landroid/media/AudioTrack;->play()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 1246
    :catch_2
    :cond_1
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isSpeakingItemActive:Z

    .line 1247
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    const-wide/16 v1, 0x0

    .line 1248
    iput-wide v1, p0, Lcom/spark/BaseAssistantActivity;->micLockUntilTimestamp:J

    .line 1249
    iput-wide v1, p0, Lcom/spark/BaseAssistantActivity;->expectedTtsEndTime:J

    const/4 v1, 0x0

    .line 1250
    iput v1, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 1251
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 1252
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->followUpActive:Z

    .line 1253
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/spark/BaseAssistantActivity;->followUpTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1254
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->setAiState(I)V

    .line 1255
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->updateUserPrompt()V

    .line 1256
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    if-eqz v0, :cond_2

    :try_start_3
    invoke-virtual {v0}, Lorg/vosk/Recognizer;->reset()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 1257
    :catch_3
    :cond_2
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "stt_engine"

    const-string v2, "vosk"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "google"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startGoogleListening()V

    :cond_3
    return-void
.end method

.method private unmuteSystemBeep()V
    .locals 4

    .line 1073
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    .line 1074
    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isMutedForGoogle:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    const/16 v2, 0x64

    const/4 v3, 0x0

    .line 1076
    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    const/4 v1, 0x5

    .line 1077
    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 1082
    iput-boolean v3, p0, Lcom/spark/BaseAssistantActivity;->isMutedForGoogle:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private unzipStreamSafely(Ljava/io/InputStream;Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1986
    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 p1, 0x2000

    .line 1988
    :try_start_0
    new-array p1, p1, [B

    .line 1989
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 1990
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1991
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1992
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    goto :goto_2

    .line 1994
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1995
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 1996
    :cond_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1998
    :goto_1
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    const/4 v3, 0x0

    invoke-virtual {v1, p1, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 1999
    :cond_2
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 2001
    :goto_2
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1996
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 2003
    :cond_3
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V

    return-void

    :catchall_2
    move-exception p1

    .line 1986
    :try_start_5
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p1
.end method

.method private updateMusicPanel(Landroid/content/Intent;)V
    .locals 7

    .line 319
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicPanel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 320
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 321
    const-string v0, "title"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 322
    const-string v2, "artist"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 323
    const-string v3, "artwork"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 324
    const-string v4, "playing"

    invoke-virtual {p1, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    .line 325
    const-string v5, "position"

    invoke-virtual {p1, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 326
    const-string v6, "duration"

    invoke-virtual {p1, v6, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 327
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->musicTitle:Landroid/widget/TextView;

    const-string v6, ""

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v6

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 328
    :cond_2
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicArtist:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    move-object v2, v6

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 329
    :cond_4
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->btnMusicPlayPause:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    if-eqz v4, :cond_5

    const-string v1, "\u23f8"

    goto :goto_2

    :cond_5
    const-string v1, "\u25b6"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 330
    :cond_6
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicTotalTime:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    if-lez p1, :cond_7

    div-int/lit16 v1, p1, 0x3e8

    invoke-direct {p0, v1}, Lcom/spark/BaseAssistantActivity;->formatTime(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    :cond_7
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->musicSeeking:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicSeek:Landroid/widget/SeekBar;

    if-eqz v0, :cond_8

    if-lez p1, :cond_8

    .line 332
    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 333
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->musicSeek:Landroid/widget/SeekBar;

    invoke-virtual {p1, v5}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 335
    :cond_8
    iget-boolean p1, p0, Lcom/spark/BaseAssistantActivity;->musicSeeking:Z

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->musicCurrentTime:Landroid/widget/TextView;

    if-eqz p1, :cond_9

    div-int/lit16 v5, v5, 0x3e8

    invoke-direct {p0, v5}, Lcom/spark/BaseAssistantActivity;->formatTime(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    :cond_9
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->musicCover:Landroid/widget/ImageView;

    if-eqz p1, :cond_a

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a

    .line 337
    :try_start_0
    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicCover:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_a
    return-void
.end method


# virtual methods
.method protected animateTextChange(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p2, :cond_3

    .line 533
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 541
    :cond_1
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p1}, Landroid/widget/TextView;->getAlpha()F

    move-result v1

    const v2, 0x3f4ccccd    # 0.8f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x0

    .line 544
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 545
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, -0x3ea00000    # -14.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f75c28f    # 0.96f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x8c

    .line 546
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 547
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda43;

    invoke-direct {v1, p1, p2}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda43;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 548
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 557
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 534
    :cond_3
    :goto_0
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/high16 v0, -0x3e900000    # -15.0f

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v0, 0xb4

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance v0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda42;

    invoke-direct {v0, p1}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda42;-><init>(Landroid/widget/TextView;)V

    .line 535
    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 538
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method protected applyHeyBackgroundState(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 2283
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->maybeRequestOverlayPermission()V

    .line 2284
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->startVoiceService()V

    .line 2285
    const-string p1, "com.spark.ASSISTANT_FG"

    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->notifyVoiceService(Ljava/lang/String;)V

    goto :goto_0

    .line 2287
    :cond_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->stopVoiceService()V

    :goto_0
    return-void
.end method

.method protected applyLanguageTexts()V
    .locals 3

    .line 413
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v0

    .line 414
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->textview2:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_0

    const-string v2, "\u062f\u0633\u062a\u06cc\u0627\u0631"

    goto :goto_0

    :cond_0
    const-string v2, "Assistant"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 415
    :cond_1
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->textview_skip:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    if-eqz v0, :cond_2

    const-string v2, "\u0631\u062f \u06a9\u0631\u062f\u0646 \u0622\u0645\u0648\u0632\u0634"

    goto :goto_1

    :cond_2
    const-string v2, "Skip Tutorial"

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 416
    :cond_3
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->textview8:Landroid/widget/TextView;

    if-eqz v1, :cond_5

    if-eqz v0, :cond_4

    const-string v2, "\u0631\u0627\u0647\u0646\u0645\u0627"

    goto :goto_2

    :cond_4
    const-string v2, "Guide"

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 417
    :cond_5
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->textview10:Landroid/widget/TextView;

    if-eqz v1, :cond_7

    if-eqz v0, :cond_6

    const-string v2, "\u062a\u0646\u0638\u06cc\u0645\u0627\u062a"

    goto :goto_3

    :cond_6
    const-string v2, "Settings"

    :goto_3
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 418
    :cond_7
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->textview9:Landroid/widget/TextView;

    if-eqz v1, :cond_9

    if-eqz v0, :cond_8

    const-string v2, "\u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u0647\u0627"

    goto :goto_4

    :cond_8
    const-string v2, "Permissions"

    :goto_4
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 419
    :cond_9
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->textview3:Landroid/widget/TextView;

    if-eqz v1, :cond_b

    if-eqz v0, :cond_a

    const-string v0, "\u0645\u0646\u0648"

    goto :goto_5

    :cond_a
    const-string v0, "Menu"

    :goto_5
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 420
    :cond_b
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "hey"

    const-string v2, "false"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->updateHeyUI(Z)V

    .line 421
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->updateUserPrompt()V

    return-void
.end method

.method protected beginCommandListeningFromWake()V
    .locals 2

    const/4 v0, 0x0

    .line 2246
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 2247
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    .line 2248
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->resumeMicForForeground()V

    .line 2249
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda44;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2250
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->speakWakeAck()V

    return-void
.end method

.method protected bindViews()V
    .locals 1

    .line 260
    sget v0, Lcom/spark/R$id;->rootLayout:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->rootLayout:Landroid/view/ViewGroup;

    .line 261
    sget v0, Lcom/spark/R$id;->ballContainer:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->ballContainer:Landroid/widget/FrameLayout;

    .line 262
    sget v0, Lcom/spark/R$id;->videoBall:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->videoBall:Landroid/view/TextureView;

    .line 263
    sget v0, Lcom/spark/R$id;->tvAiText:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->tvAiText:Landroid/widget/TextView;

    .line 264
    sget v0, Lcom/spark/R$id;->tvUserText:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->tvUserText:Landroid/widget/TextView;

    .line 265
    sget v0, Lcom/spark/R$id;->statusIndicator:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->statusIndicator:Landroid/widget/TextView;

    .line 266
    sget v0, Lcom/spark/R$id;->textview_skip:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview_skip:Landroid/widget/TextView;

    .line 267
    sget v0, Lcom/spark/R$id;->textview2:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview2:Landroid/widget/TextView;

    .line 268
    sget v0, Lcom/spark/R$id;->textview5:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview5:Landroid/widget/TextView;

    .line 269
    sget v0, Lcom/spark/R$id;->textview3:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview3:Landroid/widget/TextView;

    .line 270
    sget v0, Lcom/spark/R$id;->textview8:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview8:Landroid/widget/TextView;

    .line 271
    sget v0, Lcom/spark/R$id;->textview10:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview10:Landroid/widget/TextView;

    .line 272
    sget v0, Lcom/spark/R$id;->textview9:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview9:Landroid/widget/TextView;

    .line 273
    sget v0, Lcom/spark/R$id;->Settings:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->layoutSettings:Landroid/view/View;

    .line 274
    sget v0, Lcom/spark/R$id;->musicPanel:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicPanel:Landroid/widget/LinearLayout;

    .line 275
    sget v0, Lcom/spark/R$id;->musicTitle:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicTitle:Landroid/widget/TextView;

    .line 276
    sget v0, Lcom/spark/R$id;->musicArtist:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicArtist:Landroid/widget/TextView;

    .line 277
    sget v0, Lcom/spark/R$id;->musicCover:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicCover:Landroid/widget/ImageView;

    .line 278
    sget v0, Lcom/spark/R$id;->musicCurrentTime:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicCurrentTime:Landroid/widget/TextView;

    .line 279
    sget v0, Lcom/spark/R$id;->musicTotalTime:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicTotalTime:Landroid/widget/TextView;

    .line 280
    sget v0, Lcom/spark/R$id;->btnMusicPlayPause:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->btnMusicPlayPause:Landroid/widget/TextView;

    .line 281
    sget v0, Lcom/spark/R$id;->btnMusicNext:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->btnMusicNext:Landroid/widget/TextView;

    .line 282
    sget v0, Lcom/spark/R$id;->btnMusicPrev:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->btnMusicPrev:Landroid/widget/TextView;

    .line 283
    sget v0, Lcom/spark/R$id;->btnCloseMusic:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->btnCloseMusic:Landroid/widget/TextView;

    .line 284
    sget v0, Lcom/spark/R$id;->musicSeek:I

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicSeek:Landroid/widget/SeekBar;

    .line 285
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->setupMusicControls()V

    .line 286
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->setupClickListeners()V

    return-void
.end method

.method protected checkBackgroundExecutionSettings()V
    .locals 3

    const-string v0, "package:"

    .line 2106
    const-string v1, "power"

    invoke-virtual {p0, v1}, Lcom/spark/BaseAssistantActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    if-eqz v1, :cond_1

    .line 2107
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2108
    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->hasPromptedBatteryThisSession:Z

    if-nez v1, :cond_1

    const/4 v1, 0x1

    .line 2109
    iput-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->hasPromptedBatteryThisSession:Z

    .line 2110
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2111
    const-string v2, "\u0644\u0637\u0641\u0627\u064b \u0645\u0635\u0631\u0641 \u0628\u0627\u062a\u0631\u06cc \u0631\u0627 \u0631\u0648\u06cc \u0628\u062f\u0648\u0646 \u0645\u062d\u062f\u0648\u062f\u06cc\u062a \u0642\u0631\u0627\u0631 \u062f\u0647\u06cc\u062f"

    goto :goto_0

    .line 2112
    :cond_0
    const-string v2, "Please set battery usage to Unrestricted"

    .line 2110
    :goto_0
    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 2112
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 2114
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2115
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 2116
    invoke-virtual {p0, v1}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 2119
    :catch_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_1
    return-void

    .line 2126
    :cond_1
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->checkXiaomiAutostart()V

    return-void
.end method

.method protected checkNotificationAccessPermission()V
    .locals 2

    .line 2093
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enabled_notification_listeners"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2094
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 2095
    :cond_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2096
    const-string v0, "\u0644\u0637\u0641\u0627\u064b \u062f\u0633\u062a\u0631\u0633\u06cc \u062e\u0648\u0627\u0646\u062f\u0646 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627 \u0631\u0627 \u0628\u0631\u0627\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9 \u0641\u0639\u0627\u0644 \u06a9\u0646\u06cc\u062f"

    goto :goto_0

    .line 2097
    :cond_1
    const-string v0, "Please enable notification access for Spark"

    :goto_0
    const/4 v1, 0x1

    .line 2095
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 2097
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2099
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method protected checkPermissionsAndProceed()V
    .locals 10

    .line 1842
    const-string v8, "android.permission.READ_CONTACTS"

    const-string v9, "android.permission.POST_NOTIFICATIONS"

    const-string v0, "android.permission.RECORD_AUDIO"

    const-string v1, "android.permission.CALL_PHONE"

    const-string v2, "android.permission.SEND_SMS"

    const-string v3, "android.permission.ANSWER_PHONE_CALLS"

    const-string v4, "android.permission.READ_PHONE_STATE"

    const-string v5, "android.permission.READ_CALL_LOG"

    const-string v6, "android.permission.RECEIVE_SMS"

    const-string v7, "android.permission.READ_SMS"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    .line 1854
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0xa

    if-ge v3, v4, :cond_1

    .line 1855
    aget-object v4, v0, v3

    .line 1856
    invoke-static {p0, v4}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1858
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1859
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->startFlow()V

    goto :goto_1

    .line 1861
    :cond_2
    new-array v0, v2, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/16 v1, 0x1389

    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :goto_1
    return-void
.end method

.method protected initAudioTrack()V
    .locals 8

    const/16 v2, 0x5dc0

    const/4 v0, 0x4

    const/4 v1, 0x2

    .line 562
    invoke-static {v2, v0, v1}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v0

    .line 563
    new-instance v7, Landroid/media/AudioTrack;

    mul-int/lit8 v5, v0, 0x2

    const/4 v6, 0x1

    const/4 v1, 0x3

    const/4 v3, 0x4

    const/4 v4, 0x2

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    iput-object v7, p0, Lcom/spark/BaseAssistantActivity;->audioTrack:Landroid/media/AudioTrack;

    .line 564
    invoke-virtual {v7}, Landroid/media/AudioTrack;->play()V

    return-void
.end method

.method protected initData()V
    .locals 4

    .line 376
    const-string v0, "sh"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/spark/BaseAssistantActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    .line 377
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->initialWaitForWakeWord()Z

    move-result v0

    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 378
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "login"

    const-string v2, "true"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 379
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->applyLanguageTexts()V

    .line 380
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "hey"

    const-string v3, "false"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->updateHeyUI(Z)V

    return-void
.end method

.method protected initOkHttpAndSocket()V
    .locals 3

    .line 568
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->okHttpClient:Lokhttp3/OkHttpClient;

    .line 569
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    const-string v1, "wss://sparktts.litebase.ir/"

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 570
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->okHttpClient:Lokhttp3/OkHttpClient;

    new-instance v2, Lcom/spark/BaseAssistantActivity$5;

    invoke-direct {v2, p0}, Lcom/spark/BaseAssistantActivity$5;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v1, v0, v2}, Lokhttp3/OkHttpClient;->newWebSocket(Lokhttp3/Request;Lokhttp3/WebSocketListener;)Lokhttp3/WebSocket;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->ttsWebSocket:Lokhttp3/WebSocket;

    return-void
.end method

.method protected initialWaitForWakeWord()Z
    .locals 3

    .line 194
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "hey"

    const-string v2, "false"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected isChatPersian()Z
    .locals 3

    .line 190
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "c_language"

    const-string v2, "fa-IR"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fa"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method protected isUiPersian()Z
    .locals 3

    .line 186
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "s_language"

    const-string v2, "persian"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$executeAssistantAction$32$com-spark-BaseAssistantActivity()V
    .locals 4

    .line 0
    const-string v0, "https://litebase.ir/assistant/pay.php?serial="

    .line 1360
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->tvAiText:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    .line 1361
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1362
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->tvAiText:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\u0627\u0634\u062a\u0631\u0627\u06a9 \u0634\u0645\u0627 \u0628\u0647 \u067e\u0627\u06cc\u0627\u0646 \u0631\u0633\u06cc\u062f\u0647 \u0627\u0633\u062a"

    goto :goto_0

    :cond_0
    const-string v2, "Your subscription has expired"

    :goto_0
    invoke-virtual {p0, v1, v2}, Lcom/spark/BaseAssistantActivity;->animateTextChange(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 1365
    :cond_1
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v2, "serial"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1366
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v0, 0x10000000

    .line 1367
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1368
    invoke-virtual {p0, v1}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1370
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1372
    :goto_1
    sget v0, Lcom/spark/R$raw;->nosub:I

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda48;

    invoke-direct {v1}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda48;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/spark/BaseAssistantActivity;->playAudioResource(ILjava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$executeAssistantAction$33$com-spark-BaseAssistantActivity(Ljava/lang/String;)V
    .locals 1

    .line 1385
    invoke-static {}, Lcom/spark/SparkAccessibilityService;->getInstance()Lcom/spark/SparkAccessibilityService;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1386
    invoke-direct {p0, v0, p1}, Lcom/spark/BaseAssistantActivity;->startAgentTaskFlow(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$handleVoskPartial$30$com-spark-BaseAssistantActivity(Ljava/lang/String;)V
    .locals 1

    .line 1274
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->tvUserText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$initOwwWake$0$com-spark-BaseAssistantActivity()V
    .locals 4

    .line 213
    :try_start_0
    new-instance v0, Lcom/spark/OpenWakeWordDetector;

    const-string v1, "hey_spark.onnx"

    new-instance v2, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda51;

    invoke-direct {v2, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda51;-><init>(Lcom/spark/BaseAssistantActivity;)V

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-direct {v0, p0, v1, v3, v2}, Lcom/spark/OpenWakeWordDetector;-><init>(Landroid/content/Context;Ljava/lang/String;FLcom/spark/OpenWakeWordDetector$Listener;)V

    .line 214
    invoke-virtual {v0}, Lcom/spark/OpenWakeWordDetector;->init()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 215
    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->owwDetector:Lcom/spark/OpenWakeWordDetector;

    const/4 v0, 0x1

    .line 216
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->owwReady:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 219
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method synthetic lambda$maybeHandleLaunchAlert$40$com-spark-BaseAssistantActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 2200
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 2201
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    .line 2202
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->resumeMicForForeground()V

    .line 2203
    invoke-virtual/range {p0 .. p5}, Lcom/spark/BaseAssistantActivity;->presentIncomingAlert(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$17$com-spark-BaseAssistantActivity()V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 691
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    .line 692
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ttsChunkQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->clear()V

    .line 693
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->speechQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 694
    iput v0, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 695
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda47;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda47;-><init>(Lcom/spark/BaseAssistantActivity;)V

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 697
    :cond_0
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->onAllSpeechFinished()V

    :goto_0
    return-void
.end method

.method synthetic lambda$new$18$com-spark-BaseAssistantActivity()V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 702
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->followUpActive:Z

    .line 703
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "hey"

    const-string v2, "false"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 704
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 705
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->updateUserPrompt()V

    .line 706
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "stt_engine"

    const-string v2, "vosk"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "google"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 707
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->stopAllListening()V

    .line 708
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->owwReady:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startContinuousAudioLoop()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAllSpeechFinished$19$com-spark-BaseAssistantActivity()V
    .locals 7

    .line 0
    const/4 v0, 0x0

    .line 716
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isSpeakingItemActive:Z

    .line 717
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    const/4 v1, 0x0

    .line 718
    iput v1, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 719
    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->pendingClose:Z

    if-eqz v1, :cond_0

    .line 720
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->pendingClose:Z

    .line 721
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->releaseMicForBackground()V

    .line 722
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->finish()V

    return-void

    .line 725
    :cond_0
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->setAiState(I)V

    .line 726
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v2, "hey"

    const-string v3, "false"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 727
    iget-object v4, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v5, "feat_continuous"

    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v1, :cond_1

    if-nez v4, :cond_1

    .line 729
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    const/4 v1, 0x1

    .line 730
    iput-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->followUpActive:Z

    .line 731
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/spark/BaseAssistantActivity;->followUpTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 732
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/spark/BaseAssistantActivity;->followUpTimeoutRunnable:Ljava/lang/Runnable;

    const-wide/16 v5, 0x1f40

    invoke-virtual {v1, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 734
    :cond_1
    iput-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 735
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->followUpActive:Z

    .line 737
    :goto_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->updateUserPrompt()V

    .line 738
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->videoBall:Landroid/view/TextureView;

    if-eqz v1, :cond_2

    const/high16 v4, 0x3f800000    # 1.0f

    .line 739
    invoke-virtual {v1, v4}, Landroid/view/TextureView;->setScaleX(F)V

    .line 740
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->videoBall:Landroid/view/TextureView;

    invoke-virtual {v1, v4}, Landroid/view/TextureView;->setScaleY(F)V

    .line 742
    :cond_2
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v4, "stt_engine"

    const-string v5, "vosk"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "google"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 743
    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->owwReady:Z

    if-eqz v1, :cond_3

    .line 744
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startContinuousAudioLoop()V

    goto :goto_1

    .line 746
    :cond_3
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startGoogleListening()V

    goto :goto_1

    .line 748
    :cond_4
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    if-eqz v1, :cond_5

    .line 749
    invoke-virtual {v1}, Lorg/vosk/Recognizer;->reset()V

    .line 751
    :cond_5
    :goto_1
    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->pendingMyketReview:Z

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v4, "myket_review_done"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 752
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->pendingMyketReview:Z

    .line 753
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 754
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 756
    const-string v0, "\u0631\u0627\u0633\u062a\u06cc\u060c \u0627\u06af\u0647 \u0627\u0632 \u0627\u0633\u067e\u0627\u0631\u06a9 \u0631\u0627\u0636\u06cc \u0628\u0648\u062f\u06cc \u062e\u06cc\u0644\u06cc \u062e\u0648\u0634\u062d\u0627\u0644\u0645 \u0645\u06cc\u200c\u06a9\u0646\u06cc \u0627\u06af\u0647 \u062a\u0648\u06cc \u0645\u0627\u06cc\u06a9\u062a \u0628\u0647\u0645 \u067e\u0646\u062c \u0633\u062a\u0627\u0631\u0647 \u0628\u062f\u06cc \u0648 \u06cc\u0647 \u0646\u0638\u0631 \u0642\u0634\u0646\u06af \u0628\u0646\u0648\u06cc\u0633\u06cc\u061b \u0627\u06cc\u0646 \u0628\u0631\u0627\u0645 \u062e\u06cc\u0644\u06cc \u0627\u0631\u0632\u0634 \u062f\u0627\u0631\u0647 \u0648 \u06a9\u0645\u06a9\u0645 \u0645\u06cc\u200c\u06a9\u0646\u0647 \u0628\u0647\u062a\u0631 \u0628\u0634\u0645."

    goto :goto_2

    .line 757
    :cond_6
    const-string v0, "By the way, if you\'re happy with Spark, it would mean a lot if you gave me five stars and a nice review on Myket. It really helps me grow."

    .line 755
    :goto_2
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    .line 758
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda34;-><init>(Lcom/spark/BaseAssistantActivity;)V

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7
    return-void
.end method

.method synthetic lambda$onInAppWake$1$com-spark-BaseAssistantActivity()V
    .locals 3

    .line 226
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-eqz v0, :cond_0

    return-void

    .line 227
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "voice_mode"

    const-string v2, "all"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "owner"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 228
    invoke-static {p0}, Lcom/spark/OpenWakeWordDetector;->loadProfile(Landroid/content/Context;)[F

    move-result-object v0

    .line 229
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->owwDetector:Lcom/spark/OpenWakeWordDetector;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/spark/OpenWakeWordDetector;->getLastWakeEmbedding()[F

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    .line 231
    invoke-static {v1, v0}, Lcom/spark/OpenWakeWordDetector;->cosine([F[F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {p0, v1}, Lcom/spark/OpenWakeWordDetector;->loadProfileThreshold(Landroid/content/Context;F)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x0

    .line 235
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 236
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->followUpActive:Z

    .line 237
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->followUpTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const v0, 0x3ecccccd    # 0.4f

    .line 238
    iput v0, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 239
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    if-eqz v0, :cond_3

    :try_start_0
    invoke-virtual {v0}, Lorg/vosk/Recognizer;->reset()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 240
    :catch_0
    :cond_3
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->updateUserPrompt()V

    .line 241
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->speakWakeAck()V

    return-void
.end method

.method synthetic lambda$playAudioResource$39$com-spark-BaseAssistantActivity(Ljava/lang/Runnable;Landroid/media/MediaPlayer;)V
    .locals 0

    .line 1916
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->stopAudio()V

    if-eqz p1, :cond_0

    .line 1917
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method synthetic lambda$playTutorialAudioSequence$35$com-spark-BaseAssistantActivity()V
    .locals 3

    .line 1882
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.VOICE_INPUT_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1884
    :catch_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "help"

    const-string v2, "true"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1885
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview_skip:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    const/4 v0, 0x0

    .line 1886
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    const/4 v1, 0x0

    .line 1887
    iput v1, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 1888
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->setAiState(I)V

    const/4 v0, 0x1

    .line 1889
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->setMenuButtonsEnabled(Z)V

    .line 1890
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->startSelectedSttEngine()V

    return-void
.end method

.method synthetic lambda$playTutorialAudioSequence$36$com-spark-BaseAssistantActivity()V
    .locals 2

    .line 1880
    sget v0, Lcom/spark/R$raw;->set:I

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda21;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-direct {p0, v0, v1}, Lcom/spark/BaseAssistantActivity;->playAudioResource(ILjava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$playTutorialAudioSequence$37$com-spark-BaseAssistantActivity()V
    .locals 2

    .line 1879
    sget v0, Lcom/spark/R$raw;->free:I

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda50;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-direct {p0, v0, v1}, Lcom/spark/BaseAssistantActivity;->playAudioResource(ILjava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$processSpokenText$21$com-spark-BaseAssistantActivity(Ljava/lang/String;)V
    .locals 1

    .line 936
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->tvUserText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$restartGoogleListeningDelayed$24$com-spark-BaseAssistantActivity()V
    .locals 1

    .line 1051
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAgentRunning:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startGoogleListening()V

    :cond_0
    return-void
.end method

.method synthetic lambda$setAiState$15$com-spark-BaseAssistantActivity(I)V
    .locals 2

    .line 638
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ballVideoPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 640
    :try_start_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ballVideoPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const p1, 0x3f99999a    # 1.2f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    .line 641
    :goto_0
    invoke-virtual {v0, p1}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    .line 642
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->ballVideoPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method synthetic lambda$setMenuButtonsEnabled$38$com-spark-BaseAssistantActivity(Z)V
    .locals 4

    .line 1898
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview3:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3eb33333    # 0.35f

    if-eqz v0, :cond_1

    .line 1899
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1900
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview3:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1902
    :cond_1
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview5:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 1903
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1904
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview5:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    :cond_3
    return-void
.end method

.method synthetic lambda$setupClickListeners$10$com-spark-BaseAssistantActivity(Landroid/view/View;)V
    .locals 1

    .line 354
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/spark/PermissionsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$11$com-spark-BaseAssistantActivity(Landroid/view/View;)V
    .locals 3

    .line 356
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v0, "false"

    const-string v1, "hey"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 357
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 358
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->updateHeyUI(Z)V

    .line 359
    iput-boolean p1, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    .line 360
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->updateUserPrompt()V

    .line 361
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->applyHeyBackgroundState(Z)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$12$com-spark-BaseAssistantActivity(Landroid/view/View;)V
    .locals 2

    .line 364
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->stopAudio()V

    .line 365
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "help"

    const-string v1, "true"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "login"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 366
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity;->textview_skip:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 p1, 0x0

    .line 367
    iput-boolean p1, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    const/4 v0, 0x0

    .line 368
    iput v0, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 369
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->setAiState(I)V

    const/4 p1, 0x1

    .line 370
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->setMenuButtonsEnabled(Z)V

    .line 371
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->startSelectedSttEngine()V

    return-void
.end method

.method synthetic lambda$setupClickListeners$7$com-spark-BaseAssistantActivity(Landroid/view/View;)V
    .locals 0

    .line 342
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->toggleMenu()V

    return-void
.end method

.method synthetic lambda$setupClickListeners$8$com-spark-BaseAssistantActivity(Landroid/view/View;)V
    .locals 1

    .line 344
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/spark/GuideActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    .line 345
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->finish()V

    return-void
.end method

.method synthetic lambda$setupClickListeners$9$com-spark-BaseAssistantActivity(Landroid/view/View;)V
    .locals 2

    .line 348
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/spark/WelcomeActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 349
    const-string v0, "slide"

    const-string v1, "settings"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 350
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V

    .line 351
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->finish()V

    return-void
.end method

.method synthetic lambda$setupMusicControls$3$com-spark-BaseAssistantActivity(Landroid/view/View;)V
    .locals 0

    .line 290
    const-string p1, "com.spark.music.TOGGLE"

    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->sendMusicAction(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupMusicControls$4$com-spark-BaseAssistantActivity(Landroid/view/View;)V
    .locals 0

    .line 291
    const-string p1, "com.spark.music.NEXT"

    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->sendMusicAction(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupMusicControls$5$com-spark-BaseAssistantActivity(Landroid/view/View;)V
    .locals 0

    .line 292
    const-string p1, "com.spark.music.PREV"

    invoke-direct {p0, p1}, Lcom/spark/BaseAssistantActivity;->sendMusicAction(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupMusicControls$6$com-spark-BaseAssistantActivity(Landroid/view/View;)V
    .locals 0

    .line 293
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->stopMusic()V

    return-void
.end method

.method synthetic lambda$speakOut$16$com-spark-BaseAssistantActivity(Ljava/lang/String;)V
    .locals 2

    .line 651
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->speechQueue:Ljava/util/Queue;

    new-instance v1, Lcom/spark/BaseAssistantActivity$SpeechItem;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/spark/BaseAssistantActivity$SpeechItem;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 652
    iget-boolean p1, p0, Lcom/spark/BaseAssistantActivity;->isSpeakingItemActive:Z

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->playNextSpeechItem()V

    :cond_0
    return-void
.end method

.method synthetic lambda$speakWakeAck$2$com-spark-BaseAssistantActivity()V
    .locals 1

    .line 253
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isSpeakingItemActive:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->speechQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 254
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->finishSpeakingRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method synthetic lambda$startContinuousAudioLoop$29$com-spark-BaseAssistantActivity()V
    .locals 12

    .line 0
    const/16 v0, 0x800

    .line 1171
    new-array v1, v0, [B

    .line 1172
    iget-object v2, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v3, "feat_barge"

    const-string v4, "true"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "false"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    .line 1174
    :cond_0
    :goto_0
    iget-boolean v5, p0, Lcom/spark/BaseAssistantActivity;->isRecordingThreadRunning:Z

    if-eqz v5, :cond_d

    .line 1175
    iget-object v5, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v5, v1, v3, v0}, Landroid/media/AudioRecord;->read([BII)I

    move-result v5

    if-lez v5, :cond_0

    .line 1177
    iget-boolean v6, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-nez v6, :cond_a

    iget-boolean v6, p0, Lcom/spark/BaseAssistantActivity;->isSpeakingItemActive:Z

    if-nez v6, :cond_a

    iget-boolean v6, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    if-nez v6, :cond_a

    iget-object v6, p0, Lcom/spark/BaseAssistantActivity;->speechQueue:Ljava/util/Queue;

    .line 1178
    invoke-interface {v6}, Ljava/util/Queue;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/spark/BaseAssistantActivity;->micLockUntilTimestamp:J

    cmp-long v6, v6, v8

    if-gez v6, :cond_1

    goto/16 :goto_4

    .line 1193
    :cond_1
    div-int/lit8 v6, v5, 0x2

    const-wide/16 v7, 0x0

    move v9, v3

    :goto_1
    add-int/lit8 v10, v5, -0x1

    if-ge v9, v10, :cond_2

    add-int/lit8 v10, v9, 0x1

    .line 1195
    aget-byte v10, v1, v10

    shl-int/lit8 v10, v10, 0x8

    aget-byte v11, v1, v9

    and-int/lit16 v11, v11, 0xff

    or-int/2addr v10, v11

    int-to-short v10, v10

    int-to-long v10, v10

    mul-long/2addr v10, v10

    add-long/2addr v7, v10

    add-int/lit8 v9, v9, 0x2

    goto :goto_1

    :cond_2
    if-lez v6, :cond_3

    long-to-double v7, v7

    int-to-double v9, v6

    div-double/2addr v7, v9

    .line 1198
    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    goto :goto_2

    :cond_3
    const-wide/16 v7, 0x0

    .line 1199
    :goto_2
    invoke-direct {p0, v7, v8}, Lcom/spark/BaseAssistantActivity;->processLiveAudioAmplitude(D)V

    .line 1200
    iget-object v7, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v8, "stt_engine"

    const-string v9, "vosk"

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "google"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    .line 1201
    iget-boolean v8, p0, Lcom/spark/BaseAssistantActivity;->owwReady:Z

    if-eqz v8, :cond_6

    iget-object v8, p0, Lcom/spark/BaseAssistantActivity;->owwDetector:Lcom/spark/OpenWakeWordDetector;

    if-eqz v8, :cond_6

    if-eqz v7, :cond_4

    iget-boolean v8, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    if-eqz v8, :cond_6

    .line 1203
    :cond_4
    new-array v8, v6, [S

    move v9, v3

    :goto_3
    if-ge v9, v6, :cond_5

    mul-int/lit8 v10, v9, 0x2

    add-int/lit8 v11, v10, 0x1

    .line 1204
    aget-byte v11, v1, v11

    shl-int/lit8 v11, v11, 0x8

    aget-byte v10, v1, v10

    and-int/lit16 v10, v10, 0xff

    or-int/2addr v10, v11

    int-to-short v10, v10

    aput-short v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 1205
    :cond_5
    iget-object v9, p0, Lcom/spark/BaseAssistantActivity;->owwDetector:Lcom/spark/OpenWakeWordDetector;

    invoke-virtual {v9, v8, v6}, Lcom/spark/OpenWakeWordDetector;->feed([SI)V

    .line 1207
    :cond_6
    iget-boolean v6, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    if-eqz v6, :cond_7

    .line 1208
    iget-object v5, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lorg/vosk/Recognizer;->reset()V

    goto/16 :goto_0

    :cond_7
    if-eqz v7, :cond_8

    .line 1210
    iput-boolean v3, p0, Lcom/spark/BaseAssistantActivity;->isRecordingThreadRunning:Z

    goto/16 :goto_0

    .line 1211
    :cond_8
    iget-object v6, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    if-eqz v6, :cond_0

    .line 1212
    invoke-virtual {v6, v1, v5}, Lorg/vosk/Recognizer;->acceptWaveForm([BI)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 1213
    iget-object v5, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    invoke-virtual {v5}, Lorg/vosk/Recognizer;->getResult()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/spark/BaseAssistantActivity;->handleVoskResult(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 1215
    :cond_9
    iget-object v5, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    invoke-virtual {v5}, Lorg/vosk/Recognizer;->getPartialResult()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/spark/BaseAssistantActivity;->handleVoskPartial(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_a
    :goto_4
    if-nez v2, :cond_b

    .line 1180
    iget v6, p0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_b

    iget-boolean v6, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    if-eqz v6, :cond_b

    iget v6, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    const v7, 0x3d75c28f    # 0.06f

    cmpg-float v6, v6, v7

    if-gez v6, :cond_b

    .line 1181
    invoke-direct {p0, v1, v5}, Lcom/spark/BaseAssistantActivity;->bufferRms([BI)D

    move-result-wide v5

    const-wide v7, 0x4091300000000000L    # 1100.0

    cmpl-double v5, v5, v7

    if-lez v5, :cond_b

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x5

    if-lt v4, v5, :cond_c

    .line 1182
    iget-object v4, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v5, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda45;

    invoke-direct {v5, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda45;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_b
    move v4, v3

    .line 1189
    :cond_c
    iget-object v5, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lorg/vosk/Recognizer;->reset()V

    goto/16 :goto_0

    .line 1220
    :cond_d
    :try_start_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1221
    :catch_0
    :cond_e
    :try_start_1
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_f
    const/4 v0, 0x0

    .line 1222
    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    return-void
.end method

.method synthetic lambda$startGoogleListening$22$com-spark-BaseAssistantActivity()V
    .locals 2

    .line 1031
    :try_start_0
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAgentRunning:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    .line 1032
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->googleSpeechIntent:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V

    const/4 v0, 0x1

    .line 1033
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isGoogleListening:Z

    goto :goto_0

    .line 1035
    :cond_0
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->unmuteSystemBeep()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1038
    :catch_0
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->unmuteSystemBeep()V

    const-wide/16 v0, 0xfa

    .line 1039
    invoke-direct {p0, v0, v1}, Lcom/spark/BaseAssistantActivity;->restartGoogleListeningDelayed(J)V

    :goto_0
    return-void
.end method

.method synthetic lambda$startGoogleListening$23$com-spark-BaseAssistantActivity()V
    .locals 4

    .line 1028
    :try_start_0
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->muteSystemBeep()V

    .line 1029
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda37;-><init>(Lcom/spark/BaseAssistantActivity;)V

    const-wide/16 v2, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1043
    :catch_0
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->unmuteSystemBeep()V

    :goto_0
    return-void
.end method

.method synthetic lambda$startTtsPlaybackThread$20$com-spark-BaseAssistantActivity()V
    .locals 10

    .line 783
    :catch_0
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    .line 785
    :try_start_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ttsChunkQueue:Ljava/util/concurrent/BlockingQueue;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x320

    invoke-interface {v0, v3, v4, v2}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 787
    iget-wide v3, p0, Lcom/spark/BaseAssistantActivity;->expectedTtsEndTime:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x32

    cmp-long v0, v3, v5

    if-lez v0, :cond_1

    const-wide/16 v0, 0x64

    .line 789
    :try_start_1
    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 792
    :cond_1
    :try_start_2
    iget v0, p0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    .line 793
    iput v2, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 794
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/spark/BaseAssistantActivity;->finishSpeakingRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5

    .line 799
    :cond_2
    :goto_1
    array-length v3, v0

    if-ge v1, v3, :cond_0

    .line 800
    array-length v3, v0

    sub-int/2addr v3, v1

    const/16 v4, 0x3c0

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 802
    div-int/lit8 v4, v3, 0x2

    const-wide/16 v5, 0x0

    move v7, v1

    :goto_2
    add-int v8, v1, v3

    add-int/lit8 v8, v8, -0x1

    if-ge v7, v8, :cond_3

    add-int/lit8 v8, v7, 0x1

    .line 804
    aget-byte v8, v0, v8

    shl-int/lit8 v8, v8, 0x8

    aget-byte v9, v0, v7

    and-int/lit16 v9, v9, 0xff

    or-int/2addr v8, v9

    int-to-short v8, v8

    int-to-long v8, v8

    mul-long/2addr v8, v8

    add-long/2addr v5, v8

    add-int/lit8 v7, v7, 0x2

    goto :goto_2

    :cond_3
    if-lez v4, :cond_4

    long-to-double v5, v5

    int-to-double v7, v4

    div-double/2addr v5, v7

    .line 807
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    goto :goto_3

    :cond_4
    const-wide/16 v4, 0x0

    :goto_3
    const-wide v6, 0x4072c00000000000L    # 300.0

    cmpl-double v8, v4, v6

    if-lez v8, :cond_5

    sub-double/2addr v4, v6

    const-wide v6, 0x40b9640000000000L    # 6500.0

    div-double/2addr v4, v6

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    .line 809
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    double-to-float v4, v4

    iput v4, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    goto :goto_4

    .line 811
    :cond_5
    iput v2, p0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 813
    :goto_4
    iget-object v4, p0, Lcom/spark/BaseAssistantActivity;->audioTrack:Landroid/media/AudioTrack;

    if-eqz v4, :cond_6

    invoke-virtual {v4, v0, v1, v3}, Landroid/media/AudioTrack;->write([BII)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :cond_6
    add-int/lit16 v1, v1, 0x3c0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 816
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_0

    .line 819
    :cond_7
    :goto_5
    iput-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    return-void
.end method

.method synthetic lambda$startVoskEngine$25$com-spark-BaseAssistantActivity()V
    .locals 2

    .line 1112
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->statusIndicator:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 1113
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u062f\u0631 \u062d\u0627\u0644 \u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0645\u062f\u0644..."

    goto :goto_0

    :cond_0
    const-string v1, "Extracting model..."

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$startVoskEngine$26$com-spark-BaseAssistantActivity()V
    .locals 2

    .line 1134
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->statusIndicator:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1135
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->tvUserText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1136
    :cond_1
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->updateUserPrompt()V

    .line 1137
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startContinuousAudioLoop()V

    return-void
.end method

.method synthetic lambda$startVoskEngine$27$com-spark-BaseAssistantActivity(Ljava/lang/String;)V
    .locals 3

    .line 1143
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->statusIndicator:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1144
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1145
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->statusIndicator:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\u062e\u0637\u0627: "

    goto :goto_0

    :cond_0
    const-string v2, "Error: "

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$startVoskEngine$28$com-spark-BaseAssistantActivity()V
    .locals 7

    .line 1106
    :try_start_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1107
    const-string v1, "model-fa"

    goto :goto_0

    :cond_0
    const-string v1, "model-en"

    .line 1108
    :goto_0
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1109
    invoke-direct {p0, v2}, Lcom/spark/BaseAssistantActivity;->findActualModelDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_6

    .line 1111
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda24;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1115
    invoke-direct {p0, v2}, Lcom/spark/BaseAssistantActivity;->deleteRecursive(Ljava/io/File;)V

    .line 1116
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    if-eqz v0, :cond_1

    .line 1118
    const-string v1, "models/fa.model"

    const-string v3, "models/fa"

    const-string v4, "fa.model"

    const-string v5, "models/fa.zip"

    filled-new-array {v1, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 1119
    :cond_1
    const-string v1, "models/en.model"

    const-string v3, "models/en"

    const-string v4, "en.model"

    const-string v5, "models/en.zip"

    filled-new-array {v1, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v1

    .line 1121
    :goto_1
    array-length v3, v1

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1122
    :try_start_1
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_3
    if-nez v1, :cond_4

    .line 1125
    :try_start_2
    new-instance v1, Ljava/lang/Exception;

    if-eqz v0, :cond_3

    const-string v0, "\u0641\u0627\u06cc\u0644 \u0645\u062f\u0644 \u0635\u0648\u062a\u06cc \u062f\u0631 \u067e\u0648\u0634\u0647 assets \u067e\u06cc\u062f\u0627 \u0646\u0634\u062f."

    goto :goto_4

    :cond_3
    const-string v0, "Speech model file not found in assets."

    :goto_4
    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1127
    :cond_4
    invoke-direct {p0, v1, v2}, Lcom/spark/BaseAssistantActivity;->unzipStreamSafely(Ljava/io/InputStream;Ljava/io/File;)V

    .line 1128
    invoke-direct {p0, v2}, Lcom/spark/BaseAssistantActivity;->findActualModelDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_5

    goto :goto_5

    :cond_5
    move-object v2, v0

    goto :goto_5

    :cond_6
    move-object v2, v1

    .line 1131
    :goto_5
    new-instance v0, Lorg/vosk/Model;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/vosk/Model;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->voskModel:Lorg/vosk/Model;

    .line 1132
    new-instance v0, Lorg/vosk/Recognizer;

    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->voskModel:Lorg/vosk/Model;

    const/high16 v2, 0x467a0000    # 16000.0f

    invoke-direct {v0, v1, v2}, Lorg/vosk/Recognizer;-><init>(Lorg/vosk/Model;F)V

    iput-object v0, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    .line 1133
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda25;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_7

    :catch_1
    move-exception v0

    .line 1140
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1141
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1142
    :goto_6
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0, v0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda26;-><init>(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_7
    return-void
.end method

.method protected maybeHandleLaunchAlert()V
    .locals 10

    .line 2190
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2191
    const-string v1, "alert_type"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 2192
    :cond_0
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2193
    const-string v2, "alert_app"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 2194
    const-string v2, "alert_sender"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2195
    const-string v2, "alert_number"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2196
    const-string v2, "alert_message"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2197
    invoke-virtual {v0, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 2198
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->wakeScreenForPopup()V

    .line 2199
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda28;

    move-object v3, v1

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda28;-><init>(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method protected notifyVoiceService(Ljava/lang/String;)V
    .locals 1

    .line 2263
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2264
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 2265
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 2357
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 2358
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->releaseAssistant()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    .line 2179
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 2180
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->setIntent(Landroid/content/Intent;)V

    if-eqz p1, :cond_0

    .line 2181
    const-string v0, "from_wake"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2182
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda38;-><init>(Lcom/spark/BaseAssistantActivity;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    if-eqz p1, :cond_1

    .line 2184
    const-string v0, "alert_type"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2185
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->maybeHandleLaunchAlert()V

    :cond_1
    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 2163
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 2164
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->unmuteSystemBeep()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 2157
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x1389

    if-ne p1, p2, :cond_0

    .line 2158
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->startFlow()V

    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 3

    .line 2169
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    const/4 v0, 0x1

    .line 2170
    sput-boolean v0, Lcom/spark/BaseAssistantActivity;->ASSISTANT_VISIBLE:Z

    .line 2171
    const-string v0, "com.spark.ASSISTANT_FG"

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->notifyVoiceService(Ljava/lang/String;)V

    .line 2172
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "hey"

    const-string v2, "false"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->startVoiceService()V

    .line 2173
    :cond_0
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->resumeMicForForeground()V

    .line 2174
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->maybeHandleLaunchAlert()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 2255
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    const/4 v0, 0x0

    .line 2256
    sput-boolean v0, Lcom/spark/BaseAssistantActivity;->ASSISTANT_VISIBLE:Z

    .line 2257
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->releaseMicForBackground()V

    .line 2258
    const-string v0, "com.spark.ASSISTANT_BG"

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->notifyVoiceService(Ljava/lang/String;)V

    return-void
.end method

.method protected presentIncomingAlert(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 2221
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v0

    .line 2222
    const-string v1, "sms"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    const-string v2, ": "

    if-eqz p1, :cond_2

    .line 2223
    iput-object p3, p0, Lcom/spark/BaseAssistantActivity;->lastSmsSenderName:Ljava/lang/String;

    .line 2224
    iput-object p4, p0, Lcom/spark/BaseAssistantActivity;->lastSmsSenderNumber:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 2226
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u067e\u06cc\u0627\u0645\u06a9 \u0627\u0632 \u0637\u0631\u0641 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 2227
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "SMS from "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity;->pendingNotificationText:Ljava/lang/String;

    .line 2228
    iput-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->pendingIsSms:Z

    .line 2229
    iput-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReadConfirmation:Z

    if-eqz v0, :cond_1

    .line 2231
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u06cc\u06a9 \u067e\u06cc\u0627\u0645\u06a9 \u062c\u062f\u06cc\u062f \u0627\u0632 \u0637\u0631\u0641 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u062f\u0627\u0631\u06cc. \u0645\u06cc\u200c\u062e\u0648\u0627\u06cc \u0628\u0631\u0627\u062a \u0628\u062e\u0648\u0646\u0645 \u0648 \u062c\u0648\u0627\u0628\u0634\u0648 \u0628\u062f\u0645\u061f"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 2232
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "You have a new SMS from "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". Want me to read it and reply?"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2230
    :goto_1
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 2234
    :cond_2
    const-string p1, " \u062f\u0631 "

    const-string p4, " in "

    if-eqz v0, :cond_3

    .line 2235
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u067e\u06cc\u0627\u0645 \u0627\u0632 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    goto :goto_2

    .line 2236
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Message from "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    :goto_2
    iput-object p5, p0, Lcom/spark/BaseAssistantActivity;->pendingNotificationText:Ljava/lang/String;

    const/4 p5, 0x0

    .line 2237
    iput-boolean p5, p0, Lcom/spark/BaseAssistantActivity;->pendingIsSms:Z

    .line 2238
    iput-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForReadConfirmation:Z

    if-eqz v0, :cond_4

    .line 2240
    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "\u06cc\u06a9 \u067e\u06cc\u0627\u0645 \u062c\u062f\u06cc\u062f \u0627\u0632 "

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u062f\u0627\u0631\u06cc. \u0645\u06cc\u200c\u062e\u0648\u0627\u06cc \u0628\u0631\u0627\u062a \u0628\u062e\u0648\u0646\u0645\u0634\u061f"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    .line 2241
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p5, "You have a new message from "

    invoke-direct {p1, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". Would you like me to read it?"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2239
    :goto_3
    invoke-virtual {p0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    :goto_4
    return-void
.end method

.method protected registerSmartReceivers()V
    .locals 3

    .line 2077
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->receiversRegistered:Z

    if-eqz v0, :cond_0

    return-void

    .line 2078
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 2079
    const-string v1, "com.spark.NOTIFICATION_RECEIVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2080
    const-string v1, "com.spark.SMS_RECEIVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2081
    const-string v1, "com.spark.CALL_INCOMING"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2082
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->smartAlertReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x4

    invoke-static {p0, v1, v0, v2}, Landroidx/core/content/ContextCompat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 2083
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 2084
    const-string v1, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2085
    const-string v1, "android.intent.action.ACTION_POWER_DISCONNECTED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2086
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->powerConnectionReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {p0, v1, v0, v2}, Landroidx/core/content/ContextCompat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 2087
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.spark.music.STATE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 2088
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->musicStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {p0, v1, v0, v2}, Landroidx/core/content/ContextCompat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 2089
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->receiversRegistered:Z

    return-void
.end method

.method protected relaunchButtonAfterTask()V
    .locals 3

    .line 1753
    :try_start_0
    sget-boolean v0, Lcom/spark/HomeActivity;->ALIVE:Z

    const/high16 v1, 0x30020000

    if-eqz v0, :cond_0

    .line 1754
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/spark/HomeActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1755
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_0

    .line 1757
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/spark/ButtonActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1758
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1760
    :goto_0
    const-string v1, "from_wake"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1761
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method protected releaseAssistant()V
    .locals 4

    const/4 v0, 0x0

    .line 2304
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isRecordingThreadRunning:Z

    .line 2305
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isChoreographerRunning:Z

    .line 2306
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isTtsPlayerRunning:Z

    .line 2307
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->unmuteSystemBeep()V

    .line 2308
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->stopAudio()V

    .line 2309
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->stopMusic()V

    .line 2310
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->activeTimer:Landroid/os/CountDownTimer;

    if-eqz v1, :cond_0

    .line 2311
    :try_start_0
    invoke-virtual {v1}, Landroid/os/CountDownTimer;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2313
    :catch_0
    :cond_0
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 2315
    :try_start_1
    invoke-virtual {v1}, Landroid/speech/SpeechRecognizer;->stopListening()V

    .line 2316
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v1}, Landroid/speech/SpeechRecognizer;->cancel()V

    .line 2317
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v1}, Landroid/speech/SpeechRecognizer;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 2319
    :catch_1
    iput-object v2, p0, Lcom/spark/BaseAssistantActivity;->googleRecognizer:Landroid/speech/SpeechRecognizer;

    .line 2321
    :cond_1
    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->receiversRegistered:Z

    if-eqz v1, :cond_2

    .line 2322
    :try_start_2
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->smartAlertReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Lcom/spark/BaseAssistantActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 2323
    :catch_2
    :try_start_3
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->powerConnectionReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Lcom/spark/BaseAssistantActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 2324
    :catch_3
    :try_start_4
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->musicStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Lcom/spark/BaseAssistantActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    .line 2325
    :catch_4
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->receiversRegistered:Z

    .line 2327
    :cond_2
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_3

    .line 2328
    :try_start_5
    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    .line 2329
    :catch_5
    iput-object v2, p0, Lcom/spark/BaseAssistantActivity;->audioRecord:Landroid/media/AudioRecord;

    .line 2331
    :cond_3
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_4

    .line 2332
    :try_start_6
    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6

    .line 2333
    :catch_6
    iput-object v2, p0, Lcom/spark/BaseAssistantActivity;->audioTrack:Landroid/media/AudioTrack;

    .line 2335
    :cond_4
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ttsWebSocket:Lokhttp3/WebSocket;

    if-eqz v0, :cond_5

    .line 2336
    :try_start_7
    const-string v1, "Activity Destroyed"

    const/16 v3, 0x3e8

    invoke-interface {v0, v3, v1}, Lokhttp3/WebSocket;->close(ILjava/lang/String;)Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    .line 2337
    :catch_7
    iput-object v2, p0, Lcom/spark/BaseAssistantActivity;->ttsWebSocket:Lokhttp3/WebSocket;

    .line 2339
    :cond_5
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ballVideoPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_6

    .line 2340
    :try_start_8
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->ballVideoPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    .line 2341
    :catch_8
    iput-object v2, p0, Lcom/spark/BaseAssistantActivity;->ballVideoPlayer:Landroid/media/MediaPlayer;

    .line 2343
    :cond_6
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    if-eqz v0, :cond_7

    .line 2344
    :try_start_9
    invoke-virtual {v0}, Lorg/vosk/Recognizer;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_9

    .line 2345
    :catch_9
    iput-object v2, p0, Lcom/spark/BaseAssistantActivity;->recognizer:Lorg/vosk/Recognizer;

    .line 2347
    :cond_7
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->voskModel:Lorg/vosk/Model;

    if-eqz v0, :cond_8

    .line 2348
    :try_start_a
    invoke-virtual {v0}, Lorg/vosk/Model;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_a

    .line 2349
    :catch_a
    iput-object v2, p0, Lcom/spark/BaseAssistantActivity;->voskModel:Lorg/vosk/Model;

    .line 2351
    :cond_8
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 2352
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method protected setAiState(I)V
    .locals 2

    .line 636
    iput p1, p0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    .line 637
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0, p1}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda46;-><init>(Lcom/spark/BaseAssistantActivity;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected setMenuButtonsEnabled(Z)V
    .locals 2

    .line 1897
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0, p1}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda41;-><init>(Lcom/spark/BaseAssistantActivity;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected setupBallVideo()V
    .locals 4

    .line 425
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->videoBall:Landroid/view/TextureView;

    if-nez v0, :cond_0

    return-void

    .line 426
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "model"

    const-string v2, "a"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 427
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sc/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "video_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".mp4"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/spark/BaseAssistantActivity;->getCachedAssetFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 428
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->videoBall:Landroid/view/TextureView;

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/spark/BaseAssistantActivity;->ballPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/view/TextureView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 429
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->videoBall:Landroid/view/TextureView;

    new-instance v2, Lcom/spark/BaseAssistantActivity$3;

    invoke-direct {v2, p0, v0}, Lcom/spark/BaseAssistantActivity$3;-><init>(Lcom/spark/BaseAssistantActivity;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    return-void
.end method

.method protected setupClickListeners()V
    .locals 2

    .line 342
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview3:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda4;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 343
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview8:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda5;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 347
    :cond_1
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview10:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda6;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 353
    :cond_2
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview9:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda7;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    :cond_3
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview5:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda8;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 363
    :cond_4
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview_skip:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda9;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_5
    return-void
.end method

.method protected speakOut(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 649
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 650
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0, p1}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda30;-><init>(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method protected speakWakeAck()V
    .locals 5

    .line 249
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/spark/BaseAssistantActivity;->WAKE_ACK_FA:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/spark/BaseAssistantActivity;->WAKE_ACK_EN:[Ljava/lang/String;

    .line 250
    :goto_0
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    array-length v3, v0

    int-to-double v3, v3

    mul-double/2addr v1, v3

    double-to-int v1, v1

    aget-object v0, v0, v1

    .line 251
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    .line 252
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda40;-><init>(Lcom/spark/BaseAssistantActivity;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected startAssistant()V
    .locals 0

    .line 198
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->bindViews()V

    .line 199
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->initData()V

    .line 200
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->setupBallVideo()V

    .line 201
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->initAudioTrack()V

    .line 202
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->initOkHttpAndSocket()V

    .line 203
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->registerSmartReceivers()V

    .line 204
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->initOwwWake()V

    .line 205
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->startFluidBallRenderer()V

    .line 206
    invoke-static {p0}, Lcom/spark/SparkReminderReceiver;->rescheduleAll(Landroid/content/Context;)V

    .line 207
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->checkPermissionsAndProceed()V

    return-void
.end method

.method protected startFlow()V
    .locals 3

    .line 1866
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "help"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1867
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview_skip:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1868
    :cond_0
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->playTutorialAudioSequence()V

    goto :goto_0

    .line 1870
    :cond_1
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->startSelectedSttEngine()V

    :goto_0
    return-void
.end method

.method protected startFluidBallRenderer()V
    .locals 2

    .line 494
    iget-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isChoreographerRunning:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 495
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->isChoreographerRunning:Z

    .line 496
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    new-instance v1, Lcom/spark/BaseAssistantActivity$4;

    invoke-direct {v1, p0}, Lcom/spark/BaseAssistantActivity$4;-><init>(Lcom/spark/BaseAssistantActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method protected startSelectedSttEngine()V
    .locals 3

    const/4 v0, 0x1

    .line 824
    iput-boolean v0, p0, Lcom/spark/BaseAssistantActivity;->sttEngineStarted:Z

    .line 825
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "stt_engine"

    const-string v2, "vosk"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "google"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 826
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startGoogleSpeechEngine()V

    goto :goto_0

    .line 828
    :cond_0
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;->startVoskEngine()V

    :goto_0
    return-void
.end method

.method protected startVoiceService()V
    .locals 2

    .line 2271
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/SparkVoiceService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method protected stopMusic()V
    .locals 2

    .line 1604
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/SparkMusicService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.spark.music.STOP"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 1605
    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1607
    :catch_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicSeek:Landroid/widget/SeekBar;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1608
    :cond_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicCurrentTime:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v1, "0:00"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1609
    :cond_1
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->musicPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method protected stopVoiceService()V
    .locals 2

    .line 2277
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/SparkVoiceService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/spark/BaseAssistantActivity;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method protected toggleMenu()V
    .locals 4

    .line 384
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->layoutSettings:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 385
    :cond_0
    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isMenuVisible:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isMenuVisible:Z

    .line 386
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->rootLayout:Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    :goto_0
    if-eqz v1, :cond_2

    .line 388
    new-instance v0, Landroid/transition/AutoTransition;

    invoke-direct {v0}, Landroid/transition/AutoTransition;-><init>()V

    const-wide/16 v2, 0xfa

    .line 389
    invoke-virtual {v0, v2, v3}, Landroid/transition/AutoTransition;->setDuration(J)Landroid/transition/TransitionSet;

    .line 390
    invoke-static {v1, v0}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    .line 392
    :cond_2
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->layoutSettings:Landroid/view/View;

    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isMenuVisible:Z

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protected updateHeyUI(Z)V
    .locals 3

    .line 396
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity;->textview5:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 397
    :cond_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v0

    .line 398
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->textview5:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const/4 v2, -0x1

    goto :goto_0

    :cond_1
    const v2, -0x616162

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 399
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->textview5:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    if-eqz v0, :cond_2

    .line 400
    const-string p1, "\u00ab\u0647\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9\u00bb \u0641\u0639\u0627\u0644 \u0627\u0633\u062a"

    goto :goto_1

    :cond_2
    const-string p1, "\u201cHey Spark\u201d is on"

    goto :goto_1

    :cond_3
    if-eqz v0, :cond_4

    .line 401
    const-string p1, "\u00ab\u0647\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9\u00bb \u063a\u06cc\u0631\u0641\u0639\u0627\u0644 \u0627\u0633\u062a"

    goto :goto_1

    :cond_4
    const-string p1, "\u201cHey Spark\u201d is off"

    .line 399
    :goto_1
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected updateUserPrompt()V
    .locals 2

    .line 405
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v0

    .line 406
    iget-boolean v1, p0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    if-eqz v1, :cond_1

    if-eqz v0, :cond_0

    .line 407
    const-string v0, "\u0628\u06af\u0648\u06cc\u06cc\u062f \u00ab\u0647\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9\u00bb"

    goto :goto_0

    :cond_0
    const-string v0, "Say \u201cHey Spark\u201d"

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 408
    const-string v0, "\u06af\u0648\u0634 \u0645\u06cc\u200c\u062f\u0647\u0645..."

    goto :goto_0

    :cond_2
    const-string v0, "Listening..."

    .line 409
    :goto_0
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity;->tvUserText:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/spark/BaseAssistantActivity;->animateTextChange(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method protected wakeScreenForPopup()V
    .locals 2

    .line 2209
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    .line 2210
    invoke-static {p0, v0}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Lcom/spark/BaseAssistantActivity;Z)V

    .line 2211
    invoke-static {p0, v0}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m$1(Lcom/spark/BaseAssistantActivity;Z)V

    goto :goto_0

    .line 2213
    :cond_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x280000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 2216
    :goto_0
    invoke-virtual {p0}, Lcom/spark/BaseAssistantActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
