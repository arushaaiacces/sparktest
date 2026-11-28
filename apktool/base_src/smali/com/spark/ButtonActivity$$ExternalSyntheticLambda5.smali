.class public final synthetic Lcom/spark/ButtonActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/spark/ButtonActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/spark/ButtonActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/spark/ButtonActivity$$ExternalSyntheticLambda5;->f$0:Lcom/spark/ButtonActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/spark/ButtonActivity$$ExternalSyntheticLambda5;->f$0:Lcom/spark/ButtonActivity;

    invoke-virtual {v0}, Lcom/spark/ButtonActivity;->lambda$animateEntrance$2$com-spark-ButtonActivity()V

    return-void
.end method
