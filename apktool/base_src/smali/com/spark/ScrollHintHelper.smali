.class public final Lcom/spark/ScrollHintHelper;
.super Ljava/lang/Object;
.source "ScrollHintHelper.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/widget/ScrollView;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    .line 17
    :cond_0
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x1

    .line 18
    invoke-virtual {p0, v1}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v2, 0x42700000    # 60.0f

    mul-float/2addr v2, v0

    .line 19
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 20
    invoke-virtual {p0, v1}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 22
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 23
    instance-of v2, v1, Landroid/widget/FrameLayout;

    if-nez v2, :cond_1

    return-void

    .line 24
    :cond_1
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 26
    const-string v3, "\u2303"

    invoke-static {v2, v3, v0}, Lcom/spark/ScrollHintHelper;->chevron(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v3

    .line 27
    const-string v4, "\u2304"

    invoke-static {v2, v4, v0}, Lcom/spark/ScrollHintHelper;->chevron(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v2

    .line 29
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x31

    const/4 v6, -0x2

    invoke-direct {v4, v6, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float/2addr v0, v5

    .line 32
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 33
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x51

    invoke-direct {v5, v6, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 36
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 38
    invoke-virtual {v1, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    invoke-virtual {v1, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 41
    new-instance v0, Lcom/spark/ScrollHintHelper$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v3, v2}, Lcom/spark/ScrollHintHelper$$ExternalSyntheticLambda0;-><init>(Landroid/widget/ScrollView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 47
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lcom/spark/ScrollHintHelper$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/spark/ScrollHintHelper$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 48
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static chevron(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 1

    .line 52
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 53
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p0, -0x33000001    # -1.3421772E8f

    .line 54
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x2

    const/high16 p1, 0x41a00000    # 20.0f

    .line 55
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p0, 0x11

    .line 56
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p0, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    .line 57
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    mul-int/lit8 p1, p0, 0x6

    .line 58
    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 p0, 0x40c00000    # 6.0f

    mul-float/2addr p2, p0

    const/4 p0, 0x0

    const/high16 p1, -0x1000000

    .line 59
    invoke-virtual {v0, p2, p0, p0, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/16 p0, 0x8

    .line 60
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setVisibility(I)V

    return-object v0
.end method

.method static synthetic lambda$attach$0(Landroid/widget/ScrollView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 3

    const/4 v0, 0x1

    .line 42
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v0

    const/4 v1, -0x1

    .line 43
    invoke-virtual {p0, v1}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result p0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    move p0, v2

    .line 44
    :goto_0
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 45
    :goto_1
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
