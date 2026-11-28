.class Lcom/spark/BaseAssistantActivity$14;
.super Ljava/lang/Object;
.source "BaseAssistantActivity.java"

# interfaces
.implements Landroid/media/audiofx/Visualizer$OnDataCaptureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/BaseAssistantActivity;->attachHelpVisualizer(I)V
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

    .line 1933
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$14;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFftDataCapture(Landroid/media/audiofx/Visualizer;[BI)V
    .locals 0

    return-void
.end method

.method public onWaveFormDataCapture(Landroid/media/audiofx/Visualizer;[BI)V
    .locals 4

    if-eqz p2, :cond_3

    .line 1936
    array-length p1, p2

    if-nez p1, :cond_0

    goto :goto_2

    .line 1938
    :cond_0
    array-length p1, p2

    const-wide/16 v0, 0x0

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p1, :cond_1

    aget-byte v2, p2, p3

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v2, v2, -0x80

    int-to-long v2, v2

    mul-long/2addr v2, v2

    add-long/2addr v0, v2

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    long-to-double v0, v0

    .line 1942
    array-length p1, p2

    int-to-double p1, p1

    div-double/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    .line 1943
    iget-object p3, p0, Lcom/spark/BaseAssistantActivity$14;->this$0:Lcom/spark/BaseAssistantActivity;

    const-wide/high16 v0, 0x4010000000000000L    # 4.0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_2

    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    sub-double/2addr p1, v0

    const-wide/high16 v0, 0x4042000000000000L    # 36.0

    div-double/2addr p1, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    double-to-float p1, p1

    :goto_1
    iput p1, p3, Lcom/spark/BaseAssistantActivity;->targetAudioVolume:F

    :cond_3
    :goto_2
    return-void
.end method
