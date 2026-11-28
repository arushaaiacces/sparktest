.class Lcom/spark/SparkAccessibilityService$2;
.super Ljava/lang/Object;
.source "SparkAccessibilityService.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/SparkAccessibilityService;->sendStateToAgentBackend(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/SparkAccessibilityService;


# direct methods
.method constructor <init>(Lcom/spark/SparkAccessibilityService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 366
    iput-object p1, p0, Lcom/spark/SparkAccessibilityService$2;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onResponse$0$com-spark-SparkAccessibilityService$2(Ljava/lang/String;)V
    .locals 1

    .line 379
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService$2;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {v0, p1}, Lcom/spark/SparkAccessibilityService;->access$600(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResponse$1$com-spark-SparkAccessibilityService$2()V
    .locals 2

    .line 381
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService$2;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {v0}, Lcom/spark/SparkAccessibilityService;->access$500(Lcom/spark/SparkAccessibilityService;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u067e\u0627\u0633\u062e \u0646\u0627\u0645\u0639\u062a\u0628\u0631 \u0627\u0632 \u0645\u062f\u0644."

    goto :goto_0

    :cond_0
    const-string v1, "Invalid response from the model."

    :goto_0
    invoke-static {v0, v1}, Lcom/spark/SparkAccessibilityService;->access$300(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;)V

    return-void
.end method

.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 1

    .line 369
    iget-object p1, p0, Lcom/spark/SparkAccessibilityService$2;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {p1}, Lcom/spark/SparkAccessibilityService;->access$200(Lcom/spark/SparkAccessibilityService;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 370
    :cond_0
    iget-object p1, p0, Lcom/spark/SparkAccessibilityService$2;->this$0:Lcom/spark/SparkAccessibilityService;

    const-string p2, "sh"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/spark/SparkAccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string p2, "s_language"

    const-string v0, "persian"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 371
    iget-object p2, p0, Lcom/spark/SparkAccessibilityService$2;->this$0:Lcom/spark/SparkAccessibilityService;

    if-eqz p1, :cond_1

    const-string p1, "\u062e\u0637\u0627 \u062f\u0631 \u0627\u0631\u062a\u0628\u0627\u0637 \u0628\u0627 \u0633\u0631\u0648\u0631."

    goto :goto_0

    :cond_1
    const-string p1, "Server connection error."

    :goto_0
    invoke-static {p2, p1}, Lcom/spark/SparkAccessibilityService;->access$300(Lcom/spark/SparkAccessibilityService;Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 376
    iget-object p1, p0, Lcom/spark/SparkAccessibilityService$2;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {p1}, Lcom/spark/SparkAccessibilityService;->access$200(Lcom/spark/SparkAccessibilityService;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 377
    :cond_0
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 378
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 379
    iget-object p2, p0, Lcom/spark/SparkAccessibilityService$2;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {p2}, Lcom/spark/SparkAccessibilityService;->access$400(Lcom/spark/SparkAccessibilityService;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/spark/SparkAccessibilityService$2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/spark/SparkAccessibilityService$2$$ExternalSyntheticLambda0;-><init>(Lcom/spark/SparkAccessibilityService$2;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 381
    :cond_1
    iget-object p1, p0, Lcom/spark/SparkAccessibilityService$2;->this$0:Lcom/spark/SparkAccessibilityService;

    invoke-static {p1}, Lcom/spark/SparkAccessibilityService;->access$400(Lcom/spark/SparkAccessibilityService;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/spark/SparkAccessibilityService$2$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/spark/SparkAccessibilityService$2$$ExternalSyntheticLambda1;-><init>(Lcom/spark/SparkAccessibilityService$2;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method
