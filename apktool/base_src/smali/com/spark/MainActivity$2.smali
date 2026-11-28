.class Lcom/spark/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/spark/RequestNetwork$RequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/MainActivity;->sendDeviceInfo(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/spark/MainActivity;


# direct methods
.method constructor <init>(Lcom/spark/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 339
    iput-object p1, p0, Lcom/spark/MainActivity$2;->this$0:Lcom/spark/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 350
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/spark/MainActivity$2;->this$0:Lcom/spark/MainActivity;

    const-class v0, Lcom/spark/WelcomeActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 351
    iget-object p2, p0, Lcom/spark/MainActivity$2;->this$0:Lcom/spark/MainActivity;

    invoke-virtual {p2, p1}, Lcom/spark/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 352
    iget-object p1, p0, Lcom/spark/MainActivity$2;->this$0:Lcom/spark/MainActivity;

    invoke-virtual {p1}, Lcom/spark/MainActivity;->finish()V

    return-void
.end method

.method public onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 0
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

    .line 342
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/spark/MainActivity$2;->this$0:Lcom/spark/MainActivity;

    const-class p3, Lcom/spark/WelcomeActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 343
    const-string p2, "slide"

    const-string p3, "welcome"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 344
    iget-object p2, p0, Lcom/spark/MainActivity$2;->this$0:Lcom/spark/MainActivity;

    invoke-virtual {p2, p1}, Lcom/spark/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 345
    iget-object p1, p0, Lcom/spark/MainActivity$2;->this$0:Lcom/spark/MainActivity;

    invoke-virtual {p1}, Lcom/spark/MainActivity;->finish()V

    return-void
.end method
