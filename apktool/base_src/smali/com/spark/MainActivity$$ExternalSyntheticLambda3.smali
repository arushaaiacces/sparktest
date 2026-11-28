.class public final synthetic Lcom/spark/MainActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic f$0:Lcom/spark/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/spark/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/MainActivity$$ExternalSyntheticLambda3;->f$0:Lcom/spark/MainActivity;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/spark/MainActivity$$ExternalSyntheticLambda3;->f$0:Lcom/spark/MainActivity;

    invoke-virtual {v0, p1}, Lcom/spark/MainActivity;->lambda$setupNativeVideoFromAssets$1$com-spark-MainActivity(Landroid/media/MediaPlayer;)V

    return-void
.end method
