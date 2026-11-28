.class Lcom/spark/BaseAssistantActivity$6;
.super Ljava/lang/Object;
.source "BaseAssistantActivity.java"

# interfaces
.implements Landroid/speech/RecognitionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/BaseAssistantActivity;->initGoogleRecognizer()V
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

    .line 977
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onPartialResults$1$com-spark-BaseAssistantActivity$6(Ljava/lang/String;)V
    .locals 1

    .line 1016
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v0, v0, Lcom/spark/BaseAssistantActivity;->tvUserText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v0, v0, Lcom/spark/BaseAssistantActivity;->tvUserText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onResults$0$com-spark-BaseAssistantActivity$6()V
    .locals 1

    .line 1003
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {v0}, Lcom/spark/BaseAssistantActivity;->access$1400(Lcom/spark/BaseAssistantActivity;)V

    return-void
.end method

.method public onBeginningOfSpeech()V
    .locals 0

    return-void
.end method

.method public onBufferReceived([B)V
    .locals 0

    return-void
.end method

.method public onEndOfSpeech()V
    .locals 2

    .line 987
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/spark/BaseAssistantActivity;->access$1002(Lcom/spark/BaseAssistantActivity;Z)Z

    .line 988
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v1, 0x0

    iput v1, v0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 989
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {v0}, Lcom/spark/BaseAssistantActivity;->access$1100(Lcom/spark/BaseAssistantActivity;)V

    return-void
.end method

.method public onError(I)V
    .locals 2

    .line 992
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/spark/BaseAssistantActivity;->access$1002(Lcom/spark/BaseAssistantActivity;Z)Z

    .line 993
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v0, 0x0

    iput v0, p1, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    .line 994
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-static {p1}, Lcom/spark/BaseAssistantActivity;->access$1100(Lcom/spark/BaseAssistantActivity;)V

    .line 995
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-boolean p1, p1, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    const-wide/16 v0, 0x64

    invoke-static {p1, v0, v1}, Lcom/spark/BaseAssistantActivity;->access$1200(Lcom/spark/BaseAssistantActivity;J)V

    :cond_0
    return-void
.end method

.method public onEvent(ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onPartialResults(Landroid/os/Bundle;)V
    .locals 2

    .line 1011
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-boolean v0, v0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 1013
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1014
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-boolean v0, v0, Lcom/spark/BaseAssistantActivity;->isWaitingForWakeWord:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 1015
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1016
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v0, v0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/spark/BaseAssistantActivity$6$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/spark/BaseAssistantActivity$6$$ExternalSyntheticLambda1;-><init>(Lcom/spark/BaseAssistantActivity$6;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public onReadyForSpeech(Landroid/os/Bundle;)V
    .locals 1

    .line 978
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/spark/BaseAssistantActivity;->access$1002(Lcom/spark/BaseAssistantActivity;Z)Z

    return-void
.end method

.method public onResults(Landroid/os/Bundle;)V
    .locals 5

    .line 998
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/spark/BaseAssistantActivity;->access$1002(Lcom/spark/BaseAssistantActivity;Z)Z

    .line 999
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v2, 0x0

    iput v2, v0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    if-eqz p1, :cond_0

    .line 1001
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1002
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1003
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object v0, v0, Lcom/spark/BaseAssistantActivity;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/spark/BaseAssistantActivity$6$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/spark/BaseAssistantActivity$6$$ExternalSyntheticLambda0;-><init>(Lcom/spark/BaseAssistantActivity$6;)V

    const-wide/16 v3, 0xfa

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1004
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/spark/BaseAssistantActivity;->access$1300(Lcom/spark/BaseAssistantActivity;Ljava/lang/String;)V

    return-void

    .line 1008
    :cond_0
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-boolean p1, p1, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    const-wide/16 v0, 0x64

    invoke-static {p1, v0, v1}, Lcom/spark/BaseAssistantActivity;->access$1200(Lcom/spark/BaseAssistantActivity;J)V

    :cond_1
    return-void
.end method

.method public onRmsChanged(F)V
    .locals 3

    .line 981
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-boolean v0, v0, Lcom/spark/BaseAssistantActivity;->isAiSpeakingOrProcessing:Z

    if-nez v0, :cond_1

    .line 982
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$6;->this$0:Lcom/spark/BaseAssistantActivity;

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p1, v1

    if-lez v2, :cond_0

    sub-float/2addr p1, v1

    const/high16 v2, 0x40e00000    # 7.0f

    div-float/2addr p1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, v0, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    :cond_1
    return-void
.end method
