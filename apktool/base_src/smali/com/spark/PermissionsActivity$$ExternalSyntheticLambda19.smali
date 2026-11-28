.class public final synthetic Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/spark/PermissionsActivity$Step;


# direct methods
.method public synthetic constructor <init>(Lcom/spark/PermissionsActivity$Step;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda19;->f$0:Lcom/spark/PermissionsActivity$Step;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda19;->f$0:Lcom/spark/PermissionsActivity$Step;

    invoke-static {v0, p1}, Lcom/spark/PermissionsActivity;->lambda$addRow$16(Lcom/spark/PermissionsActivity$Step;Landroid/view/View;)V

    return-void
.end method
