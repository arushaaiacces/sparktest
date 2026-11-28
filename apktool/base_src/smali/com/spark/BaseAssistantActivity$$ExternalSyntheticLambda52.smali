.class public final synthetic Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda52;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lcom/spark/BaseAssistantActivity;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/spark/BaseAssistantActivity;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda52;->f$0:Lcom/spark/BaseAssistantActivity;

    iput-object p2, p0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda52;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda52;->f$0:Lcom/spark/BaseAssistantActivity;

    iget-object v1, p0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda52;->f$1:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1}, Lcom/spark/BaseAssistantActivity;->lambda$playAudioResource$39$com-spark-BaseAssistantActivity(Ljava/lang/Runnable;Landroid/media/MediaPlayer;)V

    return-void
.end method
