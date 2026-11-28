.class Lcom/spark/BaseAssistantActivity$7;
.super Ljava/lang/Object;
.source "BaseAssistantActivity.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/BaseAssistantActivity;->sendTextToAiServer(Ljava/lang/String;)V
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

    .line 1295
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$7;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onFailure$0$com-spark-BaseAssistantActivity$7()V
    .locals 3

    .line 1299
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$7;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {v0}, Lcom/spark/BaseAssistantActivity;->isUiPersian()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u062e\u0637\u0627 \u062f\u0631 \u0627\u0631\u062a\u0628\u0627\u0637 \u0628\u0627 \u0633\u0631\u0648\u0631"

    goto :goto_0

    :cond_0
    const-string v1, "Server connection error"

    :goto_0
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1300
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$7;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {v0}, Lcom/spark/BaseAssistantActivity;->access$1500(Lcom/spark/BaseAssistantActivity;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$onResponse$1$com-spark-BaseAssistantActivity$7(Ljava/lang/String;)V
    .locals 1

    .line 1308
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$7;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {v0, p1}, Lcom/spark/BaseAssistantActivity;->access$1600(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 0

    .line 1298
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$7;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p1, p1, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance p2, Lcom/spark/BaseAssistantActivity$7$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/spark/BaseAssistantActivity$7$$ExternalSyntheticLambda0;-><init>(Lcom/spark/BaseAssistantActivity$7;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1306
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1307
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 1308
    iget-object p2, p0, Lcom/spark/BaseAssistantActivity$7;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p2, p2, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/spark/BaseAssistantActivity$7$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/spark/BaseAssistantActivity$7$$ExternalSyntheticLambda1;-><init>(Lcom/spark/BaseAssistantActivity$7;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 1310
    :cond_0
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$7;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p1, p1, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/spark/BaseAssistantActivity$7;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p2}, Lcom/spark/BaseAssistantActivity;->access$1500(Lcom/spark/BaseAssistantActivity;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method
