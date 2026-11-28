.class Lcom/spark/BaseAssistantActivity$10;
.super Lcom/google/gson/reflect/TypeToken;
.source "BaseAssistantActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/BaseAssistantActivity;->executeAssistantAction(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/reflect/TypeToken<",
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;"
    }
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

    .line 1542
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$10;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Lcom/google/gson/reflect/TypeToken;-><init>()V

    return-void
.end method
