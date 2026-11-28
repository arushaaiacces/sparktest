.class Lcom/spark/SparkMusicService$1;
.super Landroid/support/v4/media/session/MediaSessionCompat$Callback;
.source "SparkMusicService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/SparkMusicService;->onCreate()V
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

    .line 87
    iput-object p1, p0, Lcom/spark/SparkMusicService$1;->this$0:Lcom/spark/SparkMusicService;

    invoke-direct {p0}, Landroid/support/v4/media/session/MediaSessionCompat$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPause()V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/spark/SparkMusicService$1;->this$0:Lcom/spark/SparkMusicService;

    invoke-static {v0}, Lcom/spark/SparkMusicService;->access$000(Lcom/spark/SparkMusicService;)V

    return-void
.end method

.method public onPlay()V
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/spark/SparkMusicService$1;->this$0:Lcom/spark/SparkMusicService;

    invoke-static {v0}, Lcom/spark/SparkMusicService;->access$000(Lcom/spark/SparkMusicService;)V

    return-void
.end method

.method public onSeekTo(J)V
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/spark/SparkMusicService$1;->this$0:Lcom/spark/SparkMusicService;

    long-to-int p1, p1

    invoke-static {v0, p1}, Lcom/spark/SparkMusicService;->access$400(Lcom/spark/SparkMusicService;I)V

    return-void
.end method

.method public onSkipToNext()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/spark/SparkMusicService$1;->this$0:Lcom/spark/SparkMusicService;

    invoke-static {v0}, Lcom/spark/SparkMusicService;->access$100(Lcom/spark/SparkMusicService;)V

    return-void
.end method

.method public onSkipToPrevious()V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/spark/SparkMusicService$1;->this$0:Lcom/spark/SparkMusicService;

    invoke-static {v0}, Lcom/spark/SparkMusicService;->access$200(Lcom/spark/SparkMusicService;)V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/spark/SparkMusicService$1;->this$0:Lcom/spark/SparkMusicService;

    invoke-static {v0}, Lcom/spark/SparkMusicService;->access$300(Lcom/spark/SparkMusicService;)V

    return-void
.end method
