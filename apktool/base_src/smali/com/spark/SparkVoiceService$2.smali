.class Lcom/spark/SparkVoiceService$2;
.super Ljava/lang/Object;
.source "SparkVoiceService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/SparkVoiceService;->showBubble()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downX:F

.field downY:F

.field moved:Z

.field startX:I

.field startY:I

.field final synthetic this$0:Lcom/spark/SparkVoiceService;

.field final synthetic val$params:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method constructor <init>(Lcom/spark/SparkVoiceService;Landroid/view/WindowManager$LayoutParams;)V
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

    .line 359
    iput-object p1, p0, Lcom/spark/SparkVoiceService$2;->this$0:Lcom/spark/SparkVoiceService;

    iput-object p2, p0, Lcom/spark/SparkVoiceService$2;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 363
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_5

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    return v0

    .line 369
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lcom/spark/SparkVoiceService$2;->downX:F

    sub-float/2addr p1, v0

    float-to-int p1, p1

    .line 370
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v0, p0, Lcom/spark/SparkVoiceService$2;->downY:F

    sub-float/2addr p2, v0

    float-to-int p2, p2

    .line 371
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v2, 0xc

    if-gt v0, v2, :cond_1

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le v0, v2, :cond_2

    :cond_1
    iput-boolean v1, p0, Lcom/spark/SparkVoiceService$2;->moved:Z

    .line 372
    :cond_2
    iget-object v0, p0, Lcom/spark/SparkVoiceService$2;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/spark/SparkVoiceService$2;->startX:I

    add-int/2addr v2, p1

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p1, p0, Lcom/spark/SparkVoiceService$2;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v0, p0, Lcom/spark/SparkVoiceService$2;->startY:I

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 373
    :try_start_0
    iget-object p1, p0, Lcom/spark/SparkVoiceService$2;->this$0:Lcom/spark/SparkVoiceService;

    invoke-static {p1}, Lcom/spark/SparkVoiceService;->access$600(Lcom/spark/SparkVoiceService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/spark/SparkVoiceService$2;->this$0:Lcom/spark/SparkVoiceService;

    invoke-static {p2}, Lcom/spark/SparkVoiceService;->access$500(Lcom/spark/SparkVoiceService;)Landroid/view/View;

    move-result-object p2

    iget-object v0, p0, Lcom/spark/SparkVoiceService$2;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v1

    .line 376
    :cond_3
    iget-boolean p1, p0, Lcom/spark/SparkVoiceService$2;->moved:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/spark/SparkVoiceService$2;->this$0:Lcom/spark/SparkVoiceService;

    invoke-static {p1}, Lcom/spark/SparkVoiceService;->access$700(Lcom/spark/SparkVoiceService;)V

    :cond_4
    return v1

    .line 365
    :cond_5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/spark/SparkVoiceService$2;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/spark/SparkVoiceService$2;->downY:F

    .line 366
    iget-object p1, p0, Lcom/spark/SparkVoiceService$2;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/spark/SparkVoiceService$2;->startX:I

    iget-object p1, p0, Lcom/spark/SparkVoiceService$2;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/spark/SparkVoiceService$2;->startY:I

    iput-boolean v0, p0, Lcom/spark/SparkVoiceService$2;->moved:Z

    return v1
.end method
