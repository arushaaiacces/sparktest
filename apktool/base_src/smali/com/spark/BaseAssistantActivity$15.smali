.class Lcom/spark/BaseAssistantActivity$15;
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

    .line 2037
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$15;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9

    if-eqz p2, :cond_7

    .line 2040
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 2041
    :cond_0
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$15;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {p1}, Lcom/spark/BaseAssistantActivity;->isChatPersian()Z

    move-result p1

    .line 2042
    const-string v0, "com.spark.NOTIFICATION_RECEIVED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "message"

    const-string v2, "sender"

    const-string v3, "true"

    const-string v4, "false"

    if-eqz v0, :cond_2

    .line 2043
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$15;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p1, p1, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v0, "feat_notif_read"

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    .line 2044
    :cond_1
    iget-object v3, p0, Lcom/spark/BaseAssistantActivity$15;->this$0:Lcom/spark/BaseAssistantActivity;

    const-string p1, "app_name"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2045
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2044
    const-string v4, "notif"

    invoke-virtual/range {v3 .. v8}, Lcom/spark/BaseAssistantActivity;->presentIncomingAlert(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 2046
    :cond_2
    const-string v0, "com.spark.SMS_RECEIVED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2047
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$15;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p1, p1, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v0, "feat_sms_read"

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return-void

    .line 2048
    :cond_3
    iget-object v3, p0, Lcom/spark/BaseAssistantActivity$15;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string p1, "number"

    .line 2049
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2048
    const-string v4, "sms"

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Lcom/spark/BaseAssistantActivity;->presentIncomingAlert(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 2050
    :cond_4
    const-string v0, "com.spark.CALL_INCOMING"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2051
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$15;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v0, v0, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "feat_calls"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    return-void

    .line 2052
    :cond_5
    const-string v0, "caller_name"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2053
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$15;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {v0}, Lcom/spark/BaseAssistantActivity;->access$1700(Lcom/spark/BaseAssistantActivity;)V

    .line 2054
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$15;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/spark/BaseAssistantActivity;->access$1802(Lcom/spark/BaseAssistantActivity;Z)Z

    .line 2055
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$15;->this$0:Lcom/spark/BaseAssistantActivity;

    if-eqz p1, :cond_6

    .line 2056
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u062f\u0627\u0631\u0647 \u0632\u0646\u06af \u0645\u06cc\u200c\u0632\u0646\u0647! \u062c\u0648\u0627\u0628 \u0628\u062f\u0645 \u06cc\u0627 \u0631\u062f \u06a9\u0646\u0645\u061f"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 2057
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " is calling! Should I answer or reject?"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2055
    :goto_0
    invoke-virtual {v0, p1}, Lcom/spark/BaseAssistantActivity;->speakOut(Ljava/lang/String;)V

    :cond_7
    :goto_1
    return-void
.end method
