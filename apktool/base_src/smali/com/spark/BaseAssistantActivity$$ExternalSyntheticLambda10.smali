.class public final synthetic Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/spark/BaseAssistantActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/spark/BaseAssistantActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda10;->f$0:Lcom/spark/BaseAssistantActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$$ExternalSyntheticLambda10;->f$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {v0}, Lcom/spark/BaseAssistantActivity;->lambda$restartGoogleListeningDelayed$24$com-spark-BaseAssistantActivity()V

    return-void
.end method
