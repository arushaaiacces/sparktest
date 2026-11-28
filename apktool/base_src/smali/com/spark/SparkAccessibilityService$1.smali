.class Lcom/spark/SparkAccessibilityService$1;
.super Ljava/lang/Object;
.source "SparkAccessibilityService.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/SparkAccessibilityService;->setupOverlayVideo(Landroid/view/TextureView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/SparkAccessibilityService;


# direct methods
.method constructor <init>(Lcom/spark/SparkAccessibilityService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 161
    iput-object p1, p0, Lcom/spark/SparkAccessibilityService$1;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 3

    const-string p2, "video_"

    const-string p3, "sc/"

    .line 166
    :try_start_0
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService$1;->this$0:Lcom/spark/SparkAccessibilityService;

    const-string v1, "sh"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/spark/SparkAccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 167
    const-string v1, "model"

    const-string v2, "a"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 169
    iget-object v1, p0, Lcom/spark/SparkAccessibilityService$1;->this$0:Lcom/spark/SparkAccessibilityService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".mp4"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p3, p2}, Lcom/spark/SparkAccessibilityService;->access$000(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 171
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 172
    iget-object p3, p0, Lcom/spark/SparkAccessibilityService$1;->this$0:Lcom/spark/SparkAccessibilityService;

    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    invoke-static {p3, v0}, Lcom/spark/SparkAccessibilityService;->access$102(Lcom/spark/SparkAccessibilityService;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    .line 173
    iget-object p3, p0, Lcom/spark/SparkAccessibilityService$1;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {p3}, Lcom/spark/SparkAccessibilityService;->access$100(Lcom/spark/SparkAccessibilityService;)Landroid/media/MediaPlayer;

    move-result-object p3

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 174
    iget-object p2, p0, Lcom/spark/SparkAccessibilityService$1;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {p2}, Lcom/spark/SparkAccessibilityService;->access$100(Lcom/spark/SparkAccessibilityService;)Landroid/media/MediaPlayer;

    move-result-object p2

    new-instance p3, Landroid/view/Surface;

    invoke-direct {p3, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {p2, p3}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 175
    iget-object p1, p0, Lcom/spark/SparkAccessibilityService$1;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {p1}, Lcom/spark/SparkAccessibilityService;->access$100(Lcom/spark/SparkAccessibilityService;)Landroid/media/MediaPlayer;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 176
    iget-object p1, p0, Lcom/spark/SparkAccessibilityService$1;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {p1}, Lcom/spark/SparkAccessibilityService;->access$100(Lcom/spark/SparkAccessibilityService;)Landroid/media/MediaPlayer;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 177
    iget-object p1, p0, Lcom/spark/SparkAccessibilityService$1;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {p1}, Lcom/spark/SparkAccessibilityService;->access$100(Lcom/spark/SparkAccessibilityService;)Landroid/media/MediaPlayer;

    move-result-object p1

    new-instance p2, Lcom/spark/BaseAssistantActivity$3$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/spark/BaseAssistantActivity$3$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 178
    iget-object p1, p0, Lcom/spark/SparkAccessibilityService$1;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {p1}, Lcom/spark/SparkAccessibilityService;->access$100(Lcom/spark/SparkAccessibilityService;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 181
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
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
