.class Lcom/spark/RequestNetworkController$1$1;
.super Ljava/lang/Object;
.source "RequestNetworkController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/RequestNetworkController$1;->onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/spark/RequestNetworkController$1;

.field final synthetic val$e:Ljava/io/IOException;


# direct methods
.method constructor <init>(Lcom/spark/RequestNetworkController$1;Ljava/io/IOException;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lcom/spark/RequestNetworkController$1$1;->this$1:Lcom/spark/RequestNetworkController$1;

    iput-object p2, p0, Lcom/spark/RequestNetworkController$1$1;->val$e:Ljava/io/IOException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 129
    iget-object v0, p0, Lcom/spark/RequestNetworkController$1$1;->this$1:Lcom/spark/RequestNetworkController$1;

    iget-object v0, v0, Lcom/spark/RequestNetworkController$1;->val$requestListener:Lcom/spark/RequestNetwork$RequestListener;

    iget-object v1, p0, Lcom/spark/RequestNetworkController$1$1;->this$1:Lcom/spark/RequestNetworkController$1;

    iget-object v1, v1, Lcom/spark/RequestNetworkController$1;->val$tag:Ljava/lang/String;

    iget-object v2, p0, Lcom/spark/RequestNetworkController$1$1;->val$e:Ljava/io/IOException;

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/spark/RequestNetwork$RequestListener;->onErrorResponse(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
