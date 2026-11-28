.class public final synthetic Lcom/spark/SparkMusicService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/spark/SparkMusicService;


# direct methods
.method public synthetic constructor <init>(Lcom/spark/SparkMusicService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda5;->f$0:Lcom/spark/SparkMusicService;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda5;->f$0:Lcom/spark/SparkMusicService;

    invoke-virtual {v0, p1, p2, p3}, Lcom/spark/SparkMusicService;->lambda$onCreate$2$com-spark-SparkMusicService(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
