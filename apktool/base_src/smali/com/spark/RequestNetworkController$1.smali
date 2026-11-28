.class Lcom/spark/RequestNetworkController$1;
.super Ljava/lang/Object;
.source "RequestNetworkController.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/RequestNetworkController;->execute(Lcom/spark/RequestNetwork;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/RequestNetwork$RequestListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/RequestNetworkController;

.field final synthetic val$requestListener:Lcom/spark/RequestNetwork$RequestListener;

.field final synthetic val$requestNetwork:Lcom/spark/RequestNetwork;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/spark/RequestNetworkController;Lcom/spark/RequestNetwork;Lcom/spark/RequestNetwork$RequestListener;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lcom/spark/RequestNetworkController$1;->this$0:Lcom/spark/RequestNetworkController;

    iput-object p2, p0, Lcom/spark/RequestNetworkController$1;->val$requestNetwork:Lcom/spark/RequestNetwork;

    iput-object p3, p0, Lcom/spark/RequestNetworkController$1;->val$requestListener:Lcom/spark/RequestNetwork$RequestListener;

    iput-object p4, p0, Lcom/spark/RequestNetworkController$1;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 1

    .line 126
    iget-object p1, p0, Lcom/spark/RequestNetworkController$1;->val$requestNetwork:Lcom/spark/RequestNetwork;

    invoke-virtual {p1}, Lcom/spark/RequestNetwork;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Lcom/spark/RequestNetworkController$1$1;

    invoke-direct {v0, p0, p2}, Lcom/spark/RequestNetworkController$1$1;-><init>(Lcom/spark/RequestNetworkController$1;Ljava/io/IOException;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 137
    iget-object v0, p0, Lcom/spark/RequestNetworkController$1;->val$requestNetwork:Lcom/spark/RequestNetwork;

    invoke-virtual {v0}, Lcom/spark/RequestNetwork;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/spark/RequestNetworkController$1$2;

    invoke-direct {v1, p0, p2, p1}, Lcom/spark/RequestNetworkController$1$2;-><init>(Lcom/spark/RequestNetworkController$1;Lokhttp3/Response;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
