.class Lcom/spark/BaseAssistantActivity$5;
.super Lokhttp3/WebSocketListener;
.source "BaseAssistantActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/BaseAssistantActivity;->initOkHttpAndSocket()V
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

    .line 570
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$5;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Lokhttp3/WebSocketListener;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onFailure$0$com-spark-BaseAssistantActivity$5()V
    .locals 1

    .line 591
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$5;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {v0}, Lcom/spark/BaseAssistantActivity;->initOkHttpAndSocket()V

    return-void
.end method

.method public onFailure(Lokhttp3/WebSocket;Ljava/lang/Throwable;Lokhttp3/Response;)V
    .locals 2

    .line 591
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$5;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p1, p1, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance p2, Lcom/spark/BaseAssistantActivity$5$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/spark/BaseAssistantActivity$5$$ExternalSyntheticLambda0;-><init>(Lcom/spark/BaseAssistantActivity$5;)V

    const-wide/16 v0, 0xfa0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onMessage(Lokhttp3/WebSocket;Ljava/lang/String;)V
    .locals 0

    .line 586
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$5;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p1, p2}, Lcom/spark/BaseAssistantActivity;->access$900(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onOpen(Lokhttp3/WebSocket;Lokhttp3/Response;)V
    .locals 4

    .line 574
    const-string p2, "voice"

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 575
    const-string v1, "action"

    const-string v2, "connect"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 576
    const-string v1, "apiKey"

    const-string v2, "AIzaSyCXEyCPsGTKGbfEBQ5RkVUlAW3CLTY9d4U"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 577
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity$5;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v2, v1, Lcom/spark/BaseAssistantActivity;->sh:Landroid/content/SharedPreferences;

    const-string v3, "alloy"

    invoke-interface {v2, p2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/spark/BaseAssistantActivity;->access$800(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 578
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lokhttp3/WebSocket;->send(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 580
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
