.class Lcom/spark/SparkVoiceService$1;
.super Landroid/content/BroadcastReceiver;
.source "SparkVoiceService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/spark/SparkVoiceService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/SparkVoiceService;


# direct methods
.method constructor <init>(Lcom/spark/SparkVoiceService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 63
    iput-object p1, p0, Lcom/spark/SparkVoiceService$1;->this$0:Lcom/spark/SparkVoiceService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    if-eqz p2, :cond_2

    .line 66
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    const-string p1, "com.spark.ASSISTANT_FG"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 68
    iget-object p1, p0, Lcom/spark/SparkVoiceService$1;->this$0:Lcom/spark/SparkVoiceService;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/spark/SparkVoiceService;->access$002(Lcom/spark/SparkVoiceService;Z)Z

    .line 69
    iget-object p1, p0, Lcom/spark/SparkVoiceService$1;->this$0:Lcom/spark/SparkVoiceService;

    invoke-static {p1}, Lcom/spark/SparkVoiceService;->access$100(Lcom/spark/SparkVoiceService;)V

    .line 70
    iget-object p1, p0, Lcom/spark/SparkVoiceService$1;->this$0:Lcom/spark/SparkVoiceService;

    invoke-static {p1}, Lcom/spark/SparkVoiceService;->access$200(Lcom/spark/SparkVoiceService;)V

    goto :goto_0

    .line 71
    :cond_1
    const-string p1, "com.spark.ASSISTANT_BG"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 72
    iget-object p1, p0, Lcom/spark/SparkVoiceService$1;->this$0:Lcom/spark/SparkVoiceService;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/spark/SparkVoiceService;->access$002(Lcom/spark/SparkVoiceService;Z)Z

    .line 73
    iget-object p1, p0, Lcom/spark/SparkVoiceService$1;->this$0:Lcom/spark/SparkVoiceService;

    invoke-static {p1}, Lcom/spark/SparkVoiceService;->access$300(Lcom/spark/SparkVoiceService;)V

    .line 74
    iget-object p1, p0, Lcom/spark/SparkVoiceService$1;->this$0:Lcom/spark/SparkVoiceService;

    invoke-static {p1}, Lcom/spark/SparkVoiceService;->access$400(Lcom/spark/SparkVoiceService;)V

    :cond_2
    :goto_0
    return-void
.end method
