.class public final synthetic Lcom/spark/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/spark/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/spark/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/spark/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/spark/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/spark/MainActivity;

    invoke-virtual {v0}, Lcom/spark/MainActivity;->lambda$collectDataAndAuthenticate$4$com-spark-MainActivity()V

    return-void
.end method
