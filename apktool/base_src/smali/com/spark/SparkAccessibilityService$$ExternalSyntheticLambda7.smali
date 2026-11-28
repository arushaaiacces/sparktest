.class public final synthetic Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/spark/SparkAccessibilityService;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/spark/SparkAccessibilityService;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda7;->f$0:Lcom/spark/SparkAccessibilityService;

    iput-boolean p2, p0, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda7;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda7;->f$0:Lcom/spark/SparkAccessibilityService;

    iget-boolean v1, p0, Lcom/spark/SparkAccessibilityService$$ExternalSyntheticLambda7;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lcom/spark/SparkAccessibilityService;->lambda$showFloatingOverlay$0$com-spark-SparkAccessibilityService(ZLandroid/view/View;)V

    return-void
.end method
