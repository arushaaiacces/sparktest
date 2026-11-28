.class Lcom/spark/WelcomeActivity$1;
.super Ljava/lang/Object;
.source "WelcomeActivity.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/spark/WelcomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/WelcomeActivity;


# direct methods
.method constructor <init>(Lcom/spark/WelcomeActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 277
    iput-object p1, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 1

    .line 280
    iget-object p1, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p1}, Lcom/spark/WelcomeActivity;->access$000(Lcom/spark/WelcomeActivity;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p1}, Lcom/spark/WelcomeActivity;->access$100(Lcom/spark/WelcomeActivity;)F

    move-result p1

    const/4 p2, 0x0

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_0

    goto :goto_0

    .line 282
    :cond_0
    iget-object p1, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    const p2, 0x3f4ccccd    # 0.8f

    invoke-static {p1, p2}, Lcom/spark/WelcomeActivity;->access$216(Lcom/spark/WelcomeActivity;F)F

    .line 283
    iget-object p1, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p1}, Lcom/spark/WelcomeActivity;->access$200(Lcom/spark/WelcomeActivity;)F

    move-result p1

    iget-object p2, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p2}, Lcom/spark/WelcomeActivity;->access$100(Lcom/spark/WelcomeActivity;)F

    move-result p2

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_1

    .line 284
    iget-object p1, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p1}, Lcom/spark/WelcomeActivity;->access$100(Lcom/spark/WelcomeActivity;)F

    move-result p2

    invoke-static {p1, p2}, Lcom/spark/WelcomeActivity;->access$224(Lcom/spark/WelcomeActivity;F)F

    .line 287
    :cond_1
    iget-object p1, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p1}, Lcom/spark/WelcomeActivity;->access$300(Lcom/spark/WelcomeActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p2}, Lcom/spark/WelcomeActivity;->access$200(Lcom/spark/WelcomeActivity;)F

    move-result p2

    neg-float p2, p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 288
    iget-object p1, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p1}, Lcom/spark/WelcomeActivity;->access$400(Lcom/spark/WelcomeActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {p2}, Lcom/spark/WelcomeActivity;->access$100(Lcom/spark/WelcomeActivity;)F

    move-result p2

    iget-object v0, p0, Lcom/spark/WelcomeActivity$1;->this$0:Lcom/spark/WelcomeActivity;

    invoke-static {v0}, Lcom/spark/WelcomeActivity;->access$200(Lcom/spark/WelcomeActivity;)F

    move-result v0

    sub-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 290
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_2
    :goto_0
    return-void
.end method
