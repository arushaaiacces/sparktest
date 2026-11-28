.class public Lcom/spark/SparkAccessibilityService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "SparkAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/spark/SparkAccessibilityService$AgentCallback;,
        Lcom/spark/SparkAccessibilityService$NodeMeta;
    }
.end annotation


# static fields
.field private static final MAX_STEPS:I = 0x32

.field private static instance:Lcom/spark/SparkAccessibilityService;


# instance fields
.field private final actionHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile agentActive:Z

.field private agentStepCounter:I

.field private currentCall:Lokhttp3/Call;

.field private currentCallback:Lcom/spark/SparkAccessibilityService$AgentCallback;

.field private currentGoal:Ljava/lang/String;

.field private elementIdCounter:I

.field private floatingOverlayView:Landroid/view/View;

.field private final httpClient:Lokhttp3/OkHttpClient;

.field private final mainHandler:Landroid/os/Handler;

.field private overlayVideoPlayer:Landroid/media/MediaPlayer;

.field private final screenNodeMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final stepRunnable:Ljava/lang/Runnable;

.field private tvOverlayStatus:Landroid/widget/TextView;

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public static synthetic $r8$lambda$YGnqy-zUT9MEpilWFks_MW246kg(Lcom/spark/SparkAccessibilityService;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->hideFloatingOverlay()V

    return-void
.end method

.method public static synthetic $r8$lambda$YLOtKZQyqe3gnkBelek07LT4cLk(Lcom/spark/SparkAccessibilityService;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->executeAgentNextStep()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 43
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/spark/SparkAccessibilityService;->mainHandler:Landroid/os/Handler;

    .line 44
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/spark/SparkAccessibilityService;->httpClient:Lokhttp3/OkHttpClient;

    .line 56
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/spark/SparkAccessibilityService;->screenNodeMap:Landroid/util/SparseArray;

    const/4 v0, 0x1

    .line 58
    iput v0, p0, Lcom/spark/SparkAccessibilityService;->elementIdCounter:I

    .line 60
    const-string v0, ""

    iput-object v0, p0, Lcom/spark/SparkAccessibilityService;->currentGoal:Ljava/lang/String;

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/spark/SparkAccessibilityService;->actionHistory:Ljava/util/List;

    const/4 v0, 0x0

    .line 67
    iput v0, p0, Lcom/spark/SparkAccessibilityService;->agentStepCounter:I

    .line 70
    iput-boolean v0, p0, Lcom/spark/SparkAccessibilityService;->agentActive:Z

    .line 72
    new-instance v0, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda10;-><init>(Lcom/spark/SparkAccessibilityService;)V

    iput-object v0, p0, Lcom/spark/SparkAccessibilityService;->stepRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/spark/SparkAccessibilityService;->getCachedAssetFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/spark/SparkAccessibilityService;)Landroid/media/MediaPlayer;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/spark/SparkAccessibilityService;->overlayVideoPlayer:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$102(Lcom/spark/SparkAccessibilityService;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/spark/SparkAccessibilityService;->overlayVideoPlayer:Landroid/media/MediaPlayer;

    return-object p1
.end method

.method static synthetic access$200(Lcom/spark/SparkAccessibilityService;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/spark/SparkAccessibilityService;->agentActive:Z

    return p0
.end method

.method static synthetic access$300(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->finishAgent(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/spark/SparkAccessibilityService;)Landroid/os/Handler;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/spark/SparkAccessibilityService;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/spark/SparkAccessibilityService;)Z
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->isPersianPref()Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->handleAgentDecision(Ljava/lang/String;)V

    return-void
.end method

.method private executeAgentNextStep()V
    .locals 4

    .line 262
    iget-boolean v0, p0, Lcom/spark/SparkAccessibilityService;->agentActive:Z

    if-nez v0, :cond_0

    return-void

    .line 263
    :cond_0
    iget v0, p0, Lcom/spark/SparkAccessibilityService;->agentStepCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/spark/SparkAccessibilityService;->agentStepCounter:I

    const/16 v1, 0x32

    if-le v0, v1, :cond_2

    .line 265
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->isPersianPref()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u062a\u0639\u062f\u0627\u062f \u06af\u0627\u0645\u200c\u0647\u0627 \u0628\u06cc\u0634 \u0627\u0632 \u062d\u062f \u0645\u062c\u0627\u0632 \u0634\u062f."

    goto :goto_0

    :cond_1
    const-string v0, "Exceeded the maximum number of steps."

    :goto_0
    invoke-direct {p0, v0}, Lcom/spark/SparkAccessibilityService;->finishAgent(Ljava/lang/String;)V

    return-void

    .line 269
    :cond_2
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->getActiveApplicationRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 270
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    const-string v1, "Unknown"

    .line 272
    :goto_1
    invoke-direct {p0, v0}, Lcom/spark/SparkAccessibilityService;->serializeCurrentScreen(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v0

    .line 274
    iget-object v2, p0, Lcom/spark/SparkAccessibilityService;->currentCallback:Lcom/spark/SparkAccessibilityService$AgentCallback;

    if-eqz v2, :cond_5

    .line 275
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->isPersianPref()Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "\u062f\u0631 \u062d\u0627\u0644 \u0628\u0631\u0631\u0633\u06cc \u0635\u0641\u062d\u0647..."

    goto :goto_2

    :cond_4
    const-string v3, "Analyzing the screen..."

    :goto_2
    invoke-interface {v2, v3}, Lcom/spark/SparkAccessibilityService$AgentCallback;->onStatus(Ljava/lang/String;)V

    .line 278
    :cond_5
    invoke-direct {p0, v1, v0}, Lcom/spark/SparkAccessibilityService;->sendStateToAgentBackend(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private findFirstEditableNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 655
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p1

    :cond_1
    const/4 v1, 0x0

    .line 657
    :goto_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 658
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 659
    invoke-direct {p0, v2}, Lcom/spark/SparkAccessibilityService;->findFirstEditableNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private findNodeByBounds(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_1

    .line 641
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 642
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 643
    invoke-virtual {v1, p2}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p1

    :cond_1
    const/4 v1, 0x0

    .line 645
    :goto_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 646
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 647
    invoke-direct {p0, v2, p2}, Lcom/spark/SparkAccessibilityService;->findNodeByBounds(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
.end method

.method private finishAgent(Ljava/lang/String;)V
    .locals 3

    .line 518
    iget-boolean v0, p0, Lcom/spark/SparkAccessibilityService;->agentActive:Z

    const/4 v1, 0x0

    .line 519
    iput-boolean v1, p0, Lcom/spark/SparkAccessibilityService;->agentActive:Z

    .line 520
    iget-object v1, p0, Lcom/spark/SparkAccessibilityService;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/spark/SparkAccessibilityService;->stepRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 521
    iget-object v1, p0, Lcom/spark/SparkAccessibilityService;->currentCall:Lokhttp3/Call;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 522
    :try_start_0
    invoke-interface {v1}, Lokhttp3/Call;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 523
    :catch_0
    iput-object v2, p0, Lcom/spark/SparkAccessibilityService;->currentCall:Lokhttp3/Call;

    :cond_0
    if-nez v0, :cond_1

    .line 525
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->currentCallback:Lcom/spark/SparkAccessibilityService$AgentCallback;

    if-nez v0, :cond_1

    return-void

    .line 527
    :cond_1
    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->updateFloatingText(Ljava/lang/String;)V

    .line 529
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->currentCallback:Lcom/spark/SparkAccessibilityService$AgentCallback;

    if-eqz v0, :cond_2

    .line 530
    invoke-interface {v0, p1}, Lcom/spark/SparkAccessibilityService$AgentCallback;->onComplete(Ljava/lang/String;)V

    .line 531
    iput-object v2, p0, Lcom/spark/SparkAccessibilityService;->currentCallback:Lcom/spark/SparkAccessibilityService$AgentCallback;

    .line 534
    :cond_2
    iget-object p1, p0, Lcom/spark/SparkAccessibilityService;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda8;-><init>(Lcom/spark/SparkAccessibilityService;)V

    const-wide/16 v1, 0x898

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private getActiveApplicationRoot()Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 4

    .line 327
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 333
    :cond_0
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getWindows()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 335
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 336
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 337
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private getCachedAssetFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 192
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 193
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p2, v1, v3

    if-lez p2, :cond_0

    return-object v0

    .line 197
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 199
    :catch_0
    :try_start_1
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string v1, "sc/"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 201
    :goto_0
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/16 v1, 0x2000

    .line 202
    :try_start_2
    new-array v1, v1, [B

    .line 204
    :goto_1
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    invoke-virtual {p2, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 205
    :cond_1
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 206
    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 207
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    return-object v0

    :catchall_0
    move-exception p1

    .line 201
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

.method private getInstalledAppsJson()Lorg/json/JSONArray;
    .locals 7

    .line 405
    const-string v0, "sh"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/spark/SparkAccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 406
    const-string v2, "apps"

    const-string v3, "[]"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 408
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 409
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v0, :cond_0

    return-object v2

    .line 412
    :catch_0
    :cond_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 414
    :try_start_1
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 415
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 416
    const-string v4, "android.intent.category.LAUNCHER"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 417
    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 419
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 420
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v4, :cond_1

    .line 421
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 422
    const-string v5, "name"

    invoke-virtual {v3, v2}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 423
    const-string v5, "package"

    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 424
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    :cond_2
    return-object v0
.end method

.method public static getInstance()Lcom/spark/SparkAccessibilityService;
    .locals 1

    .line 234
    sget-object v0, Lcom/spark/SparkAccessibilityService;->instance:Lcom/spark/SparkAccessibilityService;

    return-object v0
.end method

.method private handleAgentDecision(Ljava/lang/String;)V
    .locals 12

    .line 432
    const-string v0, "down"

    const-string v1, "finish"

    const-string v2, ""

    .line 0
    const-string v3, "Notice: Element "

    const-string v4, "["

    .line 432
    iget-boolean v5, p0, Lcom/spark/SparkAccessibilityService;->agentActive:Z

    if-nez v5, :cond_0

    return-void

    .line 434
    :cond_0
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 435
    const-string p1, "action"

    invoke-virtual {v5, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 436
    const-string v6, "thought"

    invoke-virtual {v5, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 438
    iget-object v7, p0, Lcom/spark/SparkAccessibilityService;->actionHistory:Ljava/util/List;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/spark/SparkAccessibilityService;->agentStepCounter:I

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] "

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 440
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 441
    invoke-direct {p0, v6}, Lcom/spark/SparkAccessibilityService;->updateFloatingText(Ljava/lang/String;)V

    .line 442
    iget-object v4, p0, Lcom/spark/SparkAccessibilityService;->currentCallback:Lcom/spark/SparkAccessibilityService$AgentCallback;

    if-eqz v4, :cond_1

    .line 443
    invoke-interface {v4, v6}, Lcom/spark/SparkAccessibilityService$AgentCallback;->onStatus(Ljava/lang/String;)V

    .line 447
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, 0x1

    const/4 v11, -0x1

    sparse-switch v4, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "navigate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move p1, v7

    goto :goto_1

    :sswitch_1
    const-string v1, "click"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_1

    :sswitch_2
    const-string v1, "type"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move p1, v10

    goto :goto_1

    :sswitch_3
    const-string v1, "open_app"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move p1, v8

    goto :goto_1

    :sswitch_4
    const-string v1, "scroll"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move p1, v9

    goto :goto_1

    :sswitch_5
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_2

    const/4 p1, 0x5

    goto :goto_1

    :cond_2
    :goto_0
    move p1, v11

    :goto_1
    const-string v1, "element_id"

    if-eqz p1, :cond_f

    const-wide/16 v3, 0x320

    if-eq p1, v10, :cond_e

    if-eq p1, v9, :cond_c

    if-eq p1, v8, :cond_6

    if-eq p1, v7, :cond_4

    .line 501
    :try_start_1
    const-string p1, "message"

    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->isPersianPref()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "\u062a\u0633\u06a9 \u0627\u0646\u062c\u0627\u0645 \u0634\u062f."

    goto :goto_2

    :cond_3
    const-string v0, "Task completed."

    :goto_2
    invoke-virtual {v5, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 502
    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->finishAgent(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 494
    :cond_4
    const-string p1, "button"

    const-string v0, "back"

    invoke-virtual {v5, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 495
    const-string v0, "home"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->goHome()V

    goto :goto_3

    :cond_5
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->goBack()V

    .line 496
    :goto_3
    invoke-direct {p0, v3, v4}, Lcom/spark/SparkAccessibilityService;->scheduleNextStep(J)V

    goto/16 :goto_7

    .line 471
    :cond_6
    const-string p1, "package_name"

    invoke-virtual {v5, p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 472
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 473
    const-string p1, "app_name"

    invoke-virtual {v5, p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 476
    :cond_7
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 477
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->isPersianPref()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "\u062f\u0631 \u062d\u0627\u0644 \u0628\u0627\u0632 \u06a9\u0631\u062f\u0646 \u0628\u0631\u0646\u0627\u0645\u0647..."

    goto :goto_4

    :cond_8
    const-string v0, "Opening the app..."

    :goto_4
    move-object v6, v0

    .line 479
    :cond_9
    invoke-direct {p0, v6}, Lcom/spark/SparkAccessibilityService;->updateFloatingText(Ljava/lang/String;)V

    .line 481
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->getActiveApplicationRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 482
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 483
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 485
    :cond_a
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-wide/16 v0, 0x3e8

    .line 486
    invoke-direct {p0, v0, v1}, Lcom/spark/SparkAccessibilityService;->scheduleNextStep(J)V

    goto :goto_7

    .line 488
    :cond_b
    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->launchAppByPackage(Ljava/lang/String;)V

    const-wide/16 v0, 0x8fc

    .line 489
    invoke-direct {p0, v0, v1}, Lcom/spark/SparkAccessibilityService;->scheduleNextStep(J)V

    goto :goto_7

    .line 465
    :cond_c
    const-string p1, "direction"

    invoke-virtual {v5, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 466
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->scrollDown()V

    goto :goto_5

    :cond_d
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->scrollUp()V

    :goto_5
    const-wide/16 v0, 0x384

    .line 467
    invoke-direct {p0, v0, v1}, Lcom/spark/SparkAccessibilityService;->scheduleNextStep(J)V

    goto :goto_7

    .line 458
    :cond_e
    invoke-virtual {v5, v1, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    .line 459
    const-string v0, "text"

    invoke-virtual {v5, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 460
    invoke-direct {p0, p1, v0}, Lcom/spark/SparkAccessibilityService;->performTypeById(ILjava/lang/String;)Z

    .line 461
    invoke-direct {p0, v3, v4}, Lcom/spark/SparkAccessibilityService;->scheduleNextStep(J)V

    goto :goto_7

    .line 449
    :cond_f
    invoke-virtual {v5, v1, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    .line 450
    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->performGuaranteedClick(I)Z

    move-result v0

    if-nez v0, :cond_10

    .line 452
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->actionHistory:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " was not responsive."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_10
    const-wide/16 v0, 0x3b6

    .line 454
    invoke-direct {p0, v0, v1}, Lcom/spark/SparkAccessibilityService;->scheduleNextStep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_7

    .line 507
    :catch_0
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->isPersianPref()Z

    move-result p1

    if-eqz p1, :cond_11

    const-string p1, "\u062e\u0637\u0627 \u062f\u0631 \u067e\u0631\u062f\u0627\u0632\u0634 \u062f\u0633\u062a\u0648\u0631 \u0647\u0648\u0634 \u0645\u0635\u0646\u0648\u0639\u06cc."

    goto :goto_6

    :cond_11
    const-string p1, "Error processing the AI command."

    :goto_6
    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->finishAgent(Ljava/lang/String;)V

    :goto_7
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x4bf6736d -> :sswitch_5
        -0x361a1933 -> :sswitch_4
        -0x1e0f6554 -> :sswitch_3
        0x368f3a -> :sswitch_2
        0x5a5c588 -> :sswitch_1
        0x7d518571 -> :sswitch_0
    .end sparse-switch
.end method

.method private hideFloatingOverlay()V
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda9;-><init>(Lcom/spark/SparkAccessibilityService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private isPersianPref()Z
    .locals 3

    .line 238
    const-string v0, "sh"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/spark/SparkAccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "s_language"

    const-string v2, "persian"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private launchAppByName(Ljava/lang/String;)V
    .locals 7

    .line 666
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 667
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 668
    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    .line 670
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 671
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 672
    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->normalizeAppName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 674
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 675
    invoke-virtual {v3, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 676
    iget-object v5, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 678
    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v5, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 679
    :cond_1
    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_0

    const/high16 p1, 0x10200000

    .line 681
    invoke-virtual {v3, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 682
    invoke-virtual {p0, v3}, Lcom/spark/SparkAccessibilityService;->startActivity(Landroid/content/Intent;)V

    :cond_2
    return-void
.end method

.method private launchAppByPackage(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 391
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 393
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 394
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_1

    const/high16 v0, 0x10200000

    .line 396
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 397
    invoke-virtual {p0, p1}, Lcom/spark/SparkAccessibilityService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 400
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method private normalizeAppName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    .line 538
    const-string p1, ""

    return-object p1

    .line 539
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 540
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "\u0627\u06cc\u0646\u0633\u062a\u0627\u06af\u0631\u0627\u0645"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v1, 0xd

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "\u062a\u0646\u0638\u06cc\u0645\u0627\u062a"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v1, 0xc

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "\u0648\u0627\u062a\u0633\u200c\u0627\u067e"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v1, 0xb

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "\u0648\u0627\u062a\u0633\u0627\u067e"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v1, 0xa

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "\u06a9\u0631\u0648\u0645"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v1, 0x9

    goto/16 :goto_0

    :sswitch_5
    const-string v0, "\u0633\u0631\u0648\u0634"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v1, 0x8

    goto/16 :goto_0

    :sswitch_6
    const-string v0, "\u0627\u06cc\u06a9\u0633"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v1, 0x7

    goto :goto_0

    :sswitch_7
    const-string v0, "\u0627\u06cc\u062a\u0627"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_8
    const-string v0, "\u0628\u0644\u0647"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_0

    :cond_9
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_9
    const-string v0, "\u06cc\u0648\u062a\u06cc\u0648\u0628"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_0

    :cond_a
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_a
    const-string v0, "\u0631\u0648\u0628\u06cc\u06a9\u0627"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_0

    :cond_b
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_b
    const-string v0, "\u0627\u06cc\u0646\u0633\u062a\u0627"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_0

    :cond_c
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_c
    const-string v0, "\u062a\u0648\u06cc\u06cc\u062a\u0631"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_0

    :cond_d
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_d
    const-string v0, "\u062a\u0644\u06af\u0631\u0627\u0645"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_0

    :cond_e
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    return-object p1

    .line 551
    :pswitch_0
    const-string p1, "settings"

    return-object p1

    .line 542
    :pswitch_1
    const-string p1, "whatsapp"

    return-object p1

    .line 550
    :pswitch_2
    const-string p1, "chrome"

    return-object p1

    .line 547
    :pswitch_3
    const-string p1, "soroush"

    return-object p1

    .line 545
    :pswitch_4
    const-string p1, "eitaa"

    return-object p1

    .line 546
    :pswitch_5
    const-string p1, "bale"

    return-object p1

    .line 548
    :pswitch_6
    const-string p1, "youtube"

    return-object p1

    .line 544
    :pswitch_7
    const-string p1, "rubika"

    return-object p1

    .line 543
    :pswitch_8
    const-string p1, "instagram"

    return-object p1

    .line 549
    :pswitch_9
    const-string p1, "twitter"

    return-object p1

    .line 541
    :pswitch_a
    const-string p1, "telegram"

    return-object p1

    :sswitch_data_0
    .sparse-switch
        -0x1fd3adc6 -> :sswitch_d
        -0x1f8bdadb -> :sswitch_c
        -0x1da56e51 -> :sswitch_b
        -0x13e46c07 -> :sswitch_a
        -0xb6466c2 -> :sswitch_9
        0x17e4ab -> :sswitch_8
        0x2e63d82 -> :sswitch_7
        0x2e64cef -> :sswitch_6
        0x2e96fca -> :sswitch_5
        0x31f13a5 -> :sswitch_4
        0x11889d9f -> :sswitch_3
        0x1fec46db -> :sswitch_2
        0x2281a1f8 -> :sswitch_1
        0x2d6dec0f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_9
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_8
    .end packed-switch
.end method

.method private performGuaranteedClick(I)Z
    .locals 5

    .line 572
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->screenNodeMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 575
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    const/16 v2, 0x10

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v1

    if-eqz v1, :cond_1

    return v3

    .line 579
    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_3

    .line 581
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v4

    if-eqz v4, :cond_2

    return v3

    .line 584
    :cond_2
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    goto :goto_0

    .line 587
    :cond_3
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 588
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 589
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result p1

    if-lez p1, :cond_4

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p1

    if-lez p1, :cond_4

    .line 590
    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, p1, v0}, Lcom/spark/SparkAccessibilityService;->tapAtScreenCoordinates(FF)V

    return v3

    :cond_4
    return v0
.end method

.method private performTypeById(ILjava/lang/String;)Z
    .locals 3

    .line 608
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->screenNodeMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo;

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 611
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 613
    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x0

    return p1

    .line 619
    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    const/16 v0, 0x10

    .line 620
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    .line 622
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 623
    const-string v1, "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const/high16 v1, 0x200000

    .line 624
    invoke-virtual {p1, v1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 628
    :try_start_0
    const-string v1, "clipboard"

    invoke-virtual {p0, v1}, Lcom/spark/SparkAccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    if-eqz v1, :cond_2

    .line 630
    const-string v2, "text"

    invoke-static {v2, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const p2, 0x8000

    .line 631
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return v0
.end method

.method private scheduleNextStep(J)V
    .locals 2

    .line 512
    iget-boolean v0, p0, Lcom/spark/SparkAccessibilityService;->agentActive:Z

    if-nez v0, :cond_0

    return-void

    .line 513
    :cond_0
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/spark/SparkAccessibilityService;->stepRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 514
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/spark/SparkAccessibilityService;->stepRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private sendStateToAgentBackend(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 348
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 349
    const-string v1, "goal"

    iget-object v2, p0, Lcom/spark/SparkAccessibilityService;->currentGoal:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 350
    const-string v1, "current_app"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 351
    const-string p1, "elements"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 352
    const-string p1, "history"

    new-instance p2, Lorg/json/JSONArray;

    iget-object v1, p0, Lcom/spark/SparkAccessibilityService;->actionHistory:Ljava/util/List;

    invoke-direct {p2, v1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 353
    const-string p1, "installed_apps"

    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->getInstalledAppsJson()Lorg/json/JSONArray;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 356
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "application/json; charset=utf-8"

    .line 357
    invoke-static {p2}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object p2

    .line 355
    invoke-static {p1, p2}, Lokhttp3/RequestBody;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object p1

    .line 360
    new-instance p2, Lokhttp3/Request$Builder;

    invoke-direct {p2}, Lokhttp3/Request$Builder;-><init>()V

    const-string v0, "https://litebase.ir/assistant/agent.php"

    .line 361
    invoke-virtual {p2, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 362
    invoke-virtual {p2, p1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 363
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 365
    iget-object p2, p0, Lcom/spark/SparkAccessibilityService;->httpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    iput-object p1, p0, Lcom/spark/SparkAccessibilityService;->currentCall:Lokhttp3/Call;

    .line 366
    new-instance p2, Lcom/spark/SparkAccessibilityService$2;

    invoke-direct {p2, p0}, Lcom/spark/SparkAccessibilityService$2;-><init>(Lcom/spark/SparkAccessibilityService;)V

    invoke-interface {p1, p2}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 386
    :catch_0
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->isPersianPref()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u062e\u0637\u0627\u06cc \u0633\u06cc\u0633\u062a\u0645\u06cc."

    goto :goto_0

    :cond_0
    const-string p1, "System error."

    :goto_0
    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->finishAgent(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private serializeCurrentScreen(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 2

    .line 556
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->screenNodeMap:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    const/4 v0, 0x1

    .line 557
    iput v0, p0, Lcom/spark/SparkAccessibilityService;->elementIdCounter:I

    if-nez p1, :cond_0

    .line 559
    const-string p1, "[1] View \"Loading screen...\" (clickable)"

    return-object p1

    .line 561
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 562
    invoke-direct {p0, p1, v0, v1}, Lcom/spark/SparkAccessibilityService;->traverseAndIndexNode(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/StringBuilder;I)V

    .line 564
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_1

    .line 565
    const-string p1, "[1] View \"Loading screen...\" (clickable)\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 568
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private setupOverlayVideo(Landroid/view/TextureView;)V
    .locals 1

    .line 161
    new-instance v0, Lcom/spark/SparkAccessibilityService$1;

    invoke-direct {v0, p0}, Lcom/spark/SparkAccessibilityService$1;-><init>(Lcom/spark/SparkAccessibilityService;)V

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    return-void
.end method

.method private showFloatingOverlay()V
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda6;-><init>(Lcom/spark/SparkAccessibilityService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private swipe(FFFF)V
    .locals 3

    .line 705
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    .line 706
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 707
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 708
    invoke-virtual {v0, p3, p4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 709
    invoke-static {}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m()Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    const-wide/16 p2, 0x0

    const-wide/16 v1, 0x12c

    .line 710
    invoke-static {v0, p2, p3, v1, v2}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/graphics/Path;JJ)Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/accessibilityservice/GestureDescription$Builder;Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    .line 711
    invoke-static {p1}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/accessibilityservice/GestureDescription$Builder;)Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2, p2}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Lcom/spark/SparkAccessibilityService;Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    :cond_0
    return-void
.end method

.method private tapAtScreenCoordinates(FF)V
    .locals 5

    .line 598
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    .line 599
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 600
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 601
    invoke-static {}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m()Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x50

    .line 602
    invoke-static {v0, v1, v2, v3, v4}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/graphics/Path;JJ)Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/accessibilityservice/GestureDescription$Builder;Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    .line 603
    invoke-static {p1}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/accessibilityservice/GestureDescription$Builder;)Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2, p2}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Lcom/spark/SparkAccessibilityService;Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    :cond_0
    return-void
.end method

.method private traverseAndIndexNode(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/StringBuilder;I)V
    .locals 8

    if-eqz p1, :cond_10

    const/16 v0, 0x23

    if-le p3, v0, :cond_0

    goto/16 :goto_3

    .line 284
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 285
    const-string v1, "overlay"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "floatingRoot"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    return-void

    .line 289
    :cond_2
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 290
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v2

    .line 291
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v3

    .line 292
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v4

    if-nez v3, :cond_5

    if-nez v4, :cond_5

    if-eqz v1, :cond_3

    .line 294
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-gtz v5, :cond_5

    :cond_3
    if-eqz v2, :cond_4

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-gtz v5, :cond_5

    :cond_4
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_e

    .line 295
    :cond_5
    iget v5, p0, Lcom/spark/SparkAccessibilityService;->elementIdCounter:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/spark/SparkAccessibilityService;->elementIdCounter:I

    .line 296
    iget-object v6, p0, Lcom/spark/SparkAccessibilityService;->screenNodeMap:Landroid/util/SparseArray;

    invoke-virtual {v6, v5, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 298
    const-string v6, ""

    if-eqz v1, :cond_6

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_6
    if-eqz v2, :cond_7

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_7
    move-object v1, v6

    .line 299
    :goto_0
    const-string v2, " "

    const-string v7, "\n"

    invoke-virtual {v1, v7, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 301
    const-string v2, "["

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "android.widget."

    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_8
    const-string v2, "View"

    :goto_1
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_a

    .line 304
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a

    .line 305
    const-string v2, ":id/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 306
    :cond_9
    const-string v2, " (id: "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 309
    :cond_a
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 310
    const-string v0, " \""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b
    if-eqz v3, :cond_c

    .line 312
    const-string v0, " (clickable)"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c
    if-eqz v4, :cond_d

    .line 313
    const-string v0, " (editable)"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    :cond_d
    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e
    const/4 v0, 0x0

    .line 318
    :goto_2
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_10

    .line 319
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    if-eqz v1, :cond_f

    add-int/lit8 v2, p3, 0x1

    .line 321
    invoke-direct {p0, v1, p2, v2}, Lcom/spark/SparkAccessibilityService;->traverseAndIndexNode(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/StringBuilder;I)V

    :cond_f
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_10
    :goto_3
    return-void
.end method

.method private updateFloatingText(Ljava/lang/String;)V
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda5;-><init>(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public goBack()V
    .locals 1

    const/4 v0, 0x1

    .line 690
    invoke-virtual {p0, v0}, Lcom/spark/SparkAccessibilityService;->performGlobalAction(I)Z

    return-void
.end method

.method public goHome()V
    .locals 1

    const/4 v0, 0x2

    .line 689
    invoke-virtual {p0, v0}, Lcom/spark/SparkAccessibilityService;->performGlobalAction(I)Z

    return-void
.end method

.method synthetic lambda$hideFloatingOverlay$3$com-spark-SparkAccessibilityService()V
    .locals 3

    .line 143
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->overlayVideoPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 145
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 146
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->overlayVideoPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 148
    :catch_0
    iput-object v1, p0, Lcom/spark/SparkAccessibilityService;->overlayVideoPlayer:Landroid/media/MediaPlayer;

    .line 151
    :cond_0
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->floatingOverlayView:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/spark/SparkAccessibilityService;->windowManager:Landroid/view/WindowManager;

    if-eqz v2, :cond_1

    .line 153
    :try_start_1
    invoke-interface {v2, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 155
    :catch_1
    iput-object v1, p0, Lcom/spark/SparkAccessibilityService;->floatingOverlayView:Landroid/view/View;

    :cond_1
    return-void
.end method

.method synthetic lambda$showFloatingOverlay$0$com-spark-SparkAccessibilityService(ZLandroid/view/View;)V
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    .line 104
    const-string p1, "\u0639\u0645\u0644\u06cc\u0627\u062a \u062a\u0648\u0633\u0637 \u06a9\u0627\u0631\u0628\u0631 \u0644\u063a\u0648 \u0634\u062f."

    goto :goto_0

    :cond_0
    const-string p1, "Task cancelled by user."

    :goto_0
    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->finishAgent(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showFloatingOverlay$1$com-spark-SparkAccessibilityService()V
    .locals 10

    .line 93
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->floatingOverlayView:Landroid/view/View;

    if-eqz v0, :cond_0

    return-void

    .line 95
    :cond_0
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/spark/SparkAccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/spark/SparkAccessibilityService;->windowManager:Landroid/view/WindowManager;

    .line 96
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 97
    sget v1, Lcom/spark/R$layout;->floating_agent_overlay:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/SparkAccessibilityService;->floatingOverlayView:Landroid/view/View;

    .line 99
    sget v1, Lcom/spark/R$id;->overlayTvStatus:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/SparkAccessibilityService;->tvOverlayStatus:Landroid/widget/TextView;

    .line 100
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->floatingOverlayView:Landroid/view/View;

    sget v1, Lcom/spark/R$id;->overlayVideoBall:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    .line 101
    iget-object v1, p0, Lcom/spark/SparkAccessibilityService;->floatingOverlayView:Landroid/view/View;

    sget v2, Lcom/spark/R$id;->overlayBtnClose:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 103
    const-string v2, "sh"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lcom/spark/SparkAccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "s_language"

    const-string v4, "persian"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 104
    new-instance v3, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v2}, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda7;-><init>(Lcom/spark/SparkAccessibilityService;Z)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    invoke-direct {p0, v0}, Lcom/spark/SparkAccessibilityService;->setupOverlayVideo(Landroid/view/TextureView;)V

    .line 112
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v8, 0x128

    const/4 v9, -0x3

    const/4 v5, -0x2

    const/4 v6, -0x2

    const/16 v7, 0x7f0

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v1, 0x31

    .line 122
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v1, 0x46

    .line 123
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 126
    :try_start_0
    iget-object v1, p0, Lcom/spark/SparkAccessibilityService;->windowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/spark/SparkAccessibilityService;->floatingOverlayView:Landroid/view/View;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 128
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method synthetic lambda$updateFloatingText$2$com-spark-SparkAccessibilityService(Ljava/lang/String;)V
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->tvOverlayStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 136
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 228
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    .line 229
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->hideFloatingOverlay()V

    const/4 v0, 0x0

    .line 230
    sput-object v0, Lcom/spark/SparkAccessibilityService;->instance:Lcom/spark/SparkAccessibilityService;

    return-void
.end method

.method public onInterrupt()V
    .locals 1

    const/4 v0, 0x0

    .line 216
    sput-object v0, Lcom/spark/SparkAccessibilityService;->instance:Lcom/spark/SparkAccessibilityService;

    return-void
.end method

.method public onServiceConnected()V
    .locals 0

    .line 81
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 82
    sput-object p0, Lcom/spark/SparkAccessibilityService;->instance:Lcom/spark/SparkAccessibilityService;

    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 1

    const/4 v0, 0x0

    .line 221
    sput-object v0, Lcom/spark/SparkAccessibilityService;->instance:Lcom/spark/SparkAccessibilityService;

    .line 223
    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method public scrollDown()V
    .locals 3

    .line 693
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x1000

    .line 694
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x44af0000    # 1400.0f

    const/high16 v1, 0x43c80000    # 400.0f

    const/high16 v2, 0x43fa0000    # 500.0f

    .line 695
    invoke-direct {p0, v2, v0, v2, v1}, Lcom/spark/SparkAccessibilityService;->swipe(FFFF)V

    return-void
.end method

.method public scrollUp()V
    .locals 3

    .line 699
    invoke-virtual {p0}, Lcom/spark/SparkAccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x2000

    .line 700
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x43c80000    # 400.0f

    const/high16 v1, 0x44af0000    # 1400.0f

    const/high16 v2, 0x43fa0000    # 500.0f

    .line 701
    invoke-direct {p0, v2, v0, v2, v1}, Lcom/spark/SparkAccessibilityService;->swipe(FFFF)V

    return-void
.end method

.method public startAutonomousAgent(Ljava/lang/String;Lcom/spark/SparkAccessibilityService$AgentCallback;)V
    .locals 3

    .line 242
    iput-object p1, p0, Lcom/spark/SparkAccessibilityService;->currentGoal:Ljava/lang/String;

    .line 243
    iput-object p2, p0, Lcom/spark/SparkAccessibilityService;->currentCallback:Lcom/spark/SparkAccessibilityService$AgentCallback;

    .line 244
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService;->actionHistory:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 245
    iput v0, p0, Lcom/spark/SparkAccessibilityService;->agentStepCounter:I

    const/4 v1, 0x1

    .line 246
    iput-boolean v1, p0, Lcom/spark/SparkAccessibilityService;->agentActive:Z

    .line 248
    const-string v1, "sh"

    invoke-virtual {p0, v1, v0}, Lcom/spark/SparkAccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 249
    const-string v1, "s_language"

    const-string v2, "persian"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 251
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->showFloatingOverlay()V

    if-eqz p2, :cond_1

    if-eqz v0, :cond_0

    .line 254
    const-string v1, "\u062f\u0631 \u062d\u0627\u0644 \u0622\u0645\u0627\u062f\u0647\u200c\u0633\u0627\u0632\u06cc..."

    goto :goto_0

    :cond_0
    const-string v1, "Preparing..."

    :goto_0
    invoke-interface {p2, v1}, Lcom/spark/SparkAccessibilityService$AgentCallback;->onStatus(Ljava/lang/String;)V

    .line 256
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    if-eqz v0, :cond_2

    const-string v0, "\u062f\u0631 \u062d\u0627\u0644 \u0627\u062c\u0631\u0627\u06cc: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v0, "Executing: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/spark/SparkAccessibilityService;->updateFloatingText(Ljava/lang/String;)V

    .line 258
    invoke-direct {p0}, Lcom/spark/SparkAccessibilityService;->executeAgentNextStep()V

    return-void
.end method
