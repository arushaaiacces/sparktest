.class Lcom/spark/BaseAssistantActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "BaseAssistantActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/spark/BaseAssistantActivity;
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

    .line 152
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$1;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onReceive$0$com-spark-BaseAssistantActivity$1(Landroid/content/Intent;)V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$1;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {v0, p1}, Lcom/spark/BaseAssistantActivity;->access$000(Lcom/spark/BaseAssistantActivity;Landroid/content/Intent;)V

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 156
    :cond_0
    const-string p1, "closed"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 157
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$1;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p1, p1, Lcom/spark/BaseAssistantActivity;->musicPanel:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$1;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p1, p1, Lcom/spark/BaseAssistantActivity;->musicPanel:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    return-void

    .line 160
    :cond_2
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$1;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p1, p1, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/spark/BaseAssistantActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/spark/BaseAssistantActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/spark/BaseAssistantActivity$1;Landroid/content/Intent;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
