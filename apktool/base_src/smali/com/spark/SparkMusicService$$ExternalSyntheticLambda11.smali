.class public final synthetic Lcom/spark/SparkMusicService$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lcom/spark/SparkMusicService;


# direct methods
.method public synthetic constructor <init>(Lcom/spark/SparkMusicService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda11;->f$0:Lcom/spark/SparkMusicService;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/spark/SparkMusicService$$ExternalSyntheticLambda11;->f$0:Lcom/spark/SparkMusicService;

    invoke-virtual {v0, p1}, Lcom/spark/SparkMusicService;->lambda$onCreate$0$com-spark-SparkMusicService(Landroid/media/MediaPlayer;)V

    return-void
.end method
