.class Lcom/spark/WelcomeActivity$2;
.super Ljava/lang/Object;
.source "WelcomeActivity.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/WelcomeActivity;->bindLooperVideoToTextureView(Landroid/view/TextureView;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/WelcomeActivity;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$textureView:Landroid/view/TextureView;


# direct methods
.method constructor <init>(Lcom/spark/WelcomeActivity;Ljava/io/File;Landroid/view/TextureView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 481
    iput-object p1, p0, Lcom/spark/WelcomeActivity$2;->this$0:Lcom/spark/WelcomeActivity;

    iput-object p2, p0, Lcom/spark/WelcomeActivity$2;->val$file:Ljava/io/File;

    iput-object p3, p0, Lcom/spark/WelcomeActivity$2;->val$textureView:Landroid/view/TextureView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onSurfaceTextureAvailable$0$com-spark-WelcomeActivity$2(Landroid/view/TextureView;Landroid/media/MediaPlayer;II)V
    .locals 0

    .line 0
    if-lez p3, :cond_0

    if-lez p4, :cond_0

    .line 494
    iget-object p2, p0, Lcom/spark/WelcomeActivity$2;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p2, p1, p3, p4}, Lcom/spark/WelcomeActivity;->access$600(Lcom/spark/WelcomeActivity;Landroid/view/TextureView;II)V

    :cond_0
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 485
    :try_start_0
    new-instance p2, Landroid/view/Surface;

    invoke-direct {p2, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 486
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    .line 487
    iget-object p3, p0, Lcom/spark/WelcomeActivity$2;->val$file:Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 488
    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    const/4 p2, 0x1

    .line 489
    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    const/4 p2, 0x0

    .line 490
    invoke-virtual {p1, p2, p2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 492
    iget-object p2, p0, Lcom/spark/WelcomeActivity$2;->val$textureView:Landroid/view/TextureView;

    new-instance p3, Lcom/spark/WelcomeActivity$2$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lcom/spark/WelcomeActivity$2$$ExternalSyntheticLambda0;-><init>(Lcom/spark/WelcomeActivity$2;Landroid/view/TextureView;)V

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    .line 498
    new-instance p2, Lcom/spark/BaseAssistantActivity$3$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/spark/BaseAssistantActivity$3$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 499
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 501
    iget-object p2, p0, Lcom/spark/WelcomeActivity$2;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p2}, Lcom/spark/WelcomeActivity;->access$500(Lcom/spark/WelcomeActivity;)Ljava/util/List;

    move-result-object p2

    monitor-enter p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 502
    :try_start_1
    iget-object p3, p0, Lcom/spark/WelcomeActivity$2;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p3}, Lcom/spark/WelcomeActivity;->access$500(Lcom/spark/WelcomeActivity;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 503
    monitor-exit p2

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    .line 505
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method
