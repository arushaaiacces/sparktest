.class public Lcom/spark/OpenWakeWordDetector;
.super Ljava/lang/Object;
.source "OpenWakeWordDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/spark/OpenWakeWordDetector$Listener;
    }
.end annotation


# static fields
.field private static final CLASSIFIER_FRAMES:I = 0x10

.field private static final EMB_DIM:I = 0x60

.field private static final FEAT_MAX:I = 0x78

.field private static final MEL_BINS:I = 0x20

.field private static final MEL_CONTEXT:I = 0x1e0

.field private static final MEL_MAX:I = 0x3ca

.field private static final MEL_WINDOW:I = 0x4c

.field public static final PROFILE_FILE:Ljava/lang/String; = "owner_voice.dat"

.field private static final RAW_TAIL:I = 0x6e0

.field private static final STEP:I = 0x500


# instance fields
.field private captureMode:Z

.field private final context:Landroid/content/Context;

.field private cooldownUntil:J

.field private embIn:Ljava/lang/String;

.field private embSession:Lai/onnxruntime/OrtSession;

.field private env:Lai/onnxruntime/OrtEnvironment;

.field private final featBuffer:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[F>;"
        }
    .end annotation
.end field

.field private volatile lastWakeEmbedding:[F

.field private final listener:Lcom/spark/OpenWakeWordDetector$Listener;

.field private final melBuffer:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[F>;"
        }
    .end annotation
.end field

.field private melIn:Ljava/lang/String;

.field private melSession:Lai/onnxruntime/OrtSession;

.field private final pending:[S

.field private pendingCount:I

.field private rawTail:[S

.field private volatile ready:Z

.field private final threshold:F

.field private final wakeAsset:Ljava/lang/String;

.field private wwIn:Ljava/lang/String;

.field private wwSession:Lai/onnxruntime/OrtSession;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;FLcom/spark/OpenWakeWordDetector$Listener;)V
    .locals 3

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 44
    new-array v1, v0, [S

    iput-object v1, p0, Lcom/spark/OpenWakeWordDetector;->rawTail:[S

    const/16 v1, 0x1400

    .line 45
    new-array v1, v1, [S

    iput-object v1, p0, Lcom/spark/OpenWakeWordDetector;->pending:[S

    .line 46
    iput v0, p0, Lcom/spark/OpenWakeWordDetector;->pendingCount:I

    .line 47
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/spark/OpenWakeWordDetector;->melBuffer:Ljava/util/ArrayList;

    .line 48
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    const-wide/16 v1, 0x0

    .line 49
    iput-wide v1, p0, Lcom/spark/OpenWakeWordDetector;->cooldownUntil:J

    .line 50
    iput-boolean v0, p0, Lcom/spark/OpenWakeWordDetector;->ready:Z

    .line 51
    iput-boolean v0, p0, Lcom/spark/OpenWakeWordDetector;->captureMode:Z

    const/4 v0, 0x0

    .line 52
    iput-object v0, p0, Lcom/spark/OpenWakeWordDetector;->lastWakeEmbedding:[F

    .line 57
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/spark/OpenWakeWordDetector;->context:Landroid/content/Context;

    .line 58
    iput-object p2, p0, Lcom/spark/OpenWakeWordDetector;->wakeAsset:Ljava/lang/String;

    .line 59
    iput p3, p0, Lcom/spark/OpenWakeWordDetector;->threshold:F

    .line 60
    iput-object p4, p0, Lcom/spark/OpenWakeWordDetector;->listener:Lcom/spark/OpenWakeWordDetector$Listener;

    return-void
.end method

.method private appendMel([[F)V
    .locals 2

    .line 237
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->melBuffer:Ljava/util/ArrayList;

    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 238
    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->melBuffer:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v0, 0x3ca

    if-le p1, v0, :cond_0

    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->melBuffer:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method public static cosine([F[F)F
    .locals 14

    const/high16 v0, -0x40800000    # -1.0f

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    .line 180
    array-length v1, p0

    array-length v2, p1

    if-eq v1, v2, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v4, v1

    move-wide v6, v4

    move-wide v8, v6

    .line 182
    :goto_0
    array-length v10, p0

    if-ge v3, v10, :cond_1

    aget v10, p0, v3

    aget v11, p1, v3

    mul-float v12, v10, v11

    float-to-double v12, v12

    add-double/2addr v6, v12

    mul-float/2addr v10, v10

    float-to-double v12, v10

    add-double/2addr v4, v12

    mul-float/2addr v11, v11

    float-to-double v10, v11

    add-double/2addr v8, v10

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    cmpl-double p0, v4, v1

    if-eqz p0, :cond_3

    cmpl-double p0, v8, v1

    if-nez p0, :cond_2

    goto :goto_1

    .line 184
    :cond_2
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    mul-double/2addr p0, v0

    div-double/2addr v6, p0

    double-to-float p0, v6

    return p0

    :cond_3
    :goto_1
    return v0
.end method

.method public static loadProfile(Landroid/content/Context;)[F
    .locals 5

    .line 197
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "owner_voice.dat"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 198
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    .line 199
    :cond_0
    :try_start_0
    new-instance p0, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 200
    :try_start_1
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readFloat()F

    .line 201
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 202
    new-array v2, v0, [F

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    .line 203
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readFloat()F

    move-result v4

    aput v4, v2, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 205
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v2

    :catchall_0
    move-exception v0

    .line 199
    :try_start_3
    invoke-virtual {p0}, Ljava/io/DataInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-object v1
.end method

.method public static loadProfileThreshold(Landroid/content/Context;F)F
    .locals 2

    .line 211
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "owner_voice.dat"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 212
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    return p1

    .line 213
    :cond_0
    :try_start_0
    new-instance p0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 214
    :try_start_1
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readFloat()F

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 215
    :try_start_2
    invoke-virtual {p0}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return v0

    :catchall_0
    move-exception v0

    .line 213
    :try_start_3
    invoke-virtual {p0}, Ljava/io/DataInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return p1
.end method

.method private meanOf(Ljava/util/ArrayList;)[F
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "[F>;)[F"
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 157
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    const/16 v0, 0x60

    .line 158
    new-array v1, v0, [F

    .line 159
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    :goto_0
    if-ge v4, v0, :cond_1

    aget v5, v1, v4

    aget v6, v3, v4

    add-float/2addr v5, v6

    aput v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ge v4, v0, :cond_3

    .line 160
    aget v2, v1, v4

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    aput v2, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    return-object v1

    :cond_4
    :goto_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private meanOfLast(Ljava/util/ArrayList;I)[F
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "[F>;I)[F"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 165
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_3

    .line 166
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, p2

    const/4 p2, 0x0

    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0x60

    .line 167
    new-array v3, v2, [F

    move v4, p2

    .line 169
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_2

    .line 170
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    move v6, p2

    :goto_1
    if-ge v6, v2, :cond_1

    .line 171
    aget v7, v3, v6

    aget v8, v5, v6

    add-float/2addr v7, v8

    aput v7, v3, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-nez v4, :cond_3

    return-object v0

    :cond_3
    :goto_2
    if-ge p2, v2, :cond_4

    .line 175
    aget p1, v3, p2

    int-to-float v0, v4

    div-float/2addr p1, v0

    aput p1, v3, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_4
    return-object v3

    :cond_5
    :goto_3
    return-object v0
.end method

.method private processStep([S)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->rawTail:[S

    array-length v0, v0

    const/16 v1, 0x500

    add-int/2addr v0, v1

    const/16 v2, 0x6e0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 115
    new-array v2, v0, [S

    sub-int/2addr v0, v1

    const/4 v3, 0x0

    if-lez v0, :cond_0

    .line 117
    iget-object v4, p0, Lcom/spark/OpenWakeWordDetector;->rawTail:[S

    array-length v5, v4

    sub-int/2addr v5, v0

    invoke-static {v4, v5, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 118
    :cond_0
    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p1, v3, v2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    iput-object v2, p0, Lcom/spark/OpenWakeWordDetector;->rawTail:[S

    .line 121
    array-length p1, v2

    new-array p1, p1, [F

    move v0, v3

    .line 122
    :goto_0
    iget-object v1, p0, Lcom/spark/OpenWakeWordDetector;->rawTail:[S

    array-length v2, v1

    if-ge v0, v2, :cond_1

    aget-short v1, v1, v0

    int-to-float v1, v1

    aput v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 123
    :cond_1
    invoke-direct {p0, p1}, Lcom/spark/OpenWakeWordDetector;->runMel([F)[[F

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/spark/OpenWakeWordDetector;->appendMel([[F)V

    .line 124
    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->melBuffer:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v0, 0x4c

    if-ge p1, v0, :cond_2

    return-void

    .line 126
    :cond_2
    invoke-direct {p0}, Lcom/spark/OpenWakeWordDetector;->runEmbedding()[F

    move-result-object p1

    .line 127
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v0, 0x78

    if-le p1, v0, :cond_3

    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v3, v1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 129
    :cond_3
    iget-boolean p1, p0, Lcom/spark/OpenWakeWordDetector;->captureMode:Z

    if-eqz p1, :cond_4

    return-void

    .line 130
    :cond_4
    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v0, 0x10

    if-ge p1, v0, :cond_5

    return-void

    .line 132
    :cond_5
    invoke-direct {p0}, Lcom/spark/OpenWakeWordDetector;->runWakeword()F

    move-result p1

    .line 133
    iget v1, p0, Lcom/spark/OpenWakeWordDetector;->threshold:F

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v4, p0, Lcom/spark/OpenWakeWordDetector;->cooldownUntil:J

    cmp-long p1, v1, v4

    if-ltz p1, :cond_6

    .line 134
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v4, 0x9c4

    add-long/2addr v1, v4

    iput-wide v1, p0, Lcom/spark/OpenWakeWordDetector;->cooldownUntil:J

    .line 135
    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    invoke-direct {p0, p1, v0}, Lcom/spark/OpenWakeWordDetector;->meanOfLast(Ljava/util/ArrayList;I)[F

    move-result-object p1

    iput-object p1, p0, Lcom/spark/OpenWakeWordDetector;->lastWakeEmbedding:[F

    .line 136
    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->melBuffer:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 137
    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 138
    new-array p1, v3, [S

    iput-object p1, p0, Lcom/spark/OpenWakeWordDetector;->rawTail:[S

    .line 139
    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->listener:Lcom/spark/OpenWakeWordDetector$Listener;

    if-eqz p1, :cond_6

    invoke-interface {p1}, Lcom/spark/OpenWakeWordDetector$Listener;->onWake()V

    :cond_6
    return-void
.end method

.method private readAsset(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 87
    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 88
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 89
    new-array v1, v1, [B

    .line 91
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    .line 93
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    .line 87
    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v0
.end method

.method private runEmbedding()[F
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 242
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->melBuffer:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x4c

    sub-int/2addr v0, v1

    const/16 v2, 0x980

    .line 243
    new-array v2, v2, [F

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    .line 245
    iget-object v5, p0, Lcom/spark/OpenWakeWordDetector;->melBuffer:Ljava/util/ArrayList;

    add-int v6, v0, v4

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    mul-int/lit8 v6, v4, 0x20

    const/16 v7, 0x20

    .line 246
    invoke-static {v5, v3, v2, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 248
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    .line 249
    iget-object v1, p0, Lcom/spark/OpenWakeWordDetector;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-static {v2}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v0

    .line 250
    :try_start_0
    iget-object v1, p0, Lcom/spark/OpenWakeWordDetector;->embSession:Lai/onnxruntime/OrtSession;

    iget-object v2, p0, Lcom/spark/OpenWakeWordDetector;->embIn:Ljava/lang/String;

    invoke-static {v2, v0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1, v2}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 251
    :try_start_1
    invoke-virtual {v1, v3}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v2

    check-cast v2, Lai/onnxruntime/OnnxTensor;

    .line 252
    invoke-virtual {v2}, Lai/onnxruntime/OnnxTensor;->getFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v2

    const/16 v4, 0x60

    .line 253
    new-array v5, v4, [F

    :goto_1
    if-ge v3, v4, :cond_1

    .line 254
    invoke-virtual {v2, v3}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v6

    aput v6, v5, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    if-eqz v1, :cond_2

    .line 256
    :try_start_2
    invoke-virtual {v1}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lai/onnxruntime/OnnxTensor;->close()V

    :cond_3
    return-object v5

    :catchall_0
    move-exception v2

    if-eqz v1, :cond_4

    .line 249
    :try_start_3
    invoke-virtual {v1}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz v0, :cond_5

    :try_start_5
    invoke-virtual {v0}, Lai/onnxruntime/OnnxTensor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw v1

    nop

    :array_0
    .array-data 8
        0x1
        0x4c
        0x20
        0x1
    .end array-data
.end method

.method private runMel([F)[[F
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 221
    array-length v0, p1

    int-to-long v0, v0

    const/4 v2, 0x2

    new-array v3, v2, [J

    const/4 v4, 0x0

    const-wide/16 v5, 0x1

    aput-wide v5, v3, v4

    const/4 v5, 0x1

    aput-wide v0, v3, v5

    .line 222
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-static {p1}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-static {v0, p1, v3}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object p1

    .line 223
    :try_start_0
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->melSession:Lai/onnxruntime/OrtSession;

    iget-object v1, p0, Lcom/spark/OpenWakeWordDetector;->melIn:Ljava/lang/String;

    invoke-static {v1, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 224
    :try_start_1
    invoke-virtual {v0, v4}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v1

    check-cast v1, Lai/onnxruntime/OnnxTensor;

    .line 225
    invoke-virtual {v1}, Lai/onnxruntime/OnnxTensor;->getFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    .line 226
    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v3

    const/16 v6, 0x20

    .line 227
    div-int/2addr v3, v6

    .line 228
    new-array v2, v2, [I

    aput v6, v2, v5

    aput v3, v2, v4

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[F

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_1

    move v7, v4

    :goto_1
    if-ge v7, v6, :cond_0

    .line 231
    aget-object v8, v2, v5

    mul-int/lit8 v9, v5, 0x20

    add-int/2addr v9, v7

    invoke-virtual {v1, v9}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v9

    const/high16 v10, 0x41200000    # 10.0f

    div-float/2addr v9, v10

    const/high16 v10, 0x40000000    # 2.0f

    add-float/2addr v9, v10

    aput v9, v8, v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 233
    :try_start_2
    invoke-virtual {v0}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_2
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lai/onnxruntime/OnnxTensor;->close()V

    :cond_3
    return-object v2

    :catchall_0
    move-exception v1

    if-eqz v0, :cond_4

    .line 222
    :try_start_3
    invoke-virtual {v0}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p1, :cond_5

    :try_start_5
    invoke-virtual {p1}, Lai/onnxruntime/OnnxTensor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw v0
.end method

.method private runWakeword()F
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 260
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x10

    sub-int/2addr v0, v1

    const/16 v2, 0x600

    .line 261
    new-array v2, v2, [F

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    .line 263
    iget-object v5, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    add-int v6, v0, v4

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    mul-int/lit8 v6, v4, 0x60

    const/16 v7, 0x60

    .line 264
    invoke-static {v5, v3, v2, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    .line 266
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    .line 267
    iget-object v1, p0, Lcom/spark/OpenWakeWordDetector;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-static {v2}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v0

    .line 268
    :try_start_0
    iget-object v1, p0, Lcom/spark/OpenWakeWordDetector;->wwSession:Lai/onnxruntime/OrtSession;

    iget-object v2, p0, Lcom/spark/OpenWakeWordDetector;->wwIn:Ljava/lang/String;

    invoke-static {v2, v0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1, v2}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 269
    :try_start_1
    invoke-virtual {v1, v3}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v2

    check-cast v2, Lai/onnxruntime/OnnxTensor;

    .line 270
    invoke-virtual {v2}, Lai/onnxruntime/OnnxTensor;->getFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v2

    .line 271
    invoke-virtual {v2, v3}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_1

    .line 272
    :try_start_2
    invoke-virtual {v1}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lai/onnxruntime/OnnxTensor;->close()V

    :cond_2
    return v2

    :catchall_0
    move-exception v2

    if-eqz v1, :cond_3

    .line 267
    :try_start_3
    invoke-virtual {v1}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz v0, :cond_4

    :try_start_5
    invoke-virtual {v0}, Lai/onnxruntime/OnnxTensor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw v1

    :array_0
    .array-data 8
        0x1
        0x10
        0x60
    .end array-data
.end method

.method public static saveProfile(Landroid/content/Context;[FF)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 188
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "owner_voice.dat"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 189
    new-instance p0, Ljava/io/DataOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 190
    :try_start_0
    invoke-virtual {p0, p2}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 191
    array-length p2, p1

    invoke-virtual {p0, p2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 192
    array-length p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    aget v1, p1, v0

    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeFloat(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 193
    :cond_0
    invoke-virtual {p0}, Ljava/io/DataOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 189
    :try_start_1
    invoke-virtual {p0}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
.end method


# virtual methods
.method public close()V
    .locals 1

    const/4 v0, 0x0

    .line 283
    iput-boolean v0, p0, Lcom/spark/OpenWakeWordDetector;->ready:Z

    .line 284
    :try_start_0
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->melSession:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 285
    :catch_0
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->embSession:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 286
    :catch_1
    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->wwSession:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_2
    return-void
.end method

.method public computeMeanEmbedding([S)[F
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/spark/OpenWakeWordDetector;->ready:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 147
    :cond_0
    invoke-virtual {p0}, Lcom/spark/OpenWakeWordDetector;->reset()V

    const/4 v0, 0x1

    .line 148
    iput-boolean v0, p0, Lcom/spark/OpenWakeWordDetector;->captureMode:Z

    .line 149
    :try_start_0
    array-length v0, p1

    invoke-virtual {p0, p1, v0}, Lcom/spark/OpenWakeWordDetector;->feed([SI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    const/4 p1, 0x0

    .line 150
    iput-boolean p1, p0, Lcom/spark/OpenWakeWordDetector;->captureMode:Z

    .line 151
    iget-object p1, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lcom/spark/OpenWakeWordDetector;->meanOf(Ljava/util/ArrayList;)[F

    move-result-object p1

    .line 152
    invoke-virtual {p0}, Lcom/spark/OpenWakeWordDetector;->reset()V

    return-object p1
.end method

.method public feed([SI)V
    .locals 6

    .line 97
    iget-boolean v0, p0, Lcom/spark/OpenWakeWordDetector;->ready:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :cond_1
    if-ge v1, p2, :cond_2

    .line 99
    iget v2, p0, Lcom/spark/OpenWakeWordDetector;->pendingCount:I

    rsub-int v2, v2, 0x1400

    sub-int v3, p2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 100
    iget-object v3, p0, Lcom/spark/OpenWakeWordDetector;->pending:[S

    iget v4, p0, Lcom/spark/OpenWakeWordDetector;->pendingCount:I

    invoke-static {p1, v1, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 101
    iget v3, p0, Lcom/spark/OpenWakeWordDetector;->pendingCount:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/spark/OpenWakeWordDetector;->pendingCount:I

    add-int/2addr v1, v2

    .line 103
    :goto_0
    iget v2, p0, Lcom/spark/OpenWakeWordDetector;->pendingCount:I

    const/16 v3, 0x500

    if-lt v2, v3, :cond_1

    .line 104
    new-array v2, v3, [S

    .line 105
    iget-object v4, p0, Lcom/spark/OpenWakeWordDetector;->pending:[S

    invoke-static {v4, v0, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 106
    iget-object v4, p0, Lcom/spark/OpenWakeWordDetector;->pending:[S

    iget v5, p0, Lcom/spark/OpenWakeWordDetector;->pendingCount:I

    sub-int/2addr v5, v3

    invoke-static {v4, v3, v4, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 107
    iget v4, p0, Lcom/spark/OpenWakeWordDetector;->pendingCount:I

    sub-int/2addr v4, v3

    iput v4, p0, Lcom/spark/OpenWakeWordDetector;->pendingCount:I

    .line 108
    :try_start_0
    invoke-direct {p0, v2}, Lcom/spark/OpenWakeWordDetector;->processStep([S)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public getLastWakeEmbedding()[F
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->lastWakeEmbedding:[F

    return-object v0
.end method

.method public init()Z
    .locals 5

    const-string v0, "oww/"

    .line 65
    :try_start_0
    invoke-static {}, Lai/onnxruntime/OrtEnvironment;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v1

    iput-object v1, p0, Lcom/spark/OpenWakeWordDetector;->env:Lai/onnxruntime/OrtEnvironment;

    .line 66
    new-instance v1, Lai/onnxruntime/OrtSession$SessionOptions;

    invoke-direct {v1}, Lai/onnxruntime/OrtSession$SessionOptions;-><init>()V

    const/4 v2, 0x1

    .line 67
    invoke-virtual {v1, v2}, Lai/onnxruntime/OrtSession$SessionOptions;->setIntraOpNumThreads(I)V

    .line 68
    iget-object v3, p0, Lcom/spark/OpenWakeWordDetector;->env:Lai/onnxruntime/OrtEnvironment;

    const-string v4, "oww/melspectrogram.onnx"

    invoke-direct {p0, v4}, Lcom/spark/OpenWakeWordDetector;->readAsset(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lai/onnxruntime/OrtEnvironment;->createSession([BLai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v3

    iput-object v3, p0, Lcom/spark/OpenWakeWordDetector;->melSession:Lai/onnxruntime/OrtSession;

    .line 69
    iget-object v3, p0, Lcom/spark/OpenWakeWordDetector;->env:Lai/onnxruntime/OrtEnvironment;

    const-string v4, "oww/embedding_model.onnx"

    invoke-direct {p0, v4}, Lcom/spark/OpenWakeWordDetector;->readAsset(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lai/onnxruntime/OrtEnvironment;->createSession([BLai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v3

    iput-object v3, p0, Lcom/spark/OpenWakeWordDetector;->embSession:Lai/onnxruntime/OrtSession;

    .line 70
    iget-object v3, p0, Lcom/spark/OpenWakeWordDetector;->env:Lai/onnxruntime/OrtEnvironment;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->wakeAsset:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/spark/OpenWakeWordDetector;->readAsset(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v3, v0, v1}, Lai/onnxruntime/OrtEnvironment;->createSession([BLai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/OpenWakeWordDetector;->wwSession:Lai/onnxruntime/OrtSession;

    .line 71
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->melSession:Lai/onnxruntime/OrtSession;

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->getInputNames()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/spark/OpenWakeWordDetector;->melIn:Ljava/lang/String;

    .line 72
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->embSession:Lai/onnxruntime/OrtSession;

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->getInputNames()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/spark/OpenWakeWordDetector;->embIn:Ljava/lang/String;

    .line 73
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->wwSession:Lai/onnxruntime/OrtSession;

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->getInputNames()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/spark/OpenWakeWordDetector;->wwIn:Ljava/lang/String;

    .line 74
    iput-boolean v2, p0, Lcom/spark/OpenWakeWordDetector;->ready:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v2

    :catchall_0
    move-exception v0

    .line 77
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lcom/spark/OpenWakeWordDetector;->ready:Z

    return v0
.end method

.method public isReady()Z
    .locals 1

    .line 83
    iget-boolean v0, p0, Lcom/spark/OpenWakeWordDetector;->ready:Z

    return v0
.end method

.method public reset()V
    .locals 2

    .line 276
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->melBuffer:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 277
    iget-object v0, p0, Lcom/spark/OpenWakeWordDetector;->featBuffer:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 278
    new-array v1, v0, [S

    iput-object v1, p0, Lcom/spark/OpenWakeWordDetector;->rawTail:[S

    .line 279
    iput v0, p0, Lcom/spark/OpenWakeWordDetector;->pendingCount:I

    return-void
.end method
