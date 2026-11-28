.class public Lcom/spark/ButtonActivity;
.super Lcom/spark/BaseAssistantActivity;
.source "ButtonActivity.java"


# instance fields
.field private bottomSheetCard:Landroid/widget/LinearLayout;

.field private overlayContainer:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;-><init>()V

    return-void
.end method

.method private animateEntrance()V
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/spark/ButtonActivity;->bottomSheetCard:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 68
    :cond_0
    new-instance v1, Lcom/spark/ButtonActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/spark/ButtonActivity$$ExternalSyntheticLambda5;-><init>(Lcom/spark/ButtonActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private dismissWithAnimation()V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/spark/ButtonActivity;->bottomSheetCard:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 81
    invoke-virtual {p0}, Lcom/spark/ButtonActivity;->finish()V

    return-void

    .line 84
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/spark/ButtonActivity;->bottomSheetCard:Landroid/widget/LinearLayout;

    .line 85
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    .line 86
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 87
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/spark/ButtonActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/spark/ButtonActivity$$ExternalSyntheticLambda4;-><init>(Lcom/spark/ButtonActivity;)V

    .line 88
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 89
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private enableShowWhenLocked()V
    .locals 2

    .line 31
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    .line 32
    invoke-static {p0, v0}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Lcom/spark/ButtonActivity;Z)V

    .line 33
    invoke-static {p0, v0}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m$1(Lcom/spark/ButtonActivity;Z)V

    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual {p0}, Lcom/spark/ButtonActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x680000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$setupPopupInteractions$1(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method private setupPopupInteractions()V
    .locals 2

    .line 60
    sget v0, Lcom/spark/R$id;->overlayContainer:I

    invoke-virtual {p0, v0}, Lcom/spark/ButtonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/ButtonActivity;->overlayContainer:Landroid/view/View;

    .line 61
    sget v0, Lcom/spark/R$id;->bottomSheetCard:I

    invoke-virtual {p0, v0}, Lcom/spark/ButtonActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/ButtonActivity;->bottomSheetCard:Landroid/widget/LinearLayout;

    .line 62
    iget-object v0, p0, Lcom/spark/ButtonActivity;->overlayContainer:Landroid/view/View;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/spark/ButtonActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/spark/ButtonActivity$$ExternalSyntheticLambda2;-><init>(Lcom/spark/ButtonActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/spark/ButtonActivity;->bottomSheetCard:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/spark/ButtonActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/spark/ButtonActivity$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void
.end method

.method private setupWindowAppearance()V
    .locals 3

    .line 48
    invoke-virtual {p0}, Lcom/spark/ButtonActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 50
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x51

    .line 51
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 52
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/16 v1, 0x80

    .line 53
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const/4 v1, 0x0

    .line 54
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 55
    const-string v1, "#0E0E0E"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected initialWaitForWakeWord()Z
    .locals 3

    .line 43
    invoke-virtual {p0}, Lcom/spark/ButtonActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/spark/ButtonActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "from_wake"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 44
    :cond_0
    invoke-super {p0}, Lcom/spark/BaseAssistantActivity;->initialWaitForWakeWord()Z

    move-result v0

    return v0
.end method

.method synthetic lambda$animateEntrance$2$com-spark-ButtonActivity()V
    .locals 3

    .line 69
    iget-object v0, p0, Lcom/spark/ButtonActivity;->bottomSheetCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/spark/ButtonActivity;->bottomSheetCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x44160000    # 600.0f

    .line 70
    :goto_0
    iget-object v1, p0, Lcom/spark/ButtonActivity;->bottomSheetCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 71
    iget-object v0, p0, Lcom/spark/ButtonActivity;->bottomSheetCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 72
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x118

    .line 73
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 74
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method synthetic lambda$setupPopupInteractions$0$com-spark-ButtonActivity(Landroid/view/View;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lcom/spark/ButtonActivity;->dismissWithAnimation()V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/spark/ButtonActivity;->dismissWithAnimation()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 21
    invoke-super {p0, p1}, Lcom/spark/BaseAssistantActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    invoke-direct {p0}, Lcom/spark/ButtonActivity;->enableShowWhenLocked()V

    .line 23
    sget p1, Lcom/spark/R$layout;->button:I

    invoke-virtual {p0, p1}, Lcom/spark/ButtonActivity;->setContentView(I)V

    .line 24
    invoke-direct {p0}, Lcom/spark/ButtonActivity;->setupWindowAppearance()V

    .line 25
    invoke-virtual {p0}, Lcom/spark/ButtonActivity;->startAssistant()V

    .line 26
    invoke-direct {p0}, Lcom/spark/ButtonActivity;->setupPopupInteractions()V

    .line 27
    invoke-direct {p0}, Lcom/spark/ButtonActivity;->animateEntrance()V

    return-void
.end method

.method protected startFlow()V
    .locals 0

    .line 94
    invoke-virtual {p0}, Lcom/spark/ButtonActivity;->startSelectedSttEngine()V

    return-void
.end method
