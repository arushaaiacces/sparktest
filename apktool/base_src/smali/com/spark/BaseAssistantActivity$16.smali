.class Lcom/spark/BaseAssistantActivity$16;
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

    .line 2062
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$16;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    if-eqz p2, :cond_5

    .line 2065
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 2066
    :cond_0
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$16;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {p1}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result p1

    .line 2067
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$16;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v0, v0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "feat_charger"

    const-string v2, "true"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "false"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 2068
    :cond_1
    const-string v0, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2069
    iget-object p2, p0, Lcom/spark/BaseAssistantActivity$16;->this$0:Lcom/spark/BaseAssistantActivity;

    if-eqz p1, :cond_2

    const-string p1, "\u0634\u0627\u0631\u0698\u0631 \u0645\u062a\u0635\u0644 \u0634\u062f."

    goto :goto_0

    :cond_2
    const-string p1, "Charger connected."

    :goto_0
    invoke-virtual {p2, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    goto :goto_2

    .line 2070
    :cond_3
    const-string v0, "android.intent.action.ACTION_POWER_DISCONNECTED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 2071
    iget-object p2, p0, Lcom/spark/BaseAssistantActivity$16;->this$0:Lcom/spark/BaseAssistantActivity;

    if-eqz p1, :cond_4

    const-string p1, "\u0634\u0627\u0631\u0698\u0631 \u0642\u0637\u0639 \u0634\u062f."

    goto :goto_1

    :cond_4
    const-string p1, "Charger disconnected."

    :goto_1
    invoke-virtual {p2, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method
