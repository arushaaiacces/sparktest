.class Lcom/spark/BaseAssistantActivity$3;
.super Ljava/lang/Object;
.source "BaseAssistantActivity.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/BaseAssistantActivity;->setupBallVideo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/BaseAssistantActivity;

.field final synthetic val$videoFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/spark/BaseAssistantActivity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 429
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$3;->this$0:Lcom/spark/BaseAssistantActivity;

    iput-object p2, p0, Lcom/spark/BaseAssistantActivity$3;->val$videoFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 433
    :try_start_0
    new-instance p2, Landroid/view/Surface;

    invoke-direct {p2, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 434
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$3;->this$0:Lcom/spark/BaseAssistantActivity;

    new-instance p3, Landroid/media/MediaPlayer;

    invoke-direct {p3}, Landroid/media/MediaPlayer;-><init>()V

    invoke-static {p1, p3}, Lcom/spark/BaseAssistantActivity;->access$302(Lcom/spark/BaseAssistantActivity;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    .line 435
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$3;->val$videoFile:Ljava/io/File;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 436
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$3;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p1}, Lcom/spark/BaseAssistantActivity;->access$300(Lcom/spark/BaseAssistantActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    iget-object p3, p0, Lcom/spark/BaseAssistantActivity$3;->val$videoFile:Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 438
    :cond_0
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$3;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p1}, Lcom/spark/BaseAssistantActivity;->access$300(Lcom/spark/BaseAssistantActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 439
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$3;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p1}, Lcom/spark/BaseAssistantActivity;->access$300(Lcom/spark/BaseAssistantActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 440
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$3;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p1}, Lcom/spark/BaseAssistantActivity;->access$300(Lcom/spark/BaseAssistantActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 441
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$3;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p1}, Lcom/spark/BaseAssistantActivity;->access$300(Lcom/spark/BaseAssistantActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    new-instance p2, Lcom/spark/BaseAssistantActivity$3$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/spark/BaseAssistantActivity$3$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 442
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$3;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p1}, Lcom/spark/BaseAssistantActivity;->access$300(Lcom/spark/BaseAssistantActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 444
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
