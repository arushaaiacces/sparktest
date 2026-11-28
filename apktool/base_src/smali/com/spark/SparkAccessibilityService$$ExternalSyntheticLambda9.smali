.class public final synthetic Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/spark/SparkAccessibilityService;


# direct methods
.method public synthetic constructor <init>(Lcom/spark/SparkAccessibilityService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda9;->f$0:Lcom/spark/SparkAccessibilityService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda9;->f$0:Lcom/spark/SparkAccessibilityService;

    invoke-virtual {v0}, Lcom/spark/SparkAccessibilityService;->lambda$hideFloatingOverlay$3$com-spark-SparkAccessibilityService()V

    return-void
.end method
