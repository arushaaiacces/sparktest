.class Lcom/spark/RequestNetworkController$1$2;
.super Ljava/lang/Object;
.source "RequestNetworkController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/RequestNetworkController$1;->onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/spark/RequestNetworkController$1;

.field final synthetic val$response:Lokhttp3/Response;

.field final synthetic val$responseBody:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/spark/RequestNetworkController$1;Lokhttp3/Response;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 137
    iput-object p1, p0, Lcom/spark/RequestNetworkController$1$2;->this$1:Lcom/spark/RequestNetworkController$1;

    iput-object p2, p0, Lcom/spark/RequestNetworkController$1$2;->val$response:Lokhttp3/Response;

    iput-object p3, p0, Lcom/spark/RequestNetworkController$1$2;->val$responseBody:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 140
    iget-object v0, p0, Lcom/spark/RequestNetworkController$1$2;->val$response:Lokhttp3/Response;

    invoke-virtual {v0}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v0

    .line 141
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 142
    invoke-virtual {v0}, Lokhttp3/Headers;->names()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 143
    invoke-virtual {v0, v3}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v0, v3}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_0
    const-string v4, "null"

    :goto_1
    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 145
    :cond_1
    iget-object v0, p0, Lcom/spark/RequestNetworkController$1$2;->this$1:Lcom/spark/RequestNetworkController$1;

    iget-object v0, v0, Lcom/spark/RequestNetworkController$1;->val$requestListener:Lcom/spark/RequestNetwork$RequestListener;

    iget-object v2, p0, Lcom/spark/RequestNetworkController$1$2;->this$1:Lcom/spark/RequestNetworkController$1;

    iget-object v2, v2, Lcom/spark/RequestNetworkController$1;->val$tag:Ljava/lang/String;

    iget-object v3, p0, Lcom/spark/RequestNetworkController$1$2;->val$responseBody:Ljava/lang/String;

    invoke-interface {v0, v2, v3, v1}, Lcom/spark/RequestNetwork$RequestListener;->onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    return-void
.end method
