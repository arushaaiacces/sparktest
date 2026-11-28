.class Lcom/spark/BaseAssistantActivity$2;
.super Ljava/lang/Object;
.source "BaseAssistantActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/spark/BaseAssistantActivity;->setupMusicControls()V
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

    .line 294
    iput-object p1, p0, Lcom/spark/BaseAssistantActivity$2;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    if-eqz p3, :cond_0

    .line 296
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$2;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p1, p1, Lcom/spark/BaseAssistantActivity;->musicCurrentTime:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$2;->this$0:Lcom/spark/BaseAssistantActivity;

    iget-object p1, p1, Lcom/spark/BaseAssistantActivity;->musicCurrentTime:Landroid/widget/TextView;

    iget-object p3, p0, Lcom/spark/BaseAssistantActivity$2;->this$0:Lcom/spark/BaseAssistantActivity;

    div-int/lit16 p2, p2, 0x3e8

    invoke-static {p3, p2}, Lcom/spark/BaseAssistantActivity;->access$100(Lcom/spark/BaseAssistantActivity;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 298
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$2;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/spark/BaseAssistantActivity;->access$202(Lcom/spark/BaseAssistantActivity;Z)Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3

    .line 300
    iget-object v0, p0, Lcom/spark/BaseAssistantActivity$2;->this$0:Lcom/spark/BaseAssistantActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/spark/BaseAssistantActivity;->access$202(Lcom/spark/BaseAssistantActivity;Z)Z

    .line 302
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.spark.music.SEEK"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/spark/BaseAssistantActivity$2;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {v1}, Lcom/spark/BaseAssistantActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 303
    iget-object v1, p0, Lcom/spark/BaseAssistantActivity$2;->this$0:Lcom/spark/BaseAssistantActivity;

    const-class v2, Lcom/spark/SparkMusicService;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 304
    const-string v1, "pos"

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 305
    iget-object p1, p0, Lcom/spark/BaseAssistantActivity$2;->this$0:Lcom/spark/BaseAssistantActivity;

    invoke-virtual {p1, v0}, Lcom/spark/BaseAssistantActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
