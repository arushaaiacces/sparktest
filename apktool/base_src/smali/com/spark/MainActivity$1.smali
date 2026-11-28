.class Lcom/spark/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/spark/RequestNetwork$RequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/MainActivity;->sendDataToServer(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/MainActivity;

.field final synthetic val$serial:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/spark/MainActivity;Ljava/lang/String;)V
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

    .line 294
    iput-object p1, p0, Lcom/spark/MainActivity$1;->this$0:Lcom/spark/MainActivity;

    iput-object p2, p0, Lcom/spark/MainActivity$1;->val$serial:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onResponse$0$com-spark-MainActivity$1(Ljava/lang/String;)V
    .locals 3

    .line 298
    iget-object v0, p0, Lcom/spark/MainActivity$1;->this$0:Lcom/spark/MainActivity;

    invoke-static {v0}, Lcom/spark/MainActivity;->access$100(Lcom/spark/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "login"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 299
    iget-object p1, p0, Lcom/spark/MainActivity$1;->this$0:Lcom/spark/MainActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/spark/MainActivity$1;->this$0:Lcom/spark/MainActivity;

    const-class v2, Lcom/spark/HomeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/spark/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 301
    :cond_0
    iget-object v0, p0, Lcom/spark/MainActivity$1;->this$0:Lcom/spark/MainActivity;

    invoke-static {v0}, Lcom/spark/MainActivity;->access$200(Lcom/spark/MainActivity;)V

    .line 302
    iget-object v0, p0, Lcom/spark/MainActivity$1;->this$0:Lcom/spark/MainActivity;

    invoke-static {v0, p1}, Lcom/spark/MainActivity;->access$300(Lcom/spark/MainActivity;Ljava/lang/String;)V

    .line 304
    :goto_0
    iget-object p1, p0, Lcom/spark/MainActivity$1;->this$0:Lcom/spark/MainActivity;

    invoke-virtual {p1}, Lcom/spark/MainActivity;->finish()V

    return-void
.end method

.method public onErrorResponse(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 310
    iget-object p1, p0, Lcom/spark/MainActivity$1;->this$0:Lcom/spark/MainActivity;

    invoke-static {p1}, Lcom/spark/MainActivity;->access$100(Lcom/spark/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v0, "s_language"

    const-string v1, "persian"

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 311
    const-string p2, "\u0639\u062f\u0645 \u0628\u0631\u0642\u0631\u0627\u0631\u06cc \u0627\u0631\u062a\u0628\u0627\u0637 \u0628\u0627 \u0633\u0631\u0648\u0631"

    goto :goto_0

    .line 312
    :cond_0
    const-string p2, "Could not connect to the server"

    :goto_0
    const/4 v0, 0x0

    .line 310
    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 312
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 297
    iget-object p1, p0, Lcom/spark/MainActivity$1;->this$0:Lcom/spark/MainActivity;

    invoke-static {p1}, Lcom/spark/MainActivity;->access$000(Lcom/spark/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/spark/MainActivity$1;->val$serial:Ljava/lang/String;

    new-instance p3, Lcom/spark/MainActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lcom/spark/MainActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/spark/MainActivity$1;Ljava/lang/String;)V

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
