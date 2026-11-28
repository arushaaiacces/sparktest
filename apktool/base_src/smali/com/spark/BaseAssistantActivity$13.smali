.class Lcom/spark/BaseAssistantActivity$13;
.super Ljava/lang/Object;
.source "BaseAssistantActivity.java"

# interfaces
.implements Lcom/spark/SparkAccessibilityService$AgentCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/BaseAssistantActivity;->startAgentTaskFlow(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/BaseAssistantActivity;


# direct methods
.method constructor <init>(Lcom/spark/BaseAssistantActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1733
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$13;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onComplete$1$com-spark-BaseAssistantActivity$13(Ljava/lang/String;)V
    .locals 2

    .line 1742
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$13;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/spark/BaseAssistantActivity;->isAgentRunning:Z

    .line 1743
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$13;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {v0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    .line 1744
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$13;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {p1}, Lcom/spark/BaseAssistantActivity;->relaunchButtonAfterTask()V

    return-void
.end method

.method synthetic lambda$onStatus$0$com-spark-BaseAssistantActivity$13(Ljava/lang/String;)V
    .locals 1

    .line 1736
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$13;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v0, v0, Lcom/spark/BaseAssistantActivity;->tvAiText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$13;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v0, v0, Lcom/spark/BaseAssistantActivity;->tvAiText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onComplete(Ljava/lang/String;)V
    .locals 2

    .line 1741
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$13;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v0, v0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$13$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/spark/BaseAssistantActivity$13$$ExternalSyntheticLambda1;-><init>(Lcom/spark/BaseAssistantActivity$13;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 2

    .line 1736
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$13;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v0, v0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$13$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/spark/BaseAssistantActivity$13$$ExternalSyntheticLambda0;-><init>(Lcom/spark/BaseAssistantActivity$13;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
