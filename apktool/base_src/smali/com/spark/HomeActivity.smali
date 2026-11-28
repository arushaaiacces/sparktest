.class public Lcom/spark/HomeActivity;
.super Lcom/spark/BaseAssistantActivity;
.source "HomeActivity.java"


# static fields
.field public static volatile ALIVE:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 12
    invoke-super {p0, p1}, Lcom/spark/BaseAssistantActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 13
    sput-boolean p1, Lcom/spark/HomeActivity;->ALIVE:Z

    .line 14
    sget p1, Lcom/spark/R$layout;->home:I

    invoke-virtual {p0, p1}, Lcom/spark/HomeActivity;->setContentView(I)V

    .line 15
    invoke-virtual {p0}, Lcom/spark/HomeActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 16
    invoke-virtual {p0}, Lcom/spark/HomeActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 17
    invoke-virtual {p0}, Lcom/spark/HomeActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 18
    invoke-virtual {p0}, Lcom/spark/HomeActivity;->startAssistant()V

    .line 19
    invoke-virtual {p0}, Lcom/spark/HomeActivity;->checkNotificationAccessPermission()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 30
    sput-boolean v0, Lcom/spark/HomeActivity;->ALIVE:Z

    .line 31
    invoke-super {p0}, Lcom/spark/BaseAssistantActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 24
    invoke-super {p0}, Lcom/spark/BaseAssistantActivity;->onResume()V

    .line 25
    invoke-virtual {p0}, Lcom/spark/HomeActivity;->checkBackgroundExecutionSettings()V

    return-void
.end method
