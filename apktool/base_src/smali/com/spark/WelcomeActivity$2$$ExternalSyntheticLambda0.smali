.class public final synthetic Lcom/spark/WelcomeActivity$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


# instance fields
.field public final synthetic f$0:Lcom/spark/WelcomeActivity$2;

.field public final synthetic f$1:Landroid/view/TextureView;


# direct methods
.method public synthetic constructor <init>(Lcom/spark/WelcomeActivity$2;Landroid/view/TextureView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/WelcomeActivity$2$$ExternalSyntheticLambda0;->f$0:Lcom/spark/WelcomeActivity$2;

    iput-object p2, p0, Lcom/spark/WelcomeActivity$2$$ExternalSyntheticLambda0;->f$1:Landroid/view/TextureView;

    return-void
.end method


# virtual methods
.method public final onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/spark/WelcomeActivity$2$$ExternalSyntheticLambda0;->f$0:Lcom/spark/WelcomeActivity$2;

    iget-object v1, p0, Lcom/spark/WelcomeActivity$2$$ExternalSyntheticLambda0;->f$1:Landroid/view/TextureView;

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/spark/WelcomeActivity$2;->lambda$onSurfaceTextureAvailable$0$com-spark-WelcomeActivity$2(Landroid/view/TextureView;Landroid/media/MediaPlayer;II)V

    return-void
.end method
