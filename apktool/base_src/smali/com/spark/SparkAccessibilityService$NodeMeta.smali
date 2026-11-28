.class Lcom/spark/SparkAccessibilityService$NodeMeta;
.super Ljava/lang/Object;
.source "SparkAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/spark/SparkAccessibilityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NodeMeta"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/Rect;

.field final isEditable:Z

.field final viewId:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/graphics/Rect;Ljava/lang/String;Z)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/spark/SparkAccessibilityService$NodeMeta;->bounds:Landroid/graphics/Rect;

    .line 52
    iput-object p2, p0, Lcom/spark/SparkAccessibilityService$NodeMeta;->viewId:Ljava/lang/String;

    .line 53
    iput-boolean p3, p0, Lcom/spark/SparkAccessibilityService$NodeMeta;->isEditable:Z

    return-void
.end method
