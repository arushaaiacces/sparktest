.class public Lcom/spark/VoiceEnrollActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "VoiceEnrollActivity.java"


# static fields
.field private static final RECORD_SECONDS:I = 0x2

.field private static final REQ_MIC:I = 0x23f0

.field private static final SAMPLE_COUNT:I = 0x4

.field private static final SAMPLE_RATE:I = 0x3e80


# instance fields
.field private actionBtn:Landroid/widget/TextView;

.field private detector:Lcom/spark/OpenWakeWordDetector;

.field private isPersian:Z

.field private final main:Landroid/os/Handler;

.field private reBtn:Landroid/widget/TextView;

.field private volatile running:Z

.field private sh:Landroid/content/SharedPreferences;

.field private statusText:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$-Dxxhn1tQdjIqQrcDLu8_qfao2M(Lcom/spark/VoiceEnrollActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/VoiceEnrollActivity;->enrollWorker()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/spark/VoiceEnrollActivity;->main:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p0, Lcom/spark/VoiceEnrollActivity;->running:Z

    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 290
    invoke-virtual {p0}, Lcom/spark/VoiceEnrollActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private enrollWorker()V
    .locals 9

    .line 176
    new-instance v0, Lcom/spark/OpenWakeWordDetector;

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    const-string v3, "hey_spark.onnx"

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/spark/OpenWakeWordDetector;-><init>(Landroid/content/Context;Ljava/lang/String;FLcom/spark/OpenWakeWordDetector$Listener;)V

    iput-object v0, p0, Lcom/spark/VoiceEnrollActivity;->detector:Lcom/spark/OpenWakeWordDetector;

    .line 177
    invoke-virtual {v0}, Lcom/spark/OpenWakeWordDetector;->init()Z

    move-result v0

    if-nez v0, :cond_0

    .line 178
    invoke-direct {p0}, Lcom/spark/VoiceEnrollActivity;->finishWithError()V

    return-void

    .line 181
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_6

    add-int/lit8 v2, v2, 0x1

    .line 184
    iget-boolean v3, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v3, :cond_1

    .line 185
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0622\u0645\u0627\u062f\u0647 \u0634\u0648... \u0646\u0645\u0648\u0646\u0647\u200c\u06cc "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u0627\u0632 4"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 186
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Get ready... sample "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " of 4"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 184
    :goto_1
    invoke-direct {p0, v3}, Lcom/spark/VoiceEnrollActivity;->setStatus(Ljava/lang/String;)V

    const-wide/16 v3, 0x384

    .line 187
    invoke-direct {p0, v3, v4}, Lcom/spark/VoiceEnrollActivity;->sleep(J)V

    .line 188
    iget-boolean v3, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v3, :cond_2

    const-string v3, "\u062d\u0627\u0644\u0627 \u0628\u06af\u0648: \u00ab\u0647\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9\u00bb"

    goto :goto_2

    :cond_2
    const-string v3, "Now say: \u201cHey Spark\u201d"

    :goto_2
    invoke-direct {p0, v3}, Lcom/spark/VoiceEnrollActivity;->setStatus(Ljava/lang/String;)V

    const/4 v3, 0x2

    .line 189
    invoke-direct {p0, v3}, Lcom/spark/VoiceEnrollActivity;->recordClip(I)[S

    move-result-object v3

    if-nez v3, :cond_3

    .line 190
    invoke-direct {p0}, Lcom/spark/VoiceEnrollActivity;->finishWithError()V

    return-void

    .line 191
    :cond_3
    iget-object v4, p0, Lcom/spark/VoiceEnrollActivity;->detector:Lcom/spark/OpenWakeWordDetector;

    invoke-virtual {v4, v3}, Lcom/spark/OpenWakeWordDetector;->computeMeanEmbedding([S)[F

    move-result-object v3

    if-eqz v3, :cond_4

    .line 192
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    :cond_4
    iget-boolean v3, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v3, :cond_5

    const-string v3, "\u06af\u0631\u0641\u062a\u0645 \u2713"

    goto :goto_3

    :cond_5
    const-string v3, "Got it \u2713"

    :goto_3
    invoke-direct {p0, v3}, Lcom/spark/VoiceEnrollActivity;->setStatus(Ljava/lang/String;)V

    const-wide/16 v3, 0x1f4

    .line 194
    invoke-direct {p0, v3, v4}, Lcom/spark/VoiceEnrollActivity;->sleep(J)V

    goto :goto_0

    .line 196
    :cond_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x3

    if-ge v2, v3, :cond_7

    invoke-direct {p0}, Lcom/spark/VoiceEnrollActivity;->finishWithError()V

    return-void

    .line 198
    :cond_7
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    array-length v2, v2

    new-array v3, v2, [F

    .line 199
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    move v6, v1

    :goto_4
    if-ge v6, v2, :cond_8

    .line 200
    aget v7, v3, v6

    aget v8, v5, v6

    add-float/2addr v7, v8

    aput v7, v3, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_9
    move v4, v1

    :goto_5
    if-ge v4, v2, :cond_a

    .line 201
    aget v5, v3, v4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_a
    const/high16 v2, 0x3f800000    # 1.0f

    .line 204
    :goto_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_c

    add-int/lit8 v4, v1, 0x1

    move v5, v4

    .line 205
    :goto_7
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_b

    .line 206
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    invoke-static {v6, v7}, Lcom/spark/OpenWakeWordDetector;->cosine([F[F)F

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_b
    move v1, v4

    goto :goto_6

    :cond_c
    const v0, 0x3da3d70a    # 0.08f

    sub-float/2addr v2, v0

    const v0, 0x3e99999a    # 0.3f

    .line 207
    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 210
    :try_start_0
    invoke-static {p0, v3, v0}, Lcom/spark/OpenWakeWordDetector;->saveProfile(Landroid/content/Context;[FF)V

    .line 211
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "voice_mode"

    const-string v2, "owner"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 216
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->detector:Lcom/spark/OpenWakeWordDetector;

    invoke-virtual {v0}, Lcom/spark/OpenWakeWordDetector;->close()V

    .line 217
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda2;-><init>(Lcom/spark/VoiceEnrollActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 213
    :catch_0
    invoke-direct {p0}, Lcom/spark/VoiceEnrollActivity;->finishWithError()V

    return-void
.end method

.method private finishWithError()V
    .locals 2

    .line 277
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->detector:Lcom/spark/OpenWakeWordDetector;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Lcom/spark/OpenWakeWordDetector;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 278
    :catch_0
    :cond_0
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda0;-><init>(Lcom/spark/VoiceEnrollActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private notifyService(Ljava/lang/String;)V
    .locals 1

    .line 145
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 146
    invoke-virtual {p0}, Lcom/spark/VoiceEnrollActivity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 147
    invoke-virtual {p0, v0}, Lcom/spark/VoiceEnrollActivity;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private onActionClicked()V
    .locals 2

    .line 152
    iget-boolean v0, p0, Lcom/spark/VoiceEnrollActivity;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 153
    :cond_0
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 154
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x23f0

    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void

    .line 157
    :cond_1
    invoke-direct {p0}, Lcom/spark/VoiceEnrollActivity;->startEnrollment()V

    return-void
.end method

.method private pill(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 117
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 118
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 p1, 0x1c

    .line 119
    invoke-direct {p0, p1}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private pillOutline(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 124
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 125
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v1, 0x1c

    .line 126
    invoke-direct {p0, v1}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    .line 127
    invoke-direct {p0, v1}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private recordClip(I)[S
    .locals 9

    const/16 v0, 0x3e80

    mul-int/2addr p1, v0

    const/16 v1, 0x10

    const/4 v2, 0x2

    .line 234
    invoke-static {v0, v1, v2}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v0

    const/16 v1, 0x1000

    .line 235
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/4 v0, 0x0

    .line 238
    :try_start_0
    new-instance v1, Landroid/media/AudioRecord;

    const/16 v5, 0x10

    const/4 v6, 0x2

    const/4 v3, 0x6

    const/16 v4, 0x3e80

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Landroid/media/AudioRecord;-><init>(IIIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7

    .line 243
    invoke-virtual {v1}, Landroid/media/AudioRecord;->getState()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_0

    .line 244
    :try_start_1
    invoke-virtual {v1}, Landroid/media/AudioRecord;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-object v0

    .line 247
    :cond_0
    new-array v2, p1, [S

    .line 250
    :try_start_2
    invoke-virtual {v1}, Landroid/media/AudioRecord;->startRecording()V

    const/16 v3, 0x500

    .line 251
    new-array v4, v3, [S

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, p1, :cond_2

    .line 253
    invoke-virtual {v1, v4, v5, v3}, Landroid/media/AudioRecord;->read([SII)I

    move-result v7

    if-gtz v7, :cond_1

    goto :goto_1

    :cond_1
    sub-int v8, p1, v6

    .line 255
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 256
    invoke-static {v4, v5, v2, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/2addr v6, v7

    goto :goto_0

    .line 262
    :cond_2
    :goto_1
    :try_start_3
    invoke-virtual {v1}, Landroid/media/AudioRecord;->stop()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 263
    :catch_1
    :try_start_4
    invoke-virtual {v1}, Landroid/media/AudioRecord;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    return-object v2

    :catchall_0
    move-exception p1

    .line 262
    :try_start_5
    invoke-virtual {v1}, Landroid/media/AudioRecord;->stop()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 263
    :catch_3
    :try_start_6
    invoke-virtual {v1}, Landroid/media/AudioRecord;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    .line 264
    :catch_4
    throw p1

    .line 262
    :catch_5
    :try_start_7
    invoke-virtual {v1}, Landroid/media/AudioRecord;->stop()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    .line 263
    :catch_6
    :try_start_8
    invoke-virtual {v1}, Landroid/media/AudioRecord;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_7

    :catch_7
    return-object v0
.end method

.method private setStatus(Ljava/lang/String;)V
    .locals 2

    .line 269
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda5;-><init>(Lcom/spark/VoiceEnrollActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private sleep(J)V
    .locals 0

    .line 273
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private startEnrollment()V
    .locals 2

    const/4 v0, 0x1

    .line 169
    iput-boolean v0, p0, Lcom/spark/VoiceEnrollActivity;->running:Z

    .line 170
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 171
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 172
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda6;-><init>(Lcom/spark/VoiceEnrollActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$enrollWorker$2$com-spark-VoiceEnrollActivity(Landroid/view/View;)V
    .locals 0

    .line 223
    invoke-virtual {p0}, Lcom/spark/VoiceEnrollActivity;->finish()V

    return-void
.end method

.method synthetic lambda$enrollWorker$3$com-spark-VoiceEnrollActivity()V
    .locals 3

    .line 218
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->statusText:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v1, :cond_0

    .line 219
    const-string v1, "\u0639\u0627\u0644\u06cc \u0634\u062f! \u0627\u0632 \u0627\u06cc\u0646 \u0628\u0647 \u0628\u0639\u062f \u0627\u0633\u067e\u0627\u0631\u06a9 \u0641\u0642\u0637 \u0628\u0627 \u0635\u062f\u0627\u06cc \u062a\u0648 \u0628\u06cc\u062f\u0627\u0631 \u0645\u06cc\u200c\u0634\u0648\u062f. \u0627\u06af\u0631 \u062e\u0648\u0627\u0633\u062a\u06cc\u060c \u0627\u0632 \u0647\u0645\u0627\u0646 \u0635\u0641\u062d\u0647\u200c\u06cc \u062a\u0646\u0638\u06cc\u0645\u0627\u062a \u0645\u06cc\u200c\u062a\u0648\u0627\u0646\u06cc \u0628\u0647 \u062d\u0627\u0644\u062a \u00ab\u0647\u0645\u0647\u00bb \u0628\u0631\u06af\u0631\u062f\u0627\u0646\u06cc."

    goto :goto_0

    .line 220
    :cond_0
    const-string v1, "Done! Spark will now wake only to your voice. You can switch back to \u201ceveryone\u201d from the settings page anytime."

    .line 218
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v1, :cond_1

    const-string v1, "\u067e\u0627\u06cc\u0627\u0646"

    goto :goto_1

    :cond_1
    const-string v1, "Finish"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 223
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda7;-><init>(Lcom/spark/VoiceEnrollActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 225
    iget-boolean v2, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v2, :cond_2

    const-string v2, "\u0636\u0628\u0637 \u062f\u0648\u0628\u0627\u0631\u0647\u200c\u06cc \u0635\u062f\u0627"

    goto :goto_2

    :cond_2
    const-string v2, "Re-record my voice"

    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 228
    :cond_3
    iput-boolean v1, p0, Lcom/spark/VoiceEnrollActivity;->running:Z

    return-void
.end method

.method synthetic lambda$finishWithError$5$com-spark-VoiceEnrollActivity(Landroid/view/View;)V
    .locals 0

    .line 284
    invoke-direct {p0}, Lcom/spark/VoiceEnrollActivity;->onActionClicked()V

    return-void
.end method

.method synthetic lambda$finishWithError$6$com-spark-VoiceEnrollActivity()V
    .locals 3

    .line 279
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->statusText:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v1, :cond_0

    .line 280
    const-string v1, "\u062b\u0628\u062a \u0635\u062f\u0627 \u06a9\u0627\u0645\u0644 \u0646\u0634\u062f. \u062f\u0648\u0628\u0627\u0631\u0647 \u062a\u0644\u0627\u0634 \u06a9\u0646."

    goto :goto_0

    .line 281
    :cond_0
    const-string v1, "Enrollment failed. Please try again."

    .line 279
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 282
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v1, :cond_1

    const-string v1, "\u062a\u0644\u0627\u0634 \u062f\u0648\u0628\u0627\u0631\u0647"

    goto :goto_1

    :cond_1
    const-string v1, "Try again"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 284
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda1;-><init>(Lcom/spark/VoiceEnrollActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 285
    iput-boolean v1, p0, Lcom/spark/VoiceEnrollActivity;->running:Z

    return-void
.end method

.method synthetic lambda$onCreate$0$com-spark-VoiceEnrollActivity(Landroid/view/View;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Lcom/spark/VoiceEnrollActivity;->onActionClicked()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-spark-VoiceEnrollActivity(Landroid/view/View;)V
    .locals 0

    .line 102
    iget-boolean p1, p0, Lcom/spark/VoiceEnrollActivity;->running:Z

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/spark/VoiceEnrollActivity;->startEnrollment()V

    :cond_0
    return-void
.end method

.method synthetic lambda$setStatus$4$com-spark-VoiceEnrollActivity(Ljava/lang/String;)V
    .locals 1

    .line 269
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 12

    .line 45
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 46
    const-string p1, "sh"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/spark/VoiceEnrollActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/spark/VoiceEnrollActivity;->sh:Landroid/content/SharedPreferences;

    .line 47
    const-string v1, "s_language"

    const-string v2, "persian"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    .line 48
    invoke-virtual {p0}, Lcom/spark/VoiceEnrollActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v1, -0x1000000

    if-eqz p1, :cond_0

    .line 49
    invoke-virtual {p0}, Lcom/spark/VoiceEnrollActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 50
    invoke-virtual {p0}, Lcom/spark/VoiceEnrollActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 52
    :cond_0
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 53
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    const/4 v2, 0x1

    .line 54
    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 55
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 56
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x11

    .line 57
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v5, 0x18

    .line 58
    invoke-direct {p0, v5}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v6

    .line 59
    invoke-virtual {v3, v6, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 62
    iget-boolean v7, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v7, :cond_1

    const-string v7, "\u062b\u0628\u062a \u0635\u062f\u0627\u06cc \u0634\u0645\u0627"

    goto :goto_0

    :cond_1
    const-string v7, "Enroll Your Voice"

    :goto_0
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, -0x1

    .line 63
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41a00000    # 20.0f

    const/4 v9, 0x2

    .line 64
    invoke-virtual {v6, v9, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 65
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v8, 0x0

    .line 66
    invoke-virtual {v6, v8, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 67
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 69
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lcom/spark/VoiceEnrollActivity;->statusText:Landroid/widget/TextView;

    .line 70
    iget-boolean v10, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v10, :cond_2

    .line 71
    const-string v10, "\u0645\u06cc\u200c\u062e\u0648\u0627\u0647\u06cc\u0645 \u0627\u0633\u067e\u0627\u0631\u06a9 \u0641\u0642\u0637 \u0628\u0627 \u0635\u062f\u0627\u06cc \u0634\u0645\u0627 \u0628\u06cc\u062f\u0627\u0631 \u0634\u0648\u062f. \u0686\u0646\u062f \u0628\u0627\u0631 \u0639\u0628\u0627\u0631\u062a \u00ab\u0647\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9\u00bb \u0631\u0627 \u0645\u06cc\u200c\u06af\u0648\u06cc\u06cc\u062f \u062a\u0627 \u0635\u062f\u0627\u06cc\u062a\u0627\u0646 \u0631\u0627 \u06cc\u0627\u062f \u0628\u06af\u06cc\u0631\u062f."

    goto :goto_1

    .line 72
    :cond_2
    const-string v10, "Spark will only wake to your voice. You\'ll say \u201cHey Spark\u201d a few times so it can learn your voice."

    .line 70
    :goto_1
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    iget-object v6, p0, Lcom/spark/VoiceEnrollActivity;->statusText:Landroid/widget/TextView;

    const v10, -0x424243

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 74
    iget-object v6, p0, Lcom/spark/VoiceEnrollActivity;->statusText:Landroid/widget/TextView;

    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v6, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 75
    iget-object v6, p0, Lcom/spark/VoiceEnrollActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 76
    iget-object v6, p0, Lcom/spark/VoiceEnrollActivity;->statusText:Landroid/widget/TextView;

    const/16 v11, 0x10

    invoke-direct {p0, v11}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v5}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v5

    invoke-virtual {v6, v0, v11, v0, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 77
    iget-object v5, p0, Lcom/spark/VoiceEnrollActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    .line 80
    iget-boolean v6, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v6, :cond_3

    const-string v6, "\u0634\u0631\u0648\u0639"

    goto :goto_2

    :cond_3
    const-string v6, "Start"

    :goto_2
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    iget-object v5, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 82
    iget-object v5, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 83
    iget-object v5, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v5, v9, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 84
    iget-object v5, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    invoke-virtual {v5, v8, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 85
    iget-object v2, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    invoke-direct {p0, v7}, Lcom/spark/VoiceEnrollActivity;->pill(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 86
    iget-object v2, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    const/16 v5, 0x28

    invoke-direct {p0, v5}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v6

    const/16 v8, 0xd

    invoke-direct {p0, v8}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v5}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v8}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v6, v11, v5, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 87
    iget-object v2, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    new-instance v5, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0}, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda3;-><init>(Lcom/spark/VoiceEnrollActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    iget-object v2, p0, Lcom/spark/VoiceEnrollActivity;->actionBtn:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    .line 91
    iget-boolean v5, p0, Lcom/spark/VoiceEnrollActivity;->isPersian:Z

    if-eqz v5, :cond_4

    const-string v5, "\u0636\u0628\u0637 \u062f\u0648\u0628\u0627\u0631\u0647\u200c\u06cc \u0635\u062f\u0627"

    goto :goto_3

    :cond_4
    const-string v5, "Re-record my voice"

    :goto_3
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    iget-object v2, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 93
    iget-object v2, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    const v4, -0x1f1f20

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    iget-object v2, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 95
    iget-object v2, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    const v4, -0xa5a5a6

    invoke-direct {p0, v4}, Lcom/spark/VoiceEnrollActivity;->pillOutline(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 96
    iget-object v2, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    const/16 v4, 0x20

    invoke-direct {p0, v4}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xb

    invoke-direct {p0, v6}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v4}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v6}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v5, v8, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 97
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xe

    .line 99
    invoke-direct {p0, v4}, Lcom/spark/VoiceEnrollActivity;->dp(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 100
    iget-object v4, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    iget-object v2, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/spark/OpenWakeWordDetector;->loadProfile(Landroid/content/Context;)[F

    move-result-object v4

    if-eqz v4, :cond_5

    goto :goto_4

    :cond_5
    const/16 v0, 0x8

    :goto_4
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 102
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/spark/VoiceEnrollActivity$$ExternalSyntheticLambda4;-><init>(Lcom/spark/VoiceEnrollActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    iget-object v0, p0, Lcom/spark/VoiceEnrollActivity;->reBtn:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 105
    invoke-virtual {p1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 106
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 107
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 108
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    invoke-virtual {p0, v0}, Lcom/spark/VoiceEnrollActivity;->setContentView(Landroid/view/View;)V

    .line 112
    invoke-static {p1}, Lcom/spark/ScrollHintHelper;->attach(Landroid/widget/ScrollView;)V

    .line 113
    invoke-static {v0}, Lcom/spark/Fonts;->apply(Landroid/view/View;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 162
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x23f0

    if-ne p1, p2, :cond_0

    .line 163
    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_0

    .line 164
    invoke-direct {p0}, Lcom/spark/VoiceEnrollActivity;->startEnrollment()V

    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 133
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 134
    const-string v0, "com.spark.ASSISTANT_FG"

    invoke-direct {p0, v0}, Lcom/spark/VoiceEnrollActivity;->notifyService(Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 139
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 140
    const-string v0, "com.spark.ASSISTANT_BG"

    invoke-direct {p0, v0}, Lcom/spark/VoiceEnrollActivity;->notifyService(Ljava/lang/String;)V

    return-void
.end method
