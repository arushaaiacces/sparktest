.class Lcom/spark/PermissionsActivity$Step;
.super Ljava/lang/Object;
.source "PermissionsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/spark/PermissionsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Step"
.end annotation


# instance fields
.field final action:Ljava/lang/Runnable;

.field final check:Lcom/spark/PermissionsActivity$Check;

.field final desc:Ljava/lang/String;

.field final synthetic this$0:Lcom/spark/PermissionsActivity;

.field final title:Ljava/lang/String;

.field final voice:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 42
    iput-object p1, p0, Lcom/spark/PermissionsActivity$Step;->this$0:Lcom/spark/PermissionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p2, p0, Lcom/spark/PermissionsActivity$Step;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/spark/PermissionsActivity$Step;->desc:Ljava/lang/String;

    iput-object p4, p0, Lcom/spark/PermissionsActivity$Step;->voice:Ljava/lang/String;

    .line 44
    iput-object p5, p0, Lcom/spark/PermissionsActivity$Step;->check:Lcom/spark/PermissionsActivity$Check;

    iput-object p6, p0, Lcom/spark/PermissionsActivity$Step;->action:Ljava/lang/Runnable;

    return-void
.end method
