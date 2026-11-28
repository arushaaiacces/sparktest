.class Lcom/spark/SparkMusicService$2;
.super Ljava/lang/Object;
.source "SparkMusicService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/spark/SparkMusicService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/SparkMusicService;


# direct methods
.method constructor <init>(Lcom/spark/SparkMusicService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 293
    iput-object p1, p0, Lcom/spark/SparkMusicService$2;->this$0:Lcom/spark/SparkMusicService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 296
    iget-object v0, p0, Lcom/spark/SparkMusicService$2;->this$0:Lcom/spark/SparkMusicService;

    invoke-static {v0}, Lcom/spark/SparkMusicService;->access$500(Lcom/spark/SparkMusicService;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/spark/SparkMusicService$2;->this$0:Lcom/spark/SparkMusicService;

    invoke-static {v0}, Lcom/spark/SparkMusicService;->access$600(Lcom/spark/SparkMusicService;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/spark/SparkMusicService$2;->this$0:Lcom/spark/SparkMusicService;

    invoke-static {v0}, Lcom/spark/SparkMusicService;->access$500(Lcom/spark/SparkMusicService;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 297
    iget-object v0, p0, Lcom/spark/SparkMusicService$2;->this$0:Lcom/spark/SparkMusicService;

    invoke-static {v0}, Lcom/spark/SparkMusicService;->access$700(Lcom/spark/SparkMusicService;)V

    .line 298
    iget-object v0, p0, Lcom/spark/SparkMusicService$2;->this$0:Lcom/spark/SparkMusicService;

    invoke-static {v0}, Lcom/spark/SparkMusicService;->access$800(Lcom/spark/SparkMusicService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
