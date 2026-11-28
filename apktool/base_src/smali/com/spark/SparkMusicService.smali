.class public Lcom/spark/SparkMusicService;
.super Landroid/app/Service;
.source "SparkMusicService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/spark/SparkMusicService$Track;
    }
.end annotation


# static fields
.field public static final ACTION_MUSIC_STATE:Ljava/lang/String; = "com.spark.music.STATE"

.field public static final ACTION_NEXT:Ljava/lang/String; = "com.spark.music.NEXT"

.field public static final ACTION_PLAY_QUERY:Ljava/lang/String; = "com.spark.music.PLAY_QUERY"

.field public static final ACTION_PREV:Ljava/lang/String; = "com.spark.music.PREV"

.field public static final ACTION_SEEK:Ljava/lang/String; = "com.spark.music.SEEK"

.field public static final ACTION_STOP:Ljava/lang/String; = "com.spark.music.STOP"

.field public static final ACTION_TOGGLE:Ljava/lang/String; = "com.spark.music.TOGGLE"

.field private static final APP_NAME:Ljava/lang/String; = "Spark"

.field public static final CHANNEL_ID:Ljava/lang/String; = "spark_music"

.field public static final NOTIF_ID:I = 0x1e1f


# instance fields
.field private audiusHost:Ljava/lang/String;

.field private currentArt:Landroid/graphics/Bitmap;

.field private final executor:Ljava/util/concurrent/ExecutorService;

.field private final http:Lokhttp3/OkHttpClient;

.field private index:I

.field private final main:Landroid/os/Handler;

.field private player:Landroid/media/MediaPlayer;

.field private volatile prepared:Z

.field private final progressRunnable:Ljava/lang/Runnable;

.field private final queue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/spark/SparkMusicService$Track;",
            ">;"
        }
    .end annotation
.end field

.field private session:Landroid/support/v4/media/session/MediaSessionCompat;


# direct methods
.method public static synthetic $r8$lambda$qDXp8324RSiaJ1BmzFbXjAGodoo(Lcom/spark/SparkMusicService;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/SparkMusicService;->playCurrent()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 37
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/spark/SparkMusicService;->index:I

    .line 58
    iput-boolean v0, p0, Lcom/spark/SparkMusicService;->prepared:Z

    .line 60
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/spark/SparkMusicService;->main:Landroid/os/Handler;

    .line 61
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/SparkMusicService;->executor:Ljava/util/concurrent/ExecutorService;

    .line 62
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/spark/SparkMusicService;->http:Lokhttp3/OkHttpClient;

    .line 293
    new-instance v0, Lcom/spark/SparkMusicService$2;

    invoke-direct {v0, p0}, Lcom/spark/SparkMusicService$2;-><init>(Lcom/spark/SparkMusicService;)V

    iput-object v0, p0, Lcom/spark/SparkMusicService;->progressRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/spark/SparkMusicService;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->togglePlay()V

    return-void
.end method

.method static synthetic access$100(Lcom/spark/SparkMusicService;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->playNext()V

    return-void
.end method

.method static synthetic access$200(Lcom/spark/SparkMusicService;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->playPrev()V

    return-void
.end method

.method static synthetic access$300(Lcom/spark/SparkMusicService;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->stopEverything()V

    return-void
.end method

.method static synthetic access$400(Lcom/spark/SparkMusicService;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/spark/SparkMusicService;->seekTo(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/spark/SparkMusicService;)Landroid/media/MediaPlayer;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$600(Lcom/spark/SparkMusicService;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/spark/SparkMusicService;->prepared:Z

    return p0
.end method

.method static synthetic access$700(Lcom/spark/SparkMusicService;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->broadcastState()V

    return-void
.end method

.method static synthetic access$800(Lcom/spark/SparkMusicService;)Landroid/os/Handler;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/spark/SparkMusicService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method private actionIntent(Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 2

    .line 328
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/SparkMusicService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 331
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/high16 v1, 0xc000000

    invoke-static {p0, p1, v0, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    return-object p1
.end method

.method private broadcastState()V
    .locals 7

    .line 309
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->current()Lcom/spark/SparkMusicService$Track;

    move-result-object v0

    .line 310
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.spark.music.STATE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 311
    invoke-virtual {p0}, Lcom/spark/SparkMusicService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 312
    const-string v2, "title"

    if-eqz v0, :cond_0

    iget-object v3, v0, Lcom/spark/SparkMusicService$Track;->title:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v3, ""

    :goto_0
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 313
    const-string v2, "artist"

    if-eqz v0, :cond_1

    iget-object v3, v0, Lcom/spark/SparkMusicService$Track;->artist:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string v3, ""

    :goto_1
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 314
    const-string v2, "artwork"

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/spark/SparkMusicService$Track;->artworkUrl:Ljava/lang/String;

    goto :goto_2

    :cond_2
    const-string v0, ""

    :goto_2
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 317
    :try_start_0
    iget-object v3, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_3

    move v3, v0

    goto :goto_3

    :catch_0
    :cond_3
    move v3, v2

    .line 318
    :goto_3
    :try_start_1
    iget-boolean v4, p0, Lcom/spark/SparkMusicService;->prepared:Z

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :catch_1
    :cond_4
    move v4, v2

    .line 319
    :goto_4
    :try_start_2
    iget-boolean v5, p0, Lcom/spark/SparkMusicService;->prepared:Z

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v5}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    :cond_5
    move v5, v2

    .line 320
    :goto_5
    const-string v6, "playing"

    invoke-virtual {v1, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 321
    const-string v3, "position"

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 322
    const-string v3, "duration"

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 323
    iget-object v3, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    monitor-enter v3

    :try_start_3
    const-string v4, "hasQueue"

    iget-object v5, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v0, :cond_6

    goto :goto_6

    :cond_6
    move v0, v2

    :goto_6
    invoke-virtual {v1, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 324
    invoke-virtual {p0, v1}, Lcom/spark/SparkMusicService;->sendBroadcast(Landroid/content/Intent;)V

    return-void

    :catchall_0
    move-exception v0

    .line 323
    :try_start_4
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method private buildNotification()Landroid/app/Notification;
    .locals 7

    .line 335
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->current()Lcom/spark/SparkMusicService$Track;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 337
    :try_start_0
    iget-object v3, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :catch_0
    :cond_0
    move v3, v2

    .line 338
    :goto_0
    new-instance v4, Landroid/content/Intent;

    const-class v5, Lcom/spark/HomeActivity;

    invoke-direct {v4, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v5, 0x10000000

    .line 339
    invoke-virtual {v4, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v5, 0x4000000

    const/high16 v6, 0x8000000

    or-int/2addr v5, v6

    .line 341
    invoke-static {p0, v2, v4, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 343
    new-instance v5, Landroidx/core/app/NotificationCompat$Builder;

    const-string v6, "spark_music"

    invoke-direct {v5, p0, v6}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 344
    iget-object v6, v0, Lcom/spark/SparkMusicService$Track;->title:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string v6, "Spark Music"

    :goto_1
    invoke-virtual {v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v5

    if-eqz v0, :cond_2

    .line 345
    iget-object v0, v0, Lcom/spark/SparkMusicService$Track;->artist:Ljava/lang/String;

    goto :goto_2

    :cond_2
    const-string v0, ""

    :goto_2
    invoke-virtual {v5, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    sget v5, Lcom/spark/R$mipmap;->ic_launcher:I

    .line 346
    invoke-virtual {v0, v5}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    iget-object v5, p0, Lcom/spark/SparkMusicService;->currentArt:Landroid/graphics/Bitmap;

    .line 347
    invoke-virtual {v0, v5}, Landroidx/core/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 348
    invoke-virtual {v0, v4}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 349
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 350
    invoke-virtual {v0, v3}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 351
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v4, "com.spark.music.PREV"

    .line 352
    invoke-direct {p0, v4}, Lcom/spark/SparkMusicService;->actionIntent(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v4

    const v5, 0x1080025

    const-string v6, "prev"

    invoke-virtual {v0, v5, v6, v4}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    if-eqz v3, :cond_3

    const v3, 0x1080023

    goto :goto_3

    :cond_3
    const v3, 0x1080024

    .line 353
    :goto_3
    const-string v4, "com.spark.music.TOGGLE"

    .line 354
    invoke-direct {p0, v4}, Lcom/spark/SparkMusicService;->actionIntent(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v4

    .line 353
    const-string v5, "toggle"

    invoke-virtual {v0, v3, v5, v4}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v3, "com.spark.music.NEXT"

    .line 355
    invoke-direct {p0, v3}, Lcom/spark/SparkMusicService;->actionIntent(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v3

    const v4, 0x1080022

    const-string v5, "next"

    invoke-virtual {v0, v4, v5, v3}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v3, "close"

    .line 356
    const-string v4, "com.spark.music.STOP"

    invoke-direct {p0, v4}, Lcom/spark/SparkMusicService;->actionIntent(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v5

    const v6, 0x1080038

    invoke-virtual {v0, v6, v3, v5}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 357
    new-instance v3, Landroidx/media/app/NotificationCompat$MediaStyle;

    invoke-direct {v3}, Landroidx/media/app/NotificationCompat$MediaStyle;-><init>()V

    iget-object v5, p0, Lcom/spark/SparkMusicService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 359
    invoke-virtual {v5}, Landroid/support/v4/media/session/MediaSessionCompat;->getSessionToken()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroidx/media/app/NotificationCompat$MediaStyle;->setMediaSession(Landroid/support/v4/media/session/MediaSessionCompat$Token;)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object v3

    const/4 v5, 0x2

    filled-new-array {v2, v1, v5}, [I

    move-result-object v2

    .line 360
    invoke-virtual {v3, v2}, Landroidx/media/app/NotificationCompat$MediaStyle;->setShowActionsInCompactView([I)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object v2

    .line 361
    invoke-virtual {v2, v1}, Landroidx/media/app/NotificationCompat$MediaStyle;->setShowCancelButton(Z)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object v1

    .line 362
    invoke-direct {p0, v4}, Lcom/spark/SparkMusicService;->actionIntent(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/media/app/NotificationCompat$MediaStyle;->setCancelButtonIntent(Landroid/app/PendingIntent;)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object v1

    .line 363
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setStyle(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;

    .line 364
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method private createChannel()V
    .locals 4

    .line 373
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 374
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/spark/SparkMusicService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    .line 375
    const-string v1, "spark_music"

    invoke-static {v0, v1}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    if-nez v2, :cond_0

    .line 376
    const-string v2, "Spark Music"

    const/4 v3, 0x2

    invoke-static {v1, v2, v3}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Ljava/lang/CharSequence;I)Landroid/app/NotificationChannel;

    move-result-object v1

    const/4 v2, 0x0

    .line 377
    invoke-static {v1, v2}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Z)V

    .line 378
    invoke-static {v0, v1}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

.method private current()Lcom/spark/SparkMusicService$Track;
    .locals 3

    .line 178
    iget-object v0, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    monitor-enter v0

    .line 179
    :try_start_0
    iget v1, p0, Lcom/spark/SparkMusicService;->index:I

    if-ltz v1, :cond_1

    iget-object v2, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    goto :goto_0

    .line 180
    :cond_0
    iget-object v1, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    iget v2, p0, Lcom/spark/SparkMusicService;->index:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/spark/SparkMusicService$Track;

    monitor-exit v0

    return-object v1

    .line 179
    :cond_1
    :goto_0
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    :catchall_0
    move-exception v1

    .line 181
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private loadArt(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 204
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/spark/SparkMusicService;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda8;-><init>(Lcom/spark/SparkMusicService;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private playCurrent()V
    .locals 4

    .line 185
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->current()Lcom/spark/SparkMusicService$Track;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 187
    iput-boolean v1, p0, Lcom/spark/SparkMusicService;->prepared:Z

    const/4 v2, 0x0

    .line 188
    iput-object v2, p0, Lcom/spark/SparkMusicService;->currentArt:Landroid/graphics/Bitmap;

    .line 190
    :try_start_0
    iget-object v2, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->reset()V

    .line 191
    iget-object v2, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 192
    iget-object v2, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    iget-object v3, v0, Lcom/spark/SparkMusicService$Track;->streamUrl:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 193
    iget-object v2, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 195
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 197
    :goto_0
    invoke-direct {p0, v1}, Lcom/spark/SparkMusicService;->updateSession(Z)V

    .line 198
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->broadcastState()V

    .line 199
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->updateNotification()V

    .line 200
    iget-object v0, v0, Lcom/spark/SparkMusicService$Track;->artworkUrl:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/spark/SparkMusicService;->loadArt(Ljava/lang/String;)V

    return-void
.end method

.method private playNext()V
    .locals 3

    .line 226
    iget-object v0, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    monitor-enter v0

    .line 227
    :try_start_0
    iget-object v1, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 228
    :cond_0
    iget v1, p0, Lcom/spark/SparkMusicService;->index:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2

    iput v1, p0, Lcom/spark/SparkMusicService;->index:I

    .line 229
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 230
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->playCurrent()V

    return-void

    :catchall_0
    move-exception v1

    .line 229
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private playPrev()V
    .locals 3

    .line 234
    iget-object v0, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    monitor-enter v0

    .line 235
    :try_start_0
    iget-object v1, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 236
    :cond_0
    iget v1, p0, Lcom/spark/SparkMusicService;->index:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2

    iput v1, p0, Lcom/spark/SparkMusicService;->index:I

    .line 237
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 238
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->playCurrent()V

    return-void

    :catchall_0
    move-exception v1

    .line 237
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private postProgress()V
    .locals 2

    .line 304
    iget-object v0, p0, Lcom/spark/SparkMusicService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/spark/SparkMusicService;->progressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 305
    iget-object v0, p0, Lcom/spark/SparkMusicService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/spark/SparkMusicService;->progressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private resolveHost()Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    .line 137
    :try_start_0
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    const-string v2, "https://api.audius.co"

    invoke-virtual {v1, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    .line 138
    iget-object v2, p0, Lcom/spark/SparkMusicService;->http:Lokhttp3/OkHttpClient;

    invoke-virtual {v2, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 139
    :try_start_1
    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    if-nez v2, :cond_2

    if-eqz v1, :cond_1

    .line 143
    :try_start_2
    invoke-virtual {v1}, Lokhttp3/Response;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_1
    return-object v0

    .line 141
    :cond_2
    :try_start_3
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "data"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 142
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_5

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_3

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_4

    .line 143
    :try_start_4
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    :cond_4
    return-object v2

    :cond_5
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lokhttp3/Response;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :catchall_0
    move-exception v2

    if-eqz v1, :cond_6

    .line 138
    :try_start_5
    invoke-virtual {v1}, Lokhttp3/Response;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_2
    throw v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    :cond_7
    :goto_3
    return-object v0
.end method

.method private searchAndPlay(Ljava/lang/String;)V
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/spark/SparkMusicService;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda7;-><init>(Lcom/spark/SparkMusicService;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private searchTracks(Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/spark/SparkMusicService$Track;",
            ">;"
        }
    .end annotation

    const-string v0, "&app_name=Spark"

    .line 149
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 151
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/spark/SparkMusicService;->audiusHost:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/v1/tracks/search?query="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "UTF-8"

    .line 152
    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 153
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 154
    iget-object v0, p0, Lcom/spark/SparkMusicService;->http:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 155
    :try_start_1
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    .line 172
    :try_start_2
    invoke-virtual {p1}, Lokhttp3/Response;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_1
    return-object v1

    .line 157
    :cond_2
    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "data"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v0, :cond_4

    if-eqz p1, :cond_3

    .line 172
    :try_start_4
    invoke-virtual {p1}, Lokhttp3/Response;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :cond_3
    return-object v1

    :cond_4
    const/4 v2, 0x0

    .line 159
    :goto_1
    :try_start_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_8

    const/16 v3, 0x19

    if-ge v2, v3, :cond_8

    .line 160
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 161
    const-string v4, "is_streamable"

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_3

    .line 162
    :cond_5
    new-instance v4, Lcom/spark/SparkMusicService$Track;

    invoke-direct {v4}, Lcom/spark/SparkMusicService$Track;-><init>()V

    .line 163
    const-string v5, "id"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/spark/SparkMusicService$Track;->id:Ljava/lang/String;

    .line 164
    const-string v5, "title"

    const-string v6, "Track"

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/spark/SparkMusicService$Track;->title:Ljava/lang/String;

    .line 165
    const-string v5, "user"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 166
    const-string v6, ""

    if-eqz v5, :cond_6

    :try_start_6
    const-string v7, "name"

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_6
    move-object v5, v6

    :goto_2
    iput-object v5, v4, Lcom/spark/SparkMusicService$Track;->artist:Ljava/lang/String;

    .line 167
    const-string v5, "artwork"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 168
    const-string v5, "480x480"

    const-string v7, "150x150"

    invoke-virtual {v3, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_7
    iput-object v6, v4, Lcom/spark/SparkMusicService$Track;->artworkUrl:Ljava/lang/String;

    .line 169
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/spark/SparkMusicService;->audiusHost:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/v1/tracks/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v4, Lcom/spark/SparkMusicService$Track;->id:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/stream?app_name="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "Spark"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/spark/SparkMusicService$Track;->streamUrl:Ljava/lang/String;

    .line 170
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_8
    if-eqz p1, :cond_a

    .line 172
    :try_start_7
    invoke-virtual {p1}, Lokhttp3/Response;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    goto :goto_5

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_9

    .line 154
    :try_start_8
    invoke-virtual {p1}, Lokhttp3/Response;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p1

    :try_start_9
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_4
    throw v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    :catch_0
    :cond_a
    :goto_5
    return-object v1
.end method

.method private seekTo(I)V
    .locals 1

    .line 253
    :try_start_0
    iget-boolean v0, p0, Lcom/spark/SparkMusicService;->prepared:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 254
    :catch_0
    :cond_0
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->broadcastState()V

    return-void
.end method

.method private stopEverything()V
    .locals 2

    .line 258
    :try_start_0
    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 259
    iput-boolean v0, p0, Lcom/spark/SparkMusicService;->prepared:Z

    .line 260
    iget-object v0, p0, Lcom/spark/SparkMusicService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda9;-><init>(Lcom/spark/SparkMusicService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 v0, 0x1

    .line 266
    invoke-virtual {p0, v0}, Lcom/spark/SparkMusicService;->stopForeground(Z)V

    .line 267
    invoke-virtual {p0}, Lcom/spark/SparkMusicService;->stopSelf()V

    return-void
.end method

.method private togglePlay()V
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/spark/SparkMusicService;->prepared:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 244
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    goto :goto_0

    .line 245
    :cond_1
    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 247
    :catch_0
    :goto_0
    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/spark/SparkMusicService;->updateSession(Z)V

    .line 248
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->broadcastState()V

    .line 249
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->updateNotification()V

    :cond_2
    :goto_1
    return-void
.end method

.method private updateNotification()V
    .locals 3

    .line 368
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/spark/SparkMusicService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    const/16 v1, 0x1e1f

    .line 369
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->buildNotification()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_0
    return-void
.end method

.method private updateSession(Z)V
    .locals 6

    .line 271
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->current()Lcom/spark/SparkMusicService$Track;

    move-result-object v0

    .line 272
    new-instance v1, Landroid/support/v4/media/MediaMetadataCompat$Builder;

    invoke-direct {v1}, Landroid/support/v4/media/MediaMetadataCompat$Builder;-><init>()V

    if-eqz v0, :cond_0

    .line 274
    const-string v2, "android.media.metadata.TITLE"

    iget-object v3, v0, Lcom/spark/SparkMusicService$Track;->title:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    .line 275
    const-string v2, "android.media.metadata.ARTIST"

    iget-object v0, v0, Lcom/spark/SparkMusicService$Track;->artist:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    .line 277
    :cond_0
    iget-object v0, p0, Lcom/spark/SparkMusicService;->currentArt:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    const-string v2, "android.media.metadata.ALBUM_ART"

    invoke-virtual {v1, v2, v0}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    :cond_1
    const-wide/16 v2, 0x0

    .line 278
    :try_start_0
    const-string v0, "android.media.metadata.DURATION"

    iget-boolean v4, p0, Lcom/spark/SparkMusicService;->prepared:Z

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v4

    int-to-long v4, v4

    goto :goto_0

    :cond_2
    move-wide v4, v2

    :goto_0
    invoke-virtual {v1, v0, v4, v5}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putLong(Ljava/lang/String;J)Landroid/support/v4/media/MediaMetadataCompat$Builder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 279
    :catch_0
    iget-object v0, p0, Lcom/spark/SparkMusicService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v1}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->build()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setMetadata(Landroid/support/v4/media/MediaMetadataCompat;)V

    if-eqz p1, :cond_3

    const/4 p1, 0x3

    goto :goto_1

    :cond_3
    const/4 p1, 0x2

    .line 282
    :goto_1
    :try_start_1
    iget-boolean v0, p0, Lcom/spark/SparkMusicService;->prepared:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    int-to-long v0, v0

    move-wide v2, v0

    .line 283
    :catch_1
    :cond_4
    new-instance v0, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    invoke-direct {v0}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;-><init>()V

    const-wide/16 v4, 0x337

    .line 284
    invoke-virtual {v0, v4, v5}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setActions(J)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 288
    invoke-virtual {v0, p1, v2, v3, v1}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setState(IJF)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    move-result-object p1

    .line 289
    invoke-virtual {p1}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->build()Landroid/support/v4/media/session/PlaybackStateCompat;

    move-result-object p1

    .line 290
    iget-object v0, p0, Lcom/spark/SparkMusicService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0, p1}, Landroid/support/v4/media/session/MediaSessionCompat;->setPlaybackState(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$loadArt$4$com-spark-SparkMusicService()V
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/spark/SparkMusicService;->updateSession(Z)V

    .line 216
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->updateNotification()V

    .line 217
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->broadcastState()V

    return-void
.end method

.method synthetic lambda$loadArt$5$com-spark-SparkMusicService(Ljava/lang/String;)V
    .locals 3

    .line 207
    :try_start_0
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 208
    iget-object v0, p0, Lcom/spark/SparkMusicService;->http:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 209
    :try_start_1
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 220
    :try_start_2
    invoke-virtual {p1}, Lokhttp3/Response;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    return-void

    .line 210
    :cond_1
    :try_start_3
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v0

    .line 211
    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 213
    iput-object v0, p0, Lcom/spark/SparkMusicService;->currentArt:Landroid/graphics/Bitmap;

    .line 214
    iget-object v0, p0, Lcom/spark/SparkMusicService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda6;-><init>(Lcom/spark/SparkMusicService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_2
    if-eqz p1, :cond_4

    .line 220
    :try_start_4
    invoke-virtual {p1}, Lokhttp3/Response;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_3

    .line 208
    :try_start_5
    invoke-virtual {p1}, Lokhttp3/Response;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    :cond_4
    :goto_1
    return-void
.end method

.method synthetic lambda$onCreate$0$com-spark-SparkMusicService(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->playNext()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-spark-SparkMusicService(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 78
    iput-boolean v0, p0, Lcom/spark/SparkMusicService;->prepared:Z

    .line 79
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 80
    invoke-direct {p0, v0}, Lcom/spark/SparkMusicService;->updateSession(Z)V

    .line 81
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->postProgress()V

    .line 82
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->broadcastState()V

    .line 83
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->updateNotification()V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-spark-SparkMusicService(Landroid/media/MediaPlayer;II)Z
    .locals 0

    .line 85
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->playNext()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$searchAndPlay$3$com-spark-SparkMusicService(Ljava/lang/String;)V
    .locals 2

    .line 119
    :try_start_0
    iget-object v0, p0, Lcom/spark/SparkMusicService;->audiusHost:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/spark/SparkMusicService;->resolveHost()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/SparkMusicService;->audiusHost:Ljava/lang/String;

    .line 120
    :cond_0
    iget-object v0, p0, Lcom/spark/SparkMusicService;->audiusHost:Ljava/lang/String;

    if-nez v0, :cond_1

    return-void

    .line 121
    :cond_1
    invoke-direct {p0, p1}, Lcom/spark/SparkMusicService;->searchTracks(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 122
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 123
    :cond_2
    iget-object v0, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 124
    :try_start_1
    iget-object v1, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 125
    iget-object v1, p0, Lcom/spark/SparkMusicService;->queue:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 p1, 0x0

    .line 126
    iput p1, p0, Lcom/spark/SparkMusicService;->index:I

    .line 127
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    :try_start_2
    iget-object p1, p0, Lcom/spark/SparkMusicService;->main:Landroid/os/Handler;

    new-instance v0, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda10;-><init>(Lcom/spark/SparkMusicService;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 127
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 130
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method synthetic lambda$stopEverything$6$com-spark-SparkMusicService()V
    .locals 3

    .line 261
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.spark.music.STATE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 262
    invoke-virtual {p0}, Lcom/spark/SparkMusicService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 263
    const-string v1, "closed"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 264
    invoke-virtual {p0, v0}, Lcom/spark/SparkMusicService;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 73
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 74
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->createChannel()V

    .line 75
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    .line 76
    new-instance v1, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda11;-><init>(Lcom/spark/SparkMusicService;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 77
    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda4;-><init>(Lcom/spark/SparkMusicService;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 85
    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda5;-><init>(Lcom/spark/SparkMusicService;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 86
    new-instance v0, Landroid/support/v4/media/session/MediaSessionCompat;

    const-string v1, "SparkMusic"

    invoke-direct {v0, p0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/spark/SparkMusicService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 87
    new-instance v1, Lcom/spark/SparkMusicService$1;

    invoke-direct {v1, p0}, Lcom/spark/SparkMusicService$1;-><init>(Lcom/spark/SparkMusicService;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setCallback(Landroid/support/v4/media/session/MediaSessionCompat$Callback;)V

    .line 95
    iget-object v0, p0, Lcom/spark/SparkMusicService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 385
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 386
    iget-object v0, p0, Lcom/spark/SparkMusicService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/spark/SparkMusicService;->progressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 387
    :try_start_0
    iget-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/spark/SparkMusicService;->player:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 388
    :catch_0
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/spark/SparkMusicService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    iget-object v0, p0, Lcom/spark/SparkMusicService;->session:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 389
    :catch_1
    :cond_1
    iget-object v0, p0, Lcom/spark/SparkMusicService;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    const/16 p2, 0x1e1f

    .line 100
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->buildNotification()Landroid/app/Notification;

    move-result-object p3

    invoke-virtual {p0, p2, p3}, Lcom/spark/SparkMusicService;->startForeground(ILandroid/app/Notification;)V

    const/4 p2, 0x2

    if-eqz p1, :cond_7

    .line 101
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_0

    goto/16 :goto_1

    .line 102
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "com.spark.music.STOP"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_1
    const-string v0, "com.spark.music.SEEK"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_2
    const-string v0, "com.spark.music.PREV"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_3
    const-string v0, "com.spark.music.NEXT"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4

    goto :goto_0

    :cond_4
    move v2, p2

    goto :goto_0

    :sswitch_4
    const-string v0, "com.spark.music.TOGGLE"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_5
    const-string v0, "com.spark.music.PLAY_QUERY"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_6

    goto :goto_0

    :cond_6
    move v2, v1

    :goto_0
    packed-switch v2, :pswitch_data_0

    goto :goto_1

    .line 111
    :pswitch_0
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->stopEverything()V

    goto :goto_1

    .line 110
    :pswitch_1
    const-string p3, "pos"

    invoke-virtual {p1, p3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/spark/SparkMusicService;->seekTo(I)V

    goto :goto_1

    .line 109
    :pswitch_2
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->playPrev()V

    goto :goto_1

    .line 108
    :pswitch_3
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->playNext()V

    goto :goto_1

    .line 107
    :pswitch_4
    invoke-direct {p0}, Lcom/spark/SparkMusicService;->togglePlay()V

    goto :goto_1

    .line 104
    :pswitch_5
    const-string p3, "query"

    invoke-virtual {p1, p3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 105
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/spark/SparkMusicService;->searchAndPlay(Ljava/lang/String;)V

    :cond_7
    :goto_1
    return p2

    :sswitch_data_0
    .sparse-switch
        -0x7bfe8abc -> :sswitch_5
        -0x76e0dfc5 -> :sswitch_4
        0x2817019a -> :sswitch_3
        0x281818da -> :sswitch_2
        0x2819451f -> :sswitch_1
        0x28197ea9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
