.class public Lcom/spark/SparkTileService;
.super Landroid/service/quicksettings/TileService;
.source "SparkTileService.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/service/quicksettings/TileService;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick()V
    .locals 3

    .line 12
    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onClick()V

    .line 13
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/ButtonActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10020000

    .line 14
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 15
    const-string v1, "from_wake"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 17
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_0

    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    .line 18
    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 20
    invoke-static {p0, v1}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Lcom/spark/SparkTileService;Landroid/app/PendingIntent;)V

    goto :goto_0

    .line 22
    :cond_0
    invoke-static {p0, v0}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Lcom/spark/SparkTileService;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 26
    :catch_0
    :try_start_1
    invoke-static {p0, v0}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m$1(Lcom/spark/SparkTileService;Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_0
    return-void
.end method
