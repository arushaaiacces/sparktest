.class public Lcom/spark/SparkVoiceService;
.super Landroid/app/Service;
.source "SparkVoiceService.java"


# static fields
.field public static final ACTION_ALERT:Ljava/lang/String; = "com.spark.ALERT"

.field public static final ACTION_ASSISTANT_BG:Ljava/lang/String; = "com.spark.ASSISTANT_BG"

.field public static final ACTION_ASSISTANT_FG:Ljava/lang/String; = "com.spark.ASSISTANT_FG"

.field public static final CHANNEL_ID:Ljava/lang/String; = "spark_voice_bg"

.field public static final NOTIF_ID:I = 0x1e14

.field private static final SAMPLE_RATE:I = 0x3e80

.field private static final WAKE_MODEL:Ljava/lang/String; = "hey_spark.onnx"

.field private static final WAKE_THRESHOLD:F = 0.5f


# instance fields
.field private volatile assistantForeground:Z

.field private final assistantStateReceiver:Landroid/content/BroadcastReceiver;

.field private audioRecord:Landroid/media/AudioRecord;

.field private bubbleShown:Z

.field private bubbleView:Landroid/view/View;

.field private detector:Lcom/spark/OpenWakeWordDetector;

.field private final executor:Ljava/util/concurrent/ExecutorService;

.field private final mainHandler:Landroid/os/Handler;

.field private volatile micLoopRunning:Z

.field private micRetryCount:I

.field private volatile paused:Z

.field private receiverRegistered:Z

.field private volatile serviceRunning:Z

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public static synthetic $r8$lambda$R0NP2OZnSMKI95uIBQyQdLcneeA(Lcom/spark/SparkVoiceService;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->onWake()V

    return-void
.end method

.method public static synthetic $r8$lambda$RTyscWoWBcmNS0iXWlV8VkLzwO0(Lcom/spark/SparkVoiceService;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->showBubble()V

    return-void
.end method

.method public static synthetic $r8$lambda$vfUIaXWTY_IM4WKWxnrLspU9aIg(Lcom/spark/SparkVoiceService;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->startMicLoop()V

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 36
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->serviceRunning:Z

    .line 52
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->micLoopRunning:Z

    .line 53
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->paused:Z

    .line 54
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->assistantForeground:Z

    .line 55
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/spark/SparkVoiceService;->executor:Ljava/util/concurrent/ExecutorService;

    .line 56
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/spark/SparkVoiceService;->mainHandler:Landroid/os/Handler;

    .line 57
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->receiverRegistered:Z

    .line 61
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->bubbleShown:Z

    .line 63
    new-instance v1, Lcom/spark/SparkVoiceService$1;

    invoke-direct {v1, p0}, Lcom/spark/SparkVoiceService$1;-><init>(Lcom/spark/SparkVoiceService;)V

    iput-object v1, p0, Lcom/spark/SparkVoiceService;->assistantStateReceiver:Landroid/content/BroadcastReceiver;

    .line 240
    iput v0, p0, Lcom/spark/SparkVoiceService;->micRetryCount:I

    return-void
.end method

.method static synthetic access$002(Lcom/spark/SparkVoiceService;Z)Z
    .locals 0

    .line 36
    iput-boolean p1, p0, Lcom/spark/SparkVoiceService;->assistantForeground:Z

    return p1
.end method

.method static synthetic access$100(Lcom/spark/SparkVoiceService;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->pauseMic()V

    return-void
.end method

.method static synthetic access$200(Lcom/spark/SparkVoiceService;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->hideBubble()V

    return-void
.end method

.method static synthetic access$300(Lcom/spark/SparkVoiceService;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->resumeMic()V

    return-void
.end method

.method static synthetic access$400(Lcom/spark/SparkVoiceService;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->showBubble()V

    return-void
.end method

.method static synthetic access$500(Lcom/spark/SparkVoiceService;)Landroid/view/View;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/spark/SparkVoiceService;->bubbleView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600(Lcom/spark/SparkVoiceService;)Landroid/view/WindowManager;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/spark/SparkVoiceService;->windowManager:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$700(Lcom/spark/SparkVoiceService;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->launchAssistantPopup()V

    return-void
.end method

.method private createChannel()V
    .locals 4

    .line 205
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 206
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/spark/SparkVoiceService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    .line 207
    const-string v1, "spark_voice_bg"

    invoke-static {v0, v1}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    if-nez v2, :cond_0

    .line 208
    const-string v2, "Spark Background Voice"

    const/4 v3, 0x2

    invoke-static {v1, v2, v3}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Ljava/lang/CharSequence;I)Landroid/app/NotificationChannel;

    move-result-object v1

    const/4 v2, 0x0

    .line 210
    invoke-static {v1, v2}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Z)V

    .line 211
    invoke-static {v0, v1}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

.method private getPrefs()Landroid/content/SharedPreferences;
    .locals 2

    .line 217
    const-string v0, "sh"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/spark/SparkVoiceService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private hideBubble()V
    .locals 3

    .line 391
    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->bubbleShown:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/spark/SparkVoiceService;->bubbleView:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/spark/SparkVoiceService;->windowManager:Landroid/view/WindowManager;

    if-nez v2, :cond_0

    goto :goto_0

    .line 395
    :cond_0
    :try_start_0
    invoke-interface {v2, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    .line 396
    iput-object v0, p0, Lcom/spark/SparkVoiceService;->bubbleView:Landroid/view/View;

    .line 397
    iput-boolean v1, p0, Lcom/spark/SparkVoiceService;->bubbleShown:Z

    return-void

    .line 392
    :cond_1
    :goto_0
    iput-boolean v1, p0, Lcom/spark/SparkVoiceService;->bubbleShown:Z

    return-void
.end method

.method private launchAssistantAlert(Landroid/content/Intent;)V
    .locals 8

    const/4 v0, 0x1

    .line 142
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->paused:Z

    .line 143
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->stopMicLoop()V

    .line 144
    const-string v0, "alert_type"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 145
    const-string v0, "alert_app"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 146
    const-string v0, "alert_sender"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 147
    const-string v0, "alert_number"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 148
    const-string v0, "alert_message"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 149
    iget-object p1, p0, Lcom/spark/SparkVoiceService;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda6;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda6;-><init>(Lcom/spark/SparkVoiceService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 170
    iget-object p1, p0, Lcom/spark/SparkVoiceService;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda7;-><init>(Lcom/spark/SparkVoiceService;)V

    const-wide/16 v1, 0x1f40

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private launchAssistantPopup()V
    .locals 4

    const/4 v0, 0x1

    .line 306
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->paused:Z

    .line 307
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->stopMicLoop()V

    .line 308
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda1;-><init>(Lcom/spark/SparkVoiceService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 325
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda2;-><init>(Lcom/spark/SparkVoiceService;)V

    const-wide/16 v2, 0x1770

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static maybePopAlert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 124
    const-string v0, "false"

    const-string v1, "true"

    :try_start_0
    const-string v2, "sh"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 125
    const-string v3, "hey"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    .line 126
    :cond_0
    const-string v3, "feat_auto_alert"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return-void

    .line 127
    :cond_1
    sget-boolean v3, Lcom/spark/BaseAssistantActivity;->ASSISTANT_VISIBLE:Z

    if-eqz v3, :cond_2

    return-void

    .line 128
    :cond_2
    const-string v3, "sms"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "feat_sms_read"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    return-void

    .line 129
    :cond_3
    const-string v3, "notif"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "feat_notif_read"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    return-void

    .line 130
    :cond_4
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/SparkVoiceService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 131
    const-string v1, "com.spark.ALERT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 132
    const-string v1, "alert_type"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 133
    const-string p1, "alert_app"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 134
    const-string p1, "alert_sender"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 135
    const-string p1, "alert_number"

    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 136
    const-string p1, "alert_message"

    invoke-virtual {v0, p1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 137
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private onWake()V
    .locals 3

    .line 293
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "voice_mode"

    const-string v2, "all"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "owner"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 294
    invoke-static {p0}, Lcom/spark/OpenWakeWordDetector;->loadProfile(Landroid/content/Context;)[F

    move-result-object v0

    .line 295
    iget-object v1, p0, Lcom/spark/SparkVoiceService;->detector:Lcom/spark/OpenWakeWordDetector;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/spark/OpenWakeWordDetector;->getLastWakeEmbedding()[F

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    .line 297
    invoke-static {v1, v0}, Lcom/spark/OpenWakeWordDetector;->cosine([F[F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    .line 298
    invoke-static {p0, v1}, Lcom/spark/OpenWakeWordDetector;->loadProfileThreshold(Landroid/content/Context;F)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    return-void

    .line 302
    :cond_1
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->launchAssistantPopup()V

    return-void
.end method

.method private pauseMic()V
    .locals 1

    const/4 v0, 0x1

    .line 401
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->paused:Z

    .line 402
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->stopMicLoop()V

    return-void
.end method

.method private resumeMic()V
    .locals 1

    .line 406
    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->serviceRunning:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 407
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->paused:Z

    .line 408
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->startEngineIfNeeded()V

    return-void
.end method

.method private scheduleMicRetry()V
    .locals 4

    .line 286
    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->paused:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->serviceRunning:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 287
    :cond_0
    iget v0, p0, Lcom/spark/SparkVoiceService;->micRetryCount:I

    const/4 v1, 0x6

    if-lt v0, v1, :cond_1

    const/4 v0, 0x0

    iput v0, p0, Lcom/spark/SparkVoiceService;->micRetryCount:I

    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 288
    iput v0, p0, Lcom/spark/SparkVoiceService;->micRetryCount:I

    .line 289
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda9;-><init>(Lcom/spark/SparkVoiceService;)V

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private showBubble()V
    .locals 11

    .line 335
    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->bubbleShown:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->assistantForeground:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->serviceRunning:Z

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 336
    :cond_0
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "feat_bubble"

    const-string v2, "true"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "false"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 337
    :cond_1
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 339
    :cond_2
    :try_start_0
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->windowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_3

    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/spark/SparkVoiceService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/spark/SparkVoiceService;->windowManager:Landroid/view/WindowManager;

    .line 340
    :cond_3
    invoke-virtual {p0}, Lcom/spark/SparkVoiceService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float/2addr v1, v0

    .line 341
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 342
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 343
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v9, 0x1

    .line 344
    invoke-virtual {v2, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 v3, -0x1

    .line 345
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v0

    .line 346
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v4, 0x33000000

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 347
    invoke-virtual {v8, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v2, 0x3f59999a    # 0.85f

    .line 348
    invoke-virtual {v8, v2}, Landroid/view/View;->setAlpha(F)V

    .line 349
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_4

    const/16 v2, 0x7f6

    goto :goto_0

    :cond_4
    const/16 v2, 0x7d2

    :goto_0
    move v5, v2

    .line 352
    new-instance v10, Landroid/view/WindowManager$LayoutParams;

    const/16 v6, 0x28

    const/4 v7, -0x3

    move-object v2, v10

    move v3, v1

    move v4, v1

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v2, 0x800033

    .line 356
    iput v2, v10, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 357
    invoke-virtual {p0}, Lcom/spark/SparkVoiceService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v2, v1

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int/2addr v2, v0

    iput v2, v10, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 358
    invoke-virtual {p0}, Lcom/spark/SparkVoiceService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v0, v0, 0x3

    iput v0, v10, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 359
    new-instance v0, Lcom/spark/SparkVoiceService$2;

    invoke-direct {v0, p0, v10}, Lcom/spark/SparkVoiceService$2;-><init>(Lcom/spark/SparkVoiceService;Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v8, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 382
    iput-object v8, p0, Lcom/spark/SparkVoiceService;->bubbleView:Landroid/view/View;

    .line 383
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v0, v8, v10}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    iput-boolean v9, p0, Lcom/spark/SparkVoiceService;->bubbleShown:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 386
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    :goto_1
    return-void
.end method

.method private startEngineIfNeeded()V
    .locals 2

    .line 221
    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->micLoopRunning:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->paused:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 222
    :cond_0
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->detector:Lcom/spark/OpenWakeWordDetector;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/spark/OpenWakeWordDetector;->isReady()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 223
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->startMicLoop()V

    return-void

    .line 226
    :cond_1
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda8;-><init>(Lcom/spark/SparkVoiceService;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private startForegroundInternal()V
    .locals 4

    .line 180
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "s_language"

    const-string v2, "persian"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 181
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/spark/HomeActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x10000000

    .line 182
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v2, 0x0

    const/high16 v3, 0xc000000

    .line 183
    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 185
    new-instance v2, Landroidx/core/app/NotificationCompat$Builder;

    const-string v3, "spark_voice_bg"

    invoke-direct {v2, p0, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    if-eqz v0, :cond_0

    .line 186
    const-string v3, "\u0627\u0633\u067e\u0627\u0631\u06a9 \u0641\u0639\u0627\u0644 \u0627\u0633\u062a"

    goto :goto_0

    :cond_0
    const-string v3, "Spark is active"

    :goto_0
    invoke-virtual {v2, v3}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    if-eqz v0, :cond_1

    .line 187
    const-string v0, "\u062f\u0631 \u062d\u0627\u0644 \u06af\u0648\u0634 \u062f\u0627\u062f\u0646 \u0628\u0647 \u00ab\u0647\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9\u00bb"

    goto :goto_1

    :cond_1
    const-string v0, "Listening for \u201cHey Spark\u201d"

    :goto_1
    invoke-virtual {v2, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    sget v2, Lcom/spark/R$mipmap;->ic_launcher:I

    .line 188
    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 189
    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v2, -0x1

    .line 190
    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 191
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 192
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 194
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    const/16 v3, 0x1e14

    if-lt v1, v2, :cond_2

    const/16 v1, 0x80

    .line 195
    invoke-static {p0, v3, v0, v1}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Lcom/spark/SparkVoiceService;ILandroid/app/Notification;I)V

    goto :goto_2

    .line 197
    :cond_2
    invoke-virtual {p0, v3, v0}, Lcom/spark/SparkVoiceService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 200
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method private startMicLoop()V
    .locals 8

    .line 243
    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->micLoopRunning:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->paused:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/spark/SparkVoiceService;->detector:Lcom/spark/OpenWakeWordDetector;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/spark/OpenWakeWordDetector;->isReady()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 244
    :cond_0
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/16 v0, 0x10

    const/4 v1, 0x2

    const/16 v2, 0x3e80

    .line 245
    invoke-static {v2, v0, v1}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v0

    const/16 v1, 0x800

    .line 246
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 248
    :try_start_0
    new-instance v0, Landroid/media/AudioRecord;

    const/16 v5, 0x10

    const/4 v6, 0x2

    const/4 v3, 0x6

    const/16 v4, 0x3e80

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioRecord;-><init>(IIIII)V

    iput-object v0, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 254
    invoke-virtual {v0}, Landroid/media/AudioRecord;->getState()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    .line 255
    :try_start_1
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 256
    :catch_0
    iput-object v1, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    .line 257
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->scheduleMicRetry()V

    return-void

    .line 261
    :cond_2
    :try_start_2
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->startRecording()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v0, 0x0

    .line 268
    iput v0, p0, Lcom/spark/SparkVoiceService;->micRetryCount:I

    .line 269
    iput-boolean v2, p0, Lcom/spark/SparkVoiceService;->micLoopRunning:Z

    .line 270
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->detector:Lcom/spark/OpenWakeWordDetector;

    invoke-virtual {v0}, Lcom/spark/OpenWakeWordDetector;->reset()V

    .line 271
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda3;-><init>(Lcom/spark/SparkVoiceService;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 263
    :catch_1
    :try_start_3
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 264
    :catch_2
    iput-object v1, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    .line 265
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->scheduleMicRetry()V

    return-void

    .line 251
    :catch_3
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->scheduleMicRetry()V

    :cond_3
    :goto_0
    return-void
.end method

.method private stopMicLoop()V
    .locals 1

    const/4 v0, 0x0

    .line 412
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->micLoopRunning:Z

    .line 413
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->detector:Lcom/spark/OpenWakeWordDetector;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/spark/OpenWakeWordDetector;->reset()V

    :cond_0
    return-void
.end method


# virtual methods
.method synthetic lambda$launchAssistantAlert$0$com-spark-SparkVoiceService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 150
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->hideBubble()V

    .line 153
    :try_start_0
    sget-boolean v0, Lcom/spark/HomeActivity;->ALIVE:Z

    if-eqz v0, :cond_0

    .line 154
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x30020000

    .line 155
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_0

    .line 157
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/ButtonActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10020000

    .line 158
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 160
    :goto_0
    const-string v1, "alert_type"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 161
    const-string p1, "alert_app"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 162
    const-string p1, "alert_sender"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    const-string p1, "alert_number"

    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 164
    const-string p1, "alert_message"

    invoke-virtual {v0, p1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 165
    invoke-virtual {p0, v0}, Lcom/spark/SparkVoiceService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 167
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method synthetic lambda$launchAssistantAlert$1$com-spark-SparkVoiceService()V
    .locals 1

    .line 171
    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->assistantForeground:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 172
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->paused:Z

    .line 173
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->startEngineIfNeeded()V

    .line 174
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->showBubble()V

    :cond_0
    return-void
.end method

.method synthetic lambda$launchAssistantPopup$4$com-spark-SparkVoiceService()V
    .locals 3

    .line 309
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->hideBubble()V

    .line 312
    :try_start_0
    sget-boolean v0, Lcom/spark/HomeActivity;->ALIVE:Z

    if-eqz v0, :cond_0

    .line 313
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x30020000

    .line 314
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_0

    .line 316
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/ButtonActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10020000

    .line 317
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 319
    :goto_0
    const-string v1, "from_wake"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 320
    invoke-virtual {p0, v0}, Lcom/spark/SparkVoiceService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 322
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method synthetic lambda$launchAssistantPopup$5$com-spark-SparkVoiceService()V
    .locals 1

    .line 326
    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->assistantForeground:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 327
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->paused:Z

    .line 328
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->startEngineIfNeeded()V

    .line 329
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->showBubble()V

    :cond_0
    return-void
.end method

.method synthetic lambda$startEngineIfNeeded$2$com-spark-SparkVoiceService()V
    .locals 4

    .line 228
    :try_start_0
    new-instance v0, Lcom/spark/OpenWakeWordDetector;

    const-string v1, "hey_spark.onnx"

    new-instance v2, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda4;-><init>(Lcom/spark/SparkVoiceService;)V

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-direct {v0, p0, v1, v3, v2}, Lcom/spark/OpenWakeWordDetector;-><init>(Landroid/content/Context;Ljava/lang/String;FLcom/spark/OpenWakeWordDetector$Listener;)V

    .line 230
    invoke-virtual {v0}, Lcom/spark/OpenWakeWordDetector;->init()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 231
    iput-object v0, p0, Lcom/spark/SparkVoiceService;->detector:Lcom/spark/OpenWakeWordDetector;

    .line 232
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->startMicLoop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 235
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method synthetic lambda$startMicLoop$3$com-spark-SparkVoiceService()V
    .locals 4

    .line 0
    const/16 v0, 0x500

    .line 272
    new-array v1, v0, [S

    .line 273
    :catch_0
    :cond_0
    :goto_0
    iget-boolean v2, p0, Lcom/spark/SparkVoiceService;->micLoopRunning:Z

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lcom/spark/SparkVoiceService;->paused:Z

    if-nez v2, :cond_1

    .line 274
    iget-object v2, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v0}, Landroid/media/AudioRecord;->read([SII)I

    move-result v2

    if-lez v2, :cond_0

    .line 275
    iget-object v3, p0, Lcom/spark/SparkVoiceService;->detector:Lcom/spark/OpenWakeWordDetector;

    if-eqz v3, :cond_0

    .line 276
    :try_start_0
    invoke-virtual {v3, v1, v2}, Lcom/spark/OpenWakeWordDetector;->feed([SI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 279
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 280
    :catch_1
    :cond_2
    :try_start_2
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_3
    const/4 v0, 0x0

    .line 281
    iput-object v0, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 92
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 93
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->createChannel()V

    .line 94
    iget-boolean v0, p0, Lcom/spark/SparkVoiceService;->receiverRegistered:Z

    if-nez v0, :cond_0

    .line 95
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 96
    const-string v1, "com.spark.ASSISTANT_FG"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 97
    const-string v1, "com.spark.ASSISTANT_BG"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 98
    iget-object v1, p0, Lcom/spark/SparkVoiceService;->assistantStateReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x4

    invoke-static {p0, v1, v0, v2}, Landroidx/core/content/ContextCompat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 99
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->receiverRegistered:Z

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 418
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const/4 v0, 0x0

    .line 419
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->serviceRunning:Z

    .line 420
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->stopMicLoop()V

    .line 421
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->hideBubble()V

    .line 422
    iget-boolean v1, p0, Lcom/spark/SparkVoiceService;->receiverRegistered:Z

    if-eqz v1, :cond_0

    .line 423
    :try_start_0
    iget-object v1, p0, Lcom/spark/SparkVoiceService;->assistantStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Lcom/spark/SparkVoiceService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 424
    :catch_0
    iput-boolean v0, p0, Lcom/spark/SparkVoiceService;->receiverRegistered:Z

    .line 426
    :cond_0
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 427
    :try_start_1
    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 428
    :catch_1
    :try_start_2
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 429
    :catch_2
    iput-object v1, p0, Lcom/spark/SparkVoiceService;->audioRecord:Landroid/media/AudioRecord;

    .line 431
    :cond_1
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->detector:Lcom/spark/OpenWakeWordDetector;

    if-eqz v0, :cond_2

    .line 432
    :try_start_3
    invoke-virtual {v0}, Lcom/spark/OpenWakeWordDetector;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 433
    :catch_3
    iput-object v1, p0, Lcom/spark/SparkVoiceService;->detector:Lcom/spark/OpenWakeWordDetector;

    .line 435
    :cond_2
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 436
    iget-object v0, p0, Lcom/spark/SparkVoiceService;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    .line 105
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->startForegroundInternal()V

    .line 106
    const-string p2, "android.permission.RECORD_AUDIO"

    invoke-static {p0, p2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    if-eqz p2, :cond_0

    .line 107
    invoke-virtual {p0}, Lcom/spark/SparkVoiceService;->stopSelf()V

    const/4 p1, 0x2

    return p1

    :cond_0
    const/4 p2, 0x1

    .line 110
    iput-boolean p2, p0, Lcom/spark/SparkVoiceService;->serviceRunning:Z

    if-eqz p1, :cond_1

    .line 111
    const-string p3, "com.spark.ALERT"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 112
    invoke-direct {p0, p1}, Lcom/spark/SparkVoiceService;->launchAssistantAlert(Landroid/content/Intent;)V

    return p2

    .line 115
    :cond_1
    iget-boolean p1, p0, Lcom/spark/SparkVoiceService;->assistantForeground:Z

    if-nez p1, :cond_2

    .line 116
    invoke-direct {p0}, Lcom/spark/SparkVoiceService;->startEngineIfNeeded()V

    .line 117
    iget-object p1, p0, Lcom/spark/SparkVoiceService;->mainHandler:Landroid/os/Handler;

    new-instance p3, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda5;

    invoke-direct {p3, p0}, Lcom/spark/SparkVoiceService$$ExternalSyntheticLambda5;-><init>(Lcom/spark/SparkVoiceService;)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return p2
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 1

    const/4 v0, 0x0

    .line 81
    sput-boolean v0, Lcom/spark/HomeActivity;->ALIVE:Z

    .line 82
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    return-void
.end method
