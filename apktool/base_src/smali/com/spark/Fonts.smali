.class public final Lcom/spark/Fonts;
.super Ljava/lang/Object;
.source "Fonts.java"


# static fields
.field private static bold:Landroid/graphics/Typeface;

.field private static regular:Landroid/graphics/Typeface;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/view/View;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 34
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/spark/Fonts;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    .line 35
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/spark/Fonts;->bold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    .line 36
    invoke-static {p0, v0, v1}, Lcom/spark/Fonts;->applyInternal(Landroid/view/View;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V

    return-void
.end method

.method private static applyInternal(Landroid/view/View;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V
    .locals 2

    .line 40
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 41
    check-cast p0, Landroid/widget/TextView;

    .line 42
    invoke-virtual {p0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 43
    invoke-virtual {v0}, Landroid/graphics/Typeface;->isBold()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object p1, p2

    :cond_0
    if-eqz p1, :cond_2

    .line 45
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_1

    .line 46
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 47
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 48
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/spark/Fonts;->applyInternal(Landroid/view/View;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public static bold(Landroid/content/Context;)Landroid/graphics/Typeface;
    .locals 1

    .line 26
    sget-object v0, Lcom/spark/Fonts;->bold:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    .line 27
    :try_start_0
    sget v0, Lcom/spark/R$font;->sparkbold:I

    invoke-static {p0, v0}, Landroidx/core/content/res/ResourcesCompat;->getFont(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lcom/spark/Fonts;->bold:Landroid/graphics/Typeface;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    :catch_0
    :cond_0
    sget-object p0, Lcom/spark/Fonts;->bold:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public static regular(Landroid/content/Context;)Landroid/graphics/Typeface;
    .locals 1

    .line 19
    sget-object v0, Lcom/spark/Fonts;->regular:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    .line 20
    :try_start_0
    sget v0, Lcom/spark/R$font;->sparkregular:I

    invoke-static {p0, v0}, Landroidx/core/content/res/ResourcesCompat;->getFont(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lcom/spark/Fonts;->regular:Landroid/graphics/Typeface;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    :catch_0
    :cond_0
    sget-object p0, Lcom/spark/Fonts;->regular:Landroid/graphics/Typeface;

    return-object p0
.end method
