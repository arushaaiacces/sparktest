.class Lcom/spark/BaseAssistantActivity$4;
.super Ljava/lang/Object;
.source "BaseAssistantActivity.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/BaseAssistantActivity;->startFluidBallRenderer()V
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

    .line 496
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 8

    .line 499
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p1}, Lcom/spark/BaseAssistantActivity;->access$400(Lcom/spark/BaseAssistantActivity;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {p1}, Lcom/spark/BaseAssistantActivity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_6

    .line 500
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 501
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    iget v0, v0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 502
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {v1}, Lcom/spark/BaseAssistantActivity;->access$500(Lcom/spark/BaseAssistantActivity;)F

    move-result v1

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    .line 503
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {v1}, Lcom/spark/BaseAssistantActivity;->access$500(Lcom/spark/BaseAssistantActivity;)F

    move-result v2

    sub-float/2addr v0, v2

    const v2, 0x3e6147ae    # 0.22f

    mul-float/2addr v0, v2

    invoke-static {v1, v0}, Lcom/spark/BaseAssistantActivity;->access$516(Lcom/spark/BaseAssistantActivity;F)F

    goto :goto_0

    .line 505
    :cond_1
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {v1}, Lcom/spark/BaseAssistantActivity;->access$500(Lcom/spark/BaseAssistantActivity;)F

    move-result v2

    sub-float/2addr v0, v2

    const v2, 0x3d75c28f    # 0.06f

    mul-float/2addr v0, v2

    invoke-static {v1, v0}, Lcom/spark/BaseAssistantActivity;->access$516(Lcom/spark/BaseAssistantActivity;F)F

    .line 507
    :goto_0
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    iget v0, v0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    const-wide/high16 v2, 0x4064000000000000L    # 160.0

    goto :goto_1

    :cond_2
    const-wide v2, 0x407f400000000000L    # 500.0

    .line 508
    :goto_1
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    iget v0, v0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    if-ne v0, v1, :cond_3

    const-wide v4, 0x3fa1eb851eb851ecL    # 0.035

    goto :goto_2

    :cond_3
    const-wide v4, 0x3f926e978d4fdf3bL    # 0.018

    :goto_2
    long-to-double v6, p1

    div-double/2addr v6, v2

    .line 509
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v2, v4

    .line 510
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {v0}, Lcom/spark/BaseAssistantActivity;->access$500(Lcom/spark/BaseAssistantActivity;)F

    move-result v0

    const v4, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, v4

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    add-double/2addr v2, v4

    float-to-double v4, v0

    add-double/2addr v2, v4

    double-to-float v0, v2

    const v2, 0x3f7851ec    # 0.97f

    .line 512
    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v2, 0x3f970a3d    # 1.18f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 513
    iget-object v2, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v2, v2, Lcom/spark/BaseAssistantActivity;->ballContainer:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_4

    .line 514
    iget-object v2, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v2, v2, Lcom/spark/BaseAssistantActivity;->ballContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 515
    iget-object v2, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v2, v2, Lcom/spark/BaseAssistantActivity;->ballContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setScaleY(F)V

    .line 517
    :cond_4
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    iget v0, v0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    if-eq v0, v1, :cond_6

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    iget v0, v0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-boolean v0, v0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    if-eqz v0, :cond_5

    goto :goto_3

    .line 524
    :cond_5
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p1}, Lcom/spark/BaseAssistantActivity;->access$700(Lcom/spark/BaseAssistantActivity;)V

    goto :goto_5

    .line 520
    :cond_6
    :goto_3
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    iget v0, v0, Lcom/spark/BaseAssistantActivity;->currentAiState:I

    if-ne v0, v1, :cond_7

    const v0, 0x44bb8000    # 1500.0f

    goto :goto_4

    :cond_7
    const v0, 0x459c4000    # 5000.0f

    :goto_4
    float-to-long v1, v0

    .line 521
    rem-long/2addr p1, v1

    long-to-float p1, p1

    div-float/2addr p1, v0

    const/high16 p2, 0x43b40000    # 360.0f

    mul-float/2addr p1, p2

    .line 522
    iget-object p2, p0, Lcom/spark/BaseAssistantActivity$4;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p2, p1}, Lcom/spark/BaseAssistantActivity;->access$600(Lcom/spark/BaseAssistantActivity;F)V

    .line 526
    :goto_5
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_8
    :goto_6
    return-void
.end method
