.class public Lcom/spark/GuideActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "GuideActivity.java"


# instance fields
.field private btnBack:Landroid/widget/TextView;

.field private guideContentContainer:Landroid/widget/LinearLayout;

.field private guideRootLayout:Landroid/widget/LinearLayout;

.field private sh:Landroid/content/SharedPreferences;

.field private tvHeaderTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private addDescription(Ljava/lang/String;)V
    .locals 3

    .line 284
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 285
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x424243

    .line 286
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v1, 0x41500000    # 13.0f

    .line 287
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 p1, 0x40c00000    # 6.0f

    const/high16 v1, 0x3f800000    # 1.0f

    .line 288
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/16 p1, 0x8

    const/16 v1, 0x10

    const/4 v2, 0x0

    .line 289
    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 290
    iget-object p1, p0, Lcom/spark/GuideActivity;->guideContentContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addHeaderTitle(Ljava/lang/String;)V
    .locals 2

    .line 275
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 276
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    .line 277
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v1, 0x41880000    # 17.0f

    .line 278
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    .line 279
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 280
    iget-object p1, p0, Lcom/spark/GuideActivity;->guideContentContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 304
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 305
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0xe

    .line 306
    invoke-direct {p0, v2}, Lcom/spark/GuideActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/spark/GuideActivity;->dp(I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 308
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v5, -0x1

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 312
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 315
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    const/4 v3, 0x2

    .line 317
    invoke-virtual {v2, v3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, 0x0

    .line 318
    invoke-virtual {v2, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 319
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 321
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 322
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0x424243

    .line 323
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41400000    # 12.0f

    .line 324
    invoke-virtual {p1, v3, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 p2, 0x40800000    # 4.0f

    const/high16 v2, 0x3f800000    # 1.0f

    .line 325
    invoke-virtual {p1, p2, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 p2, 0x6

    .line 326
    invoke-direct {p0, p2}, Lcom/spark/GuideActivity;->dp(I)I

    move-result v2

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/spark/GuideActivity;->dp(I)I

    move-result v6

    invoke-virtual {p1, v4, v2, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 327
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 330
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p3, -0x1f1f20

    .line 331
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x41300000    # 11.0f

    .line 332
    invoke-virtual {p1, v3, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 333
    invoke-virtual {p1, v4, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 334
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p4, :cond_0

    .line 336
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 337
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 338
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p4, -0x8a8a8b

    .line 339
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 340
    invoke-virtual {p1, v3, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 341
    invoke-direct {p0, p2}, Lcom/spark/GuideActivity;->dp(I)I

    move-result p2

    invoke-virtual {p1, v4, p2, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 342
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 345
    :cond_0
    iget-object p1, p0, Lcom/spark/GuideActivity;->guideContentContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 347
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 348
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1}, Lcom/spark/GuideActivity;->dp(I)I

    move-result p3

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-direct {p2, v5, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 349
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const p2, -0xe5e5e6

    .line 350
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 351
    iget-object p2, p0, Lcom/spark/GuideActivity;->guideContentContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addSectionTitle(Ljava/lang/String;)V
    .locals 3

    .line 294
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 295
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x1f1f20

    .line 296
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v1, 0x41700000    # 15.0f

    .line 297
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    .line 298
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p1, 0x8

    const/16 v1, 0xe

    const/4 v2, 0x0

    .line 299
    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 300
    iget-object p1, p0, Lcom/spark/GuideActivity;->guideContentContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildMonochromeGuide()V
    .locals 4

    .line 48
    iget-object v0, p0, Lcom/spark/GuideActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "s_language"

    const-string v2, "persian"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    iget-object v1, p0, Lcom/spark/GuideActivity;->guideRootLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 52
    iget-object v1, p0, Lcom/spark/GuideActivity;->btnBack:Landroid/widget/TextView;

    const-string v2, "\u2192"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    iget-object v1, p0, Lcom/spark/GuideActivity;->tvHeaderTitle:Landroid/widget/TextView;

    const-string v2, "\u0631\u0627\u0647\u0646\u0645\u0627\u06cc \u062c\u0627\u0645\u0639 \u0627\u0633\u067e\u0627\u0631\u06a9"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 55
    :cond_0
    iget-object v1, p0, Lcom/spark/GuideActivity;->guideRootLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 56
    iget-object v1, p0, Lcom/spark/GuideActivity;->btnBack:Landroid/widget/TextView;

    const-string v2, "\u2190"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    iget-object v1, p0, Lcom/spark/GuideActivity;->tvHeaderTitle:Landroid/widget/TextView;

    const-string v2, "Spark Complete Guide"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    :goto_0
    iget-object v1, p0, Lcom/spark/GuideActivity;->guideContentContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-eqz v0, :cond_1

    .line 63
    const-string v1, "\u0622\u0645\u0648\u0632\u0634 \u0635\u0641\u0631 \u062a\u0627 \u0635\u062f \u0627\u0645\u06a9\u0627\u0646\u0627\u062a \u0648 \u0642\u0627\u0628\u0644\u06cc\u062a\u200c\u0647\u0627\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9"

    invoke-direct {p0, v1}, Lcom/spark/GuideActivity;->addHeaderTitle(Ljava/lang/String;)V

    .line 64
    const-string v1, "\u0627\u0633\u067e\u0627\u0631\u06a9 \u06cc\u06a9 \u062f\u0633\u062a\u06cc\u0627\u0631 \u0635\u0648\u062a\u06cc \u0648 \u0639\u0627\u0645\u0644 \u0647\u0648\u0634\u0645\u0646\u062f \u062e\u0648\u062f\u06a9\u0627\u0631 \u0627\u0633\u062a. \u0634\u0645\u0627 \u0645\u06cc\u200c\u062a\u0648\u0627\u0646\u06cc\u062f \u0628\u0627 \u0635\u062f\u0627\u06cc \u0637\u0628\u06cc\u0639\u06cc \u0628\u0627 \u0622\u0646 \u06af\u0641\u062a\u06af\u0648 \u06a9\u0646\u06cc\u062f \u06cc\u0627 \u062a\u0645\u0627\u0645\u06cc \u062f\u0633\u062a\u0648\u0631\u0627\u062a \u0633\u06cc\u0633\u062a\u0645\u06cc\u060c \u0648\u0628\u060c \u0627\u0631\u062a\u0628\u0627\u0637\u06cc \u0648 \u06a9\u0646\u062a\u0631\u0644 \u0628\u0631\u0646\u0627\u0645\u0647\u200c\u0647\u0627 \u0631\u0627 \u0628\u062f\u0648\u0646 \u0644\u0645\u0633 \u0635\u0641\u062d\u0647 \u0635\u0627\u062f\u0631 \u0646\u0645\u0627\u06cc\u06cc\u062f."

    invoke-direct {p0, v1}, Lcom/spark/GuideActivity;->addDescription(Ljava/lang/String;)V

    .line 65
    const-string v1, "\u0642\u0627\u0628\u0644\u06cc\u062a\u200c\u0647\u0627 \u0648 \u062f\u0633\u062a\u0648\u0631\u0627\u062a \u0635\u0648\u062a\u06cc"

    invoke-direct {p0, v1}, Lcom/spark/GuideActivity;->addSectionTitle(Ljava/lang/String;)V

    goto :goto_1

    .line 67
    :cond_1
    const-string v1, "Spark 0 to 100 Comprehensive Feature Guide"

    invoke-direct {p0, v1}, Lcom/spark/GuideActivity;->addHeaderTitle(Ljava/lang/String;)V

    .line 68
    const-string v1, "Spark is an autonomous mobile voice assistant. Speak naturally to converse, execute device commands, search the web, or let Spark control apps hands-free."

    invoke-direct {p0, v1}, Lcom/spark/GuideActivity;->addDescription(Ljava/lang/String;)V

    .line 69
    const-string v1, "All Features & Voice Command Guide"

    invoke-direct {p0, v1}, Lcom/spark/GuideActivity;->addSectionTitle(Ljava/lang/String;)V

    :goto_1
    if-eqz v0, :cond_2

    .line 73
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0628\u0631\u0648 \u062a\u0648\u06cc \u062a\u0644\u06af\u0631\u0627\u0645 \u0628\u0647 \u0639\u0644\u06cc \u067e\u06cc\u0627\u0645 \u0628\u062f\u0647 \u0633\u0644\u0627\u0645\u00bb \u06cc\u0627 \u00ab\u0627\u06cc\u0646\u0633\u062a\u0627\u06af\u0631\u0627\u0645 \u0631\u0648 \u0628\u0627\u0632 \u06a9\u0646\u00bb"

    const-string v1, "\u0646\u06a9\u062a\u0647: \u0646\u06cc\u0627\u0632 \u0628\u0647 \u0641\u0639\u0627\u0644 \u0628\u0648\u062f\u0646 \u062f\u0633\u062a\u0631\u0633\u06cc Accessibility (\u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u067e\u0630\u06cc\u0631\u06cc) \u062f\u0631 \u062a\u0646\u0638\u06cc\u0645\u0627\u062a \u06af\u0648\u0634\u06cc."

    const-string v2, "\u2022 \u0639\u0627\u0645\u0644 \u062e\u0648\u062f\u06a9\u0627\u0631 \u0647\u0648\u0634\u0645\u0646\u062f (APP_TASK)"

    const-string v3, "\u0627\u0633\u067e\u0627\u0631\u06a9 \u0645\u06cc\u200c\u062a\u0648\u0627\u0646\u062f \u0628\u0631\u0646\u0627\u0645\u0647\u200c\u0647\u0627 (\u0645\u0627\u0646\u0646\u062f \u062a\u0644\u06af\u0631\u0627\u0645\u060c \u0648\u0627\u062a\u0633\u0627\u067e\u060c \u0627\u06cc\u0646\u0633\u062a\u0627\u06af\u0631\u0627\u0645 \u0648...) \u0631\u0627 \u0628\u0627\u0632 \u06a9\u0631\u062f\u0647\u060c \u062f\u06a9\u0645\u0647\u200c\u0647\u0627 \u0631\u0627 \u0644\u0645\u0633 \u06a9\u0646\u062f\u060c \u0645\u062a\u0646 \u062a\u0627\u06cc\u067e \u06a9\u0646\u062f \u0648 \u067e\u06cc\u0627\u0645\u200c\u0647\u0627 \u06cc\u0627 \u0648\u0638\u0627\u06cc\u0641 \u0631\u0627 \u0628\u0647 \u0635\u0648\u0631\u062a \u062e\u0648\u062f\u06a9\u0627\u0631 \u0628\u062f\u0648\u0646 \u062f\u062e\u0627\u0644\u062a \u062f\u0633\u062a \u0627\u0646\u062c\u0627\u0645 \u062f\u0647\u062f."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0628\u0647 \u0639\u0644\u06cc \u0632\u0646\u06af \u0628\u0632\u0646\u00bb (\u0648 \u0647\u0646\u06af\u0627\u0645 \u0632\u0646\u06af: \u00ab\u062c\u0648\u0627\u0628 \u0628\u062f\u0647\u00bb \u06cc\u0627 \u00ab\u0631\u062f \u06a9\u0646\u00bb)"

    const-string v1, "\u0646\u06cc\u0627\u0632 \u0628\u0647 \u062f\u0633\u062a\u0631\u0633\u06cc \u0645\u062e\u0627\u0637\u0628\u06cc\u0646 \u0648 \u062a\u0645\u0627\u0633\u200c\u0647\u0627."

    const-string v2, "\u2022 \u062a\u0645\u0627\u0633 \u062a\u0644\u0641\u0646\u06cc \u0648 \u0645\u062f\u06cc\u0631\u06cc\u062a \u0645\u06a9\u0627\u0644\u0645\u0627\u062a (CALL)"

    const-string v3, "\u062a\u0645\u0627\u0633 \u0628\u0627 \u0646\u0627\u0645 \u0645\u062e\u0627\u0637\u0628 \u06cc\u0627 \u0634\u0645\u0627\u0631\u0647 \u062a\u0644\u0641\u0646. \u0647\u0645\u0686\u0646\u06cc\u0646 \u0647\u0646\u06af\u0627\u0645 \u0632\u0646\u06af \u062e\u0648\u0631\u062f\u0646 \u06af\u0648\u0634\u06cc\u060c \u0627\u0633\u067e\u0627\u0631\u06a9 \u0646\u0627\u0645 \u062a\u0645\u0627\u0633\u200c\u06af\u06cc\u0631\u0646\u062f\u0647 \u0631\u0627 \u0627\u0639\u0644\u0627\u0645 \u06a9\u0631\u062f\u0647 \u0648 \u0628\u0627 \u0641\u0631\u0645\u0627\u0646 \u0635\u0648\u062a\u06cc \u0634\u0645\u0627 \u062a\u0645\u0627\u0633 \u0631\u0627 \u0648\u0635\u0644 \u06cc\u0627 \u0631\u062f \u0645\u06cc\u200c\u06a9\u0646\u062f."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0628\u0647 \u0631\u0636\u0627 \u067e\u06cc\u0627\u0645 \u0628\u062f\u0647 \u0645\u0646 \u0631\u0633\u06cc\u062f\u0645\u00bb \u06cc\u0627 \u00ab\u0622\u062e\u0631\u06cc\u0646 \u067e\u06cc\u0627\u0645\u06a9 \u0645\u0646 \u0631\u0648 \u0628\u062e\u0648\u0646\u00bb"

    const-string v1, "\u0627\u0633\u067e\u0627\u0631\u06a9 \u0645\u06cc\u200c\u067e\u0631\u0633\u062f: \u00ab\u0645\u06cc\u200c\u062e\u0648\u0627\u06cc \u0628\u0631\u0627\u0634 \u062c\u0648\u0627\u0628 \u0628\u0641\u0631\u0633\u062a\u0645\u061f\u00bb \u0648 \u0628\u0627 \u0628\u0644\u0647 \u06af\u0641\u062a\u0646 \u067e\u06cc\u0627\u0645 \u0634\u0645\u0627 \u0627\u0631\u0633\u0627\u0644 \u0645\u06cc\u200c\u0634\u0648\u062f."

    const-string v2, "\u2022 \u0627\u0631\u0633\u0627\u0644\u060c \u062e\u0648\u0627\u0646\u062f\u0646 \u0648 \u067e\u0627\u0633\u062e \u0628\u0647 \u067e\u06cc\u0627\u0645\u06a9 (SMS & READ_SMS)"

    const-string v3, "\u0627\u0631\u0633\u0627\u0644 \u067e\u06cc\u0627\u0645\u06a9 \u0628\u0627 \u0645\u062a\u0646 \u062f\u0644\u062e\u0648\u0627\u0647 \u0628\u0647 \u0645\u062e\u0627\u0637\u0628\u060c \u062e\u0648\u0627\u0646\u062f\u0646 \u0622\u062e\u0631\u06cc\u0646 \u067e\u06cc\u0627\u0645\u06a9 \u0648\u0631\u0648\u062f\u06cc\u060c \u0648 \u0627\u0645\u06a9\u0627\u0646 \u067e\u0627\u0633\u062e \u0635\u0648\u062a\u06cc \u0628\u0644\u0627\u0641\u0627\u0635\u0644\u0647 \u0628\u0639\u062f \u0627\u0632 \u0634\u0646\u06cc\u062f\u0646 \u067e\u06cc\u0627\u0645."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627\u06cc \u062c\u062f\u06cc\u062f \u0631\u0648 \u0628\u062e\u0648\u0646\u00bb \u06cc\u0627 \u00ab\u067e\u06cc\u0627\u0645 \u06a9\u06cc \u0628\u0648\u062f\u061f\u00bb"

    const-string v1, "\u0646\u06cc\u0627\u0632 \u0628\u0647 \u0641\u0639\u0627\u0644 \u0628\u0648\u062f\u0646 \u062f\u0633\u062a\u0631\u0633\u06cc \u062e\u0648\u0627\u0646\u062f\u0646 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627 (Notification Access)."

    const-string v2, "\u2022 \u062e\u0648\u0627\u0646\u062f\u0646 \u0647\u0648\u0634\u0645\u0646\u062f \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627 (READ_NOTIF)"

    const-string v3, "\u0627\u0633\u067e\u0627\u0631\u06a9 \u0628\u0647 \u0645\u062d\u0636 \u0622\u0645\u062f\u0646 \u067e\u06cc\u0627\u0645\u06cc \u062f\u0631 \u062a\u0644\u06af\u0631\u0627\u0645\u060c \u0648\u0627\u062a\u0633\u0627\u067e \u06cc\u0627 \u0647\u0631 \u0628\u0631\u0646\u0627\u0645\u0647 \u062f\u06cc\u06af\u0631 \u0627\u0639\u0644\u0627\u0645 \u0645\u06cc\u200c\u06a9\u0646\u062f \u06a9\u0647 \u0686\u0647 \u06a9\u0633\u06cc \u067e\u06cc\u0627\u0645 \u062f\u0627\u062f\u0647 \u0648 \u062f\u0631 \u0635\u0648\u0631\u062a \u062a\u0645\u0627\u06cc\u0644 \u0645\u062a\u0646 \u06a9\u0627\u0645\u0644 \u0622\u0646 \u0631\u0627 \u0628\u0631\u0627\u06cc \u0634\u0645\u0627 \u0645\u06cc\u200c\u062e\u0648\u0627\u0646\u062f."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0622\u0647\u0646\u06af \u0634\u0627\u062f\u0645\u0647\u0631 \u0631\u0648 \u067e\u062e\u0634 \u06a9\u0646\u00bb \u06cc\u0627 \u00ab\u06cc\u06a9 \u0645\u0648\u0633\u06cc\u0642\u06cc \u0622\u0631\u0627\u0645\u0634\u200c\u0628\u062e\u0634 \u0628\u0630\u0627\u0631\u00bb"

    const-string v1, "\u06a9\u0646\u062a\u0631\u0644 \u0628\u0627 \u067e\u0646\u0644 \u067e\u062e\u0634 \u0646\u06cc\u062a\u06cc\u0648 \u062f\u0631\u0648\u0646 \u0628\u0631\u0646\u0627\u0645\u0647."

    const-string v2, "\u2022 \u067e\u062e\u0634 \u0622\u0646\u0644\u0627\u06cc\u0646 \u0645\u0648\u0633\u06cc\u0642\u06cc \u0648 \u0633\u0627\u0646\u062f\u06a9\u0644\u0627\u062f (PLAY_MUSIC)"

    const-string v3, "\u062c\u0633\u062a\u062c\u0648 \u0648 \u067e\u062e\u0634 \u0622\u0646\u0644\u0627\u06cc\u0646 \u062a\u0631\u0627\u0646\u0647\u200c\u0647\u0627 \u0645\u0633\u062a\u0642\u06cc\u0645\u0627\u064b \u0627\u0632 SoundCloud \u0628\u062f\u0648\u0646 \u0646\u06cc\u0627\u0632 \u0628\u0647 \u062f\u0627\u0646\u0644\u0648\u062f\u060c \u0647\u0645\u0631\u0627\u0647 \u0628\u0627 \u067e\u0646\u0644 \u0627\u062e\u062a\u0635\u0627\u0635\u06cc \u0645\u0648\u0632\u06cc\u06a9\u200c\u067e\u0644\u06cc\u0631 \u062f\u0631 \u067e\u0627\u06cc\u06cc\u0646 \u0635\u0641\u062d\u0647."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0647\u0648\u0627\u06cc \u062a\u0647\u0631\u0627\u0646 \u0686\u0637\u0648\u0631\u0647\u061f\u00bb\u060c \u00ab\u0642\u06cc\u0645\u062a \u062f\u0644\u0627\u0631 \u0648 \u0633\u06a9\u0647 \u0686\u0646\u062f\u0647\u061f\u00bb \u06cc\u0627 \u00ab\u0628\u06cc\u062a\u200c\u06a9\u0648\u06cc\u0646 \u0686\u0642\u062f\u0631 \u0634\u062f\u0647\u061f\u00bb"

    const-string v1, "\u062f\u0627\u062f\u0647\u200c\u0647\u0627 \u0628\u0647 \u0635\u0648\u0631\u062a \u0632\u0646\u062f\u0647 \u0627\u0632 \u0633\u0631\u0648\u0631\u0647\u0627\u06cc \u0645\u0627\u0644\u06cc \u0648 \u0647\u0648\u0627\u0634\u0646\u0627\u0633\u06cc \u062f\u0631\u06cc\u0627\u0641\u062a \u0645\u06cc\u200c\u0634\u0648\u0646\u062f."

    const-string v2, "\u2022 \u0627\u0637\u0644\u0627\u0639\u0627\u062a \u0622\u0628\u200c\u0648\u0647\u0648\u0627\u060c \u0637\u0644\u0627\u060c \u0627\u0631\u0632 \u0648 \u0631\u0645\u0632\u0627\u0631\u0632\u0647\u0627 (RATES & WEATHER)"

    const-string v3, "\u062f\u0631\u06cc\u0627\u0641\u062a \u0648\u0636\u0639\u06cc\u062a \u0632\u0646\u062f\u0647 \u0622\u0628 \u0648 \u0647\u0648\u0627\u06cc \u062a\u0645\u0627\u0645\u06cc \u0634\u0647\u0631\u0647\u0627\u060c \u0642\u06cc\u0645\u062a \u0644\u062d\u0638\u0647\u200c\u0627\u06cc \u062f\u0644\u0627\u0631\u060c \u06cc\u0648\u0631\u0648\u060c \u0637\u0644\u0627\u060c \u0633\u06a9\u0647 \u0648 \u0627\u0631\u0632\u0647\u0627\u06cc \u062f\u06cc\u062c\u06cc\u062a\u0627\u0644 \u0646\u0638\u06cc\u0631 \u0628\u06cc\u062a\u200c\u06a9\u0648\u06cc\u0646."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u062f\u0631 \u0645\u0648\u0631\u062f \u0647\u0648\u0634 \u0645\u0635\u0646\u0648\u0639\u06cc \u0633\u0631\u0686 \u06a9\u0646\u00bb \u06cc\u0627 \u00ab\u0622\u062e\u0631\u06cc\u0646 \u0627\u062e\u0628\u0627\u0631 \u0648\u0631\u0632\u0634\u06cc \u0686\u06cc\u0647\u061f\u00bb"

    const-string v1, "\u0646\u062a\u0627\u06cc\u062c \u0628\u0647 \u0632\u0628\u0627\u0646 \u0637\u0628\u06cc\u0639\u06cc \u062a\u0648\u0633\u0637 \u0647\u0648\u0634 \u0645\u0635\u0646\u0648\u0639\u06cc \u062e\u0644\u0627\u0635\u0647 \u0648 \u062e\u0648\u0627\u0646\u062f\u0647 \u0645\u06cc\u200c\u0634\u0648\u0646\u062f."

    const-string v2, "\u2022 \u062c\u0633\u062a\u062c\u0648\u06cc \u0648\u0628 \u0648 \u0627\u0637\u0644\u0627\u0639\u0627\u062a \u0631\u0648\u0632 (SEARCH_WEB)"

    const-string v3, "\u067e\u0627\u0633\u062e \u0628\u0647 \u0633\u0648\u0627\u0644\u0627\u062a \u0639\u0644\u0645\u06cc\u060c \u0627\u0637\u0644\u0627\u0639\u0627\u062a \u0639\u0645\u0648\u0645\u06cc\u060c \u0645\u0642\u0627\u0644\u0627\u062a\u060c \u062f\u0633\u062a\u0648\u0631 \u067e\u062e\u062a\u060c \u0627\u062e\u0628\u0627\u0631 \u0648 \u062c\u0633\u062a\u062c\u0648 \u062f\u0631 \u06af\u0648\u06af\u0644."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0635\u062f\u0627 \u0631\u0648 \u0628\u0630\u0627\u0631 \u0631\u0648\u06cc \u06f5\u06f0 \u062f\u0631\u0635\u062f\u00bb\u060c \u00ab\u0635\u062f\u0627 \u0631\u0648 \u06a9\u0645 \u06a9\u0646\u00bb \u06cc\u0627 \u00ab\u0646\u0648\u0631 \u0635\u0641\u062d\u0647 \u0631\u0648 \u0632\u06cc\u0627\u062f \u06a9\u0646\u00bb"

    const-string v1, "\u062a\u0646\u0638\u06cc\u0645 \u0645\u0633\u062a\u0642\u06cc\u0645 \u0628\u062f\u0648\u0646 \u0646\u06cc\u0627\u0632 \u0628\u0647 \u06a9\u0644\u06cc\u062f\u0647\u0627\u06cc \u0641\u06cc\u0632\u06cc\u06a9\u06cc \u06af\u0648\u0634\u06cc."

    const-string v2, "\u2022 \u06a9\u0646\u062a\u0631\u0644 \u0628\u0644\u0646\u062f\u06cc \u0635\u062f\u0627 \u0648 \u0646\u0648\u0631 \u0646\u0645\u0627\u06cc\u0634\u06af\u0631 (VOLUME & BRIGHTNESS)"

    const-string v3, "\u06a9\u0645 \u06cc\u0627 \u0632\u06cc\u0627\u062f \u06a9\u0631\u062f\u0646 \u0635\u062f\u0627\u06cc \u0631\u0633\u0627\u0646\u0647 \u06af\u0648\u0634\u06cc \u0628\u0627 \u062f\u0631\u0635\u062f \u062f\u0644\u062e\u0648\u0627\u0647 \u06cc\u0627 \u0645\u06cc\u0648\u062a \u06a9\u0631\u062f\u0646 \u06a9\u0627\u0645\u0644\u060c \u0628\u0647 \u0647\u0645\u0631\u0627\u0647 \u062a\u0646\u0638\u06cc\u0645 \u0647\u0648\u0634\u0645\u0646\u062f \u0631\u0648\u0634\u0646\u0627\u06cc\u06cc \u0635\u0641\u062d\u0647 \u0646\u0645\u0627\u06cc\u0634."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0633\u0627\u0639\u062a \u06f7 \u0635\u0628\u062d \u0628\u06cc\u062f\u0627\u0631\u0645 \u06a9\u0646\u00bb \u06cc\u0627 \u00ab\u062a\u0627\u06cc\u0645\u0631 \u06f5 \u062f\u0642\u06cc\u0642\u0647\u200c\u0627\u06cc \u0628\u0630\u0627\u0631\u00bb"

    const-string v1, "\u0622\u0644\u0627\u0631\u0645 \u0645\u0633\u062a\u0642\u06cc\u0645\u0627\u064b \u062f\u0631 \u0633\u0627\u0639\u062a \u06af\u0648\u0634\u06cc \u062a\u0646\u0638\u06cc\u0645 \u0645\u06cc\u200c\u0634\u0648\u062f."

    const-string v2, "\u2022 \u0632\u0646\u06af \u0647\u0634\u062f\u0627\u0631 \u0648 \u062a\u0627\u06cc\u0645\u0631 \u0645\u0639\u06a9\u0648\u0633 \u0635\u0648\u062a\u06cc (ALARM & TIMER)"

    const-string v3, "\u062a\u0646\u0638\u06cc\u0645 \u0622\u0644\u0627\u0631\u0645 \u0633\u0627\u0639\u062a \u0628\u0631\u0627\u06cc \u0632\u0645\u0627\u0646 \u0645\u0634\u062e\u0635\u060c \u0648 \u0627\u062c\u0631\u0627\u06cc \u062a\u0627\u06cc\u0645\u0631 \u0645\u0639\u06a9\u0648\u0633 \u06a9\u0647 \u067e\u0633 \u0627\u0632 \u067e\u0627\u06cc\u0627\u0646\u060c \u0627\u0633\u067e\u0627\u0631\u06a9 \u0635\u0648\u062a\u06cc \u0627\u062a\u0645\u0627\u0645 \u062a\u0627\u06cc\u0645\u0631 \u0631\u0627 \u0627\u0639\u0644\u0627\u0645 \u0645\u06cc\u200c\u06a9\u0646\u062f."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u062c\u0644\u0633\u0647 \u06a9\u0627\u0631\u06cc \u0628\u0631\u0627\u06cc \u0641\u0631\u062f\u0627 \u0633\u0627\u0639\u062a \u06f5 \u0639\u0635\u0631 \u062b\u0628\u062a \u06a9\u0646\u00bb"

    const-string v1, "\u0647\u0645\u06af\u0627\u0645\u200c\u0633\u0627\u0632\u06cc \u0628\u0627 \u062a\u0642\u0648\u06cc\u0645 \u0631\u0633\u0645\u06cc \u06af\u0648\u0634\u06cc."

    const-string v2, "\u2022 \u062b\u0628\u062a \u0631\u0648\u06cc\u062f\u0627\u062f \u0648 \u06cc\u0627\u062f\u0622\u0648\u0631 \u062f\u0631 \u062a\u0642\u0648\u06cc\u0645 (EVENT)"

    const-string v3, "\u062b\u0628\u062a \u062c\u0644\u0633\u0627\u062a \u06a9\u0627\u0631\u06cc\u060c \u0642\u0631\u0627\u0631\u0647\u0627 \u0648 \u06cc\u0627\u062f\u0622\u0648\u0631\u0647\u0627 \u0647\u0645\u0631\u0627\u0647 \u0628\u0627 \u0633\u0627\u0639\u062a \u0648 \u062a\u0627\u0631\u06cc\u062e \u062f\u0642\u06cc\u0642 \u062f\u0631 \u062a\u0642\u0648\u06cc\u0645 \u0631\u0633\u0645\u06cc \u062f\u0633\u062a\u06af\u0627\u0647."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0634\u0627\u0631\u0698 \u0628\u0627\u062a\u0631\u06cc \u0686\u0642\u062f\u0631\u0647\u061f\u00bb \u06cc\u0627 \u00ab\u0648\u0636\u0639\u06cc\u062a \u0628\u0627\u062a\u0631\u06cc \u0686\u0637\u0648\u0631\u0647\u061f\u00bb"

    const-string v1, "\u0647\u0648\u0634\u0645\u0646\u062f \u0648 \u0645\u0633\u062a\u0642\u0644 \u0627\u0632 \u0628\u0631\u0646\u062f \u06af\u0648\u0634\u06cc."

    const-string v2, "\u2022 \u0648\u0636\u0639\u06cc\u062a \u0628\u0627\u062a\u0631\u06cc \u0648 \u067e\u0627\u06cc\u0634 \u0634\u0627\u0631\u0698\u0631 (BATTERY)"

    const-string v3, "\u0627\u0639\u0644\u0627\u0645 \u062f\u0631\u0635\u062f \u062f\u0642\u06cc\u0642 \u0628\u0627\u062a\u0631\u06cc \u0648 \u0648\u0636\u0639\u06cc\u062a \u0634\u0627\u0631\u0698. \u0647\u0645\u0686\u0646\u06cc\u0646 \u0628\u0627 \u0645\u062a\u0635\u0644 \u06cc\u0627 \u0642\u0637\u0639 \u0634\u062f\u0646 \u0634\u0627\u0631\u0698\u0631\u060c \u0627\u0633\u067e\u0627\u0631\u06a9 \u0648\u0636\u0639\u06cc\u062a \u0631\u0627 \u0635\u0648\u062a\u06cc \u0627\u0639\u0644\u0627\u0645 \u0645\u06cc\u200c\u06a9\u0646\u062f."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u06cc\u0627\u062f\u062f\u0627\u0634\u062a \u06a9\u0646 \u0641\u0631\u062f\u0627 \u0645\u062f\u0627\u0631\u06a9 \u0631\u0648 \u0628\u0628\u0631\u0645\u00bb \u06cc\u0627 \u00ab\u06cc\u0627\u062f\u062f\u0627\u0634\u062a\u200c\u0647\u0627\u06cc \u0645\u0646 \u0631\u0648 \u0628\u062e\u0648\u0646\u00bb"

    const-string v1, "\u06cc\u0627\u062f\u062f\u0627\u0634\u062a\u200c\u0647\u0627 \u062f\u0631 \u062d\u0627\u0641\u0638\u0647 \u0627\u0645\u0646 \u062f\u0633\u062a\u06af\u0627\u0647 \u0630\u062e\u06cc\u0631\u0647 \u0645\u06cc\u200c\u0634\u0648\u0646\u062f."

    const-string v2, "\u2022 \u0630\u062e\u06cc\u0631\u0647 \u0648 \u0645\u062f\u06cc\u0631\u06cc\u062a \u06cc\u0627\u062f\u062f\u0627\u0634\u062a\u200c\u0647\u0627\u06cc \u0635\u0648\u062a\u06cc (VOICE_NOTES)"

    const-string v3, "\u0627\u0633\u067e\u0627\u0631\u06a9 \u06cc\u0627\u062f\u062f\u0627\u0634\u062a\u200c\u0647\u0627\u06cc \u0631\u0648\u0632\u0627\u0646\u0647 \u0634\u0645\u0627 \u0631\u0627 \u0630\u062e\u06cc\u0631\u0647 \u06a9\u0631\u062f\u0647 \u0648 \u0647\u0631 \u0632\u0645\u0627\u0646 \u0628\u062e\u0648\u0627\u0647\u06cc\u062f \u062a\u0645\u0627\u0645 \u0622\u0646\u200c\u0647\u0627 \u0631\u0627 \u0628\u0647 \u062a\u0631\u062a\u06cc\u0628 \u0628\u0631\u0627\u06cc \u0634\u0645\u0627 \u0645\u06cc\u200c\u062e\u0648\u0627\u0646\u062f."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0635\u0628\u062d \u0628\u062e\u06cc\u0631\u00bb \u06cc\u0627 \u00ab\u06af\u0632\u0627\u0631\u0634 \u0627\u0645\u0631\u0648\u0632 \u0631\u0648 \u0628\u0647\u0645 \u0628\u062f\u0647\u00bb"

    const-string v1, "\u0628\u0647\u062a\u0631\u06cc\u0646 \u0641\u0631\u0645\u0627\u0646 \u0628\u0631\u0627\u06cc \u0634\u0631\u0648\u0639 \u0631\u0648\u0632 \u06a9\u0627\u0631\u06cc."

    const-string v2, "\u2022 \u06af\u0632\u0627\u0631\u0634 \u0635\u0628\u062d\u06af\u0627\u0647\u06cc \u0631\u0648\u0632\u0627\u0646\u0647 (BRIEFING)"

    const-string v3, "\u062f\u0631\u06cc\u0627\u0641\u062a \u06cc\u06a9 \u062c\u0645\u0639\u200c\u0628\u0646\u062f\u06cc \u06a9\u0627\u0645\u0644 \u0627\u0632 \u0631\u0648\u0632 \u0634\u0627\u0645\u0644 \u0627\u0639\u0644\u0627\u0645 \u0633\u0627\u0639\u062a\u060c \u0648\u0636\u0639\u06cc\u062a \u0628\u0627\u062a\u0631\u06cc \u0648 \u0634\u0627\u0631\u0698\u060c \u062a\u0639\u062f\u0627\u062f \u06cc\u0627\u062f\u062f\u0627\u0634\u062a\u200c\u0647\u0627 \u0648 \u0628\u0631\u0646\u0627\u0645\u0647\u200c\u0647\u0627."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0686\u0631\u0627\u063a\u200c\u0642\u0648\u0647 \u0631\u0648 \u0631\u0648\u0634\u0646 \u06a9\u0646\u00bb\u060c \u00ab\u0648\u0627\u06cc\u200c\u0641\u0627\u06cc \u0631\u0648 \u062e\u0627\u0645\u0648\u0634 \u06a9\u0646\u00bb \u06cc\u0627 \u00ab\u0628\u0644\u0648\u062a\u0648\u062b \u0631\u0648 \u0628\u0627\u0632 \u06a9\u0646\u00bb"

    const-string v1, "\u0633\u0627\u0632\u06af\u0627\u0631 \u0628\u0627 \u0627\u0646\u062f\u0631\u0648\u06cc\u062f \u06f5 \u062a\u0627 \u06f1\u06f5."

    const-string v2, "\u2022 \u06a9\u0646\u062a\u0631\u0644 \u0686\u0631\u0627\u063a\u200c\u0642\u0648\u0647\u060c \u0648\u0627\u06cc\u200c\u0641\u0627\u06cc \u0648 \u0628\u0644\u0648\u062a\u0648\u062b (FLASH, WIFI, BLUETOOTH)"

    const-string v3, "\u0631\u0648\u0634\u0646 \u06cc\u0627 \u062e\u0627\u0645\u0648\u0634 \u06a9\u0631\u062f\u0646 \u0686\u0631\u0627\u063a\u200c\u0642\u0648\u0647\u060c \u0645\u062f\u06cc\u0631\u06cc\u062a \u0648\u0627\u06cc\u200c\u0641\u0627\u06cc \u0648 \u0647\u062f\u0627\u06cc\u062a \u0647\u0648\u0634\u0645\u0646\u062f \u0628\u0647 \u062a\u0646\u0638\u06cc\u0645\u0627\u062a \u0628\u0644\u0648\u062a\u0648\u062b \u0648 \u0634\u0628\u06a9\u0647."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u0633\u0627\u0639\u062a \u0686\u0646\u062f\u0647\u061f\u00bb \u06cc\u0627 \u00ab\u0627\u0645\u0631\u0648\u0632 \u0686\u0646\u062f\u0645\u0647\u061f\u00bb"

    const-string v1, "\u067e\u0627\u0633\u062e \u0633\u0631\u06cc\u0639 \u0648 \u062f\u0642\u06cc\u0642."

    const-string v2, "\u2022 \u0627\u0639\u0644\u0627\u0645 \u0633\u0627\u0639\u062a \u0648 \u062a\u0627\u0631\u06cc\u062e \u062f\u0642\u06cc\u0642 (TIME & DATE)"

    const-string v3, "\u0627\u0639\u0644\u0627\u0645 \u0644\u062d\u0638\u0647\u200c\u0627\u06cc \u0633\u0627\u0639\u062a \u0628\u0647 \u062f\u0642\u06cc\u0642\u0647\u060c \u0631\u0648\u0632 \u0647\u0641\u062a\u0647 \u0648 \u062a\u0627\u0631\u06cc\u062e \u0634\u0645\u0633\u06cc \u06cc\u0627 \u0645\u06cc\u0644\u0627\u062f\u06cc."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    const-string v0, "\u0645\u062b\u0627\u0644: \u00ab\u06cc\u06a9 \u0645\u062a\u0646 \u062a\u0628\u0631\u06cc\u06a9 \u062a\u0648\u0644\u062f \u0628\u06af\u0648\u00bb \u06cc\u0627 \u00ab\u0686\u06af\u0648\u0646\u0647 \u0628\u0631\u0646\u0627\u0645\u0647\u200c\u0646\u0648\u06cc\u0633\u06cc \u06cc\u0627\u062f \u0628\u06af\u06cc\u0631\u0645\u061f\u00bb"

    const-string v1, "\u067e\u0634\u062a\u06cc\u0628\u0627\u0646\u06cc \u06a9\u0627\u0645\u0644 \u0627\u0632 \u0632\u0628\u0627\u0646\u200c\u0647\u0627\u06cc \u0641\u0627\u0631\u0633\u06cc \u0648 \u0627\u0646\u06af\u0644\u06cc\u0633\u06cc."

    const-string v2, "\u2022 \u06af\u0641\u062a\u06af\u0648\u06cc \u0632\u0646\u062f\u0647\u060c \u067e\u0627\u0633\u062e \u0628\u0647 \u0633\u0648\u0627\u0644\u0627\u062a \u0648 \u062a\u062d\u0644\u06cc\u0644 (NORMAL)"

    const-string v3, "\u0645\u06a9\u0627\u0644\u0645\u0647 \u0627\u0646\u0633\u0627\u0646\u06cc\u060c \u0646\u0648\u0634\u062a\u0646 \u0645\u062a\u0646\u060c \u062a\u0631\u062c\u0645\u0647\u060c \u062d\u0644 \u0645\u0633\u0627\u0626\u0644 \u0648 \u0647\u0645\u200c\u0635\u062d\u0628\u062a\u06cc \u0628\u0627 \u0635\u062f\u0627\u06cc \u0647\u0648\u0634 \u0645\u0635\u0646\u0648\u0639\u06cc."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 170
    :cond_2
    const-string v0, "Example: \u201cGo to Telegram and text Alex hello\u201d or \u201cOpen Instagram\u201d"

    const-string v1, "Note: Requires enabling Accessibility Service in system settings."

    const-string v2, "\u2022 Autonomous Mobile Agent (APP_TASK)"

    const-string v3, "Spark can launch third-party apps (Telegram, WhatsApp, Instagram, etc.), tap buttons, type text, and complete tasks automatically."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    const-string v0, "Example: \u201cCall Mom\u201d (On ringing: \u201cAnswer\u201d or \u201cReject\u201d)"

    const-string v1, "Requires phone and contacts permissions."

    const-string v2, "\u2022 Voice Phone Calls & Call Handling (CALL)"

    const-string v3, "Call any contact or phone number hands-free. Announces incoming callers and allows voice answering or rejection."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    const-string v0, "Example: \u201cText John I will arrive soon\u201d or \u201cRead my last message\u201d"

    const-string v1, "Spark prompts you if you wish to dictate a response."

    const-string v2, "\u2022 Send, Read & Reply to SMS (SMS & READ_SMS)"

    const-string v3, "Send text messages to contacts, listen to recent incoming SMS read aloud, and reply instantly via voice."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    const-string v0, "Example: \u201cRead my notifications\u201d or \u201cWho sent a message?\u201d"

    const-string v1, "Requires Notification Access permission."

    const-string v2, "\u2022 Notification Reading (READ_NOTIF)"

    const-string v3, "Announces incoming notifications from any messaging app and offers to recite the message content."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    const-string v0, "Example: \u201cPlay ambient music\u201d or \u201cPlay acoustic chill tracks\u201d"

    const-string v1, "Controlled via the native bottom player."

    const-string v2, "\u2022 Online Music Streaming via SoundCloud (PLAY_MUSIC)"

    const-string v3, "Search and play songs directly from SoundCloud without downloading, complete with a native player."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    const-string v0, "Example: \u201cWhat is the weather in New York?\u201d or \u201cWhat is the price of Bitcoin?\u201d"

    const-string v1, "Data is fetched in real time."

    const-string v2, "\u2022 Weather, Currencies & Crypto Rates (RATES & WEATHER)"

    const-string v3, "Fetch real-time weather forecasts, global currency exchange rates, gold prices, and live cryptocurrency quotes."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    const-string v0, "Example: \u201cSearch about quantum computing\u201d or \u201cLatest tech news\u201d"

    const-string v1, "Responses are synthesized naturally by AI."

    const-string v2, "\u2022 Google Web Search & AI Q&A (SEARCH_WEB)"

    const-string v3, "Ask any factual question, science topic, recipes, coding problems, or general internet inquiries."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    const-string v0, "Example: \u201cSet volume to 50%\u201d, \u201cLower the volume\u201d, or \u201cIncrease brightness\u201d"

    const-string v1, "Direct hardware adjustment."

    const-string v2, "\u2022 Device Volume & Brightness Control (VOLUME & BRIGHTNESS)"

    const-string v3, "Adjust media volume to any percentage, mute audio, or increase/decrease display brightness hands-free."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    const-string v0, "Example: \u201cWake me up at 7 AM\u201d or \u201cStart a 5 minute timer\u201d"

    const-string v1, "Alarms are set directly in the system clock."

    const-string v2, "\u2022 Alarms & Voice Timers (ALARM & TIMER)"

    const-string v3, "Set alarms for waking up and launch countdown timers that notify you verbally upon completion."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    const-string v0, "Example: \u201cSchedule a meeting for tomorrow at 5 PM\u201d"

    const-string v1, "Synchronizes with your connected calendar."

    const-string v2, "\u2022 Calendar Events & Scheduling (EVENT)"

    const-string v3, "Schedule meetings, events, and reminders directly into the native device calendar."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    const-string v0, "Example: \u201cWhat is my battery level?\u201d or \u201cBattery status\u201d"

    const-string v1, "Works across all Android device manufacturers."

    const-string v2, "\u2022 Battery & Charger Monitoring (BATTERY)"

    const-string v3, "Get accurate battery percentage and charging state. Announces verbally when charger is connected or disconnected."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    const-string v0, "Example: \u201cNote that I need to pick up documents\u201d or \u201cRead my notes\u201d"

    const-string v1, "Stored securely on local storage."

    const-string v2, "\u2022 Voice Notes Management (VOICE_NOTES)"

    const-string v3, "Dictate personal thoughts and notes. Spark stores them locally and recites them sequentially whenever requested."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    const-string v0, "Example: \u201cGood morning\u201d or \u201cGive me today\u2019s briefing\u201d"

    const-string v1, "Ideal voice command to start your day."

    const-string v2, "\u2022 Daily Morning Briefing (BRIEFING)"

    const-string v3, "Receive a comprehensive summary of the day including time, battery health, saved notes, and greetings."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    const-string v0, "Example: \u201cTurn on the flashlight\u201d, \u201cTurn off Wi-Fi\u201d, or \u201cOpen Bluetooth\u201d"

    const-string v1, "Compatible with Android 5 to 15."

    const-string v2, "\u2022 Hardware Toggles: Flashlight, Wi-Fi & Bluetooth"

    const-string v3, "Turn on/off the flashlight, toggle Wi-Fi, or access Bluetooth settings directly."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    const-string v0, "Example: \u201cWhat time is it?\u201d or \u201cWhat is today\u2019s date?\u201d"

    const-string v1, "Fast, accurate voice answer."

    const-string v2, "\u2022 Exact Date & Time Announcement (TIME & DATE)"

    const-string v3, "Provides the exact local time, day of the week, and calendar date."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    const-string v0, "Example: \u201cWrite a thank you note\u201d or \u201cTell me an interesting fact\u201d"

    const-string v1, "Full support for English and Persian."

    const-string v2, "\u2022 Smart Conversation & Generative AI (NORMAL)"

    const-string v3, "Chat naturally, write emails, translate languages, solve problems, and communicate with AI speech synthesis."

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/spark/GuideActivity;->addMonochromeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    :goto_2
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 269
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/16 v3, 0x50

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    iget-object v1, p0, Lcom/spark/GuideActivity;->guideContentContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 271
    iget-object v0, p0, Lcom/spark/GuideActivity;->guideContentContainer:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/spark/Fonts;->apply(Landroid/view/View;)V

    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 367
    invoke-virtual {p0}, Lcom/spark/GuideActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private initViews()V
    .locals 2

    .line 34
    sget v0, Lcom/spark/R$id;->btnBack:I

    invoke-virtual {p0, v0}, Lcom/spark/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/GuideActivity;->btnBack:Landroid/widget/TextView;

    .line 35
    sget v0, Lcom/spark/R$id;->tvHeaderTitle:I

    invoke-virtual {p0, v0}, Lcom/spark/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/GuideActivity;->tvHeaderTitle:Landroid/widget/TextView;

    .line 36
    sget v0, Lcom/spark/R$id;->guideContentContainer:I

    invoke-virtual {p0, v0}, Lcom/spark/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/GuideActivity;->guideContentContainer:Landroid/widget/LinearLayout;

    .line 37
    sget v0, Lcom/spark/R$id;->guideRootLayout:I

    invoke-virtual {p0, v0}, Lcom/spark/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/GuideActivity;->guideRootLayout:Landroid/widget/LinearLayout;

    .line 39
    iget-object v0, p0, Lcom/spark/GuideActivity;->btnBack:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/GuideActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/spark/GuideActivity$$ExternalSyntheticLambda0;-><init>(Lcom/spark/GuideActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 41
    invoke-virtual {p0}, Lcom/spark/GuideActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {p0}, Lcom/spark/GuideActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 43
    invoke-virtual {p0}, Lcom/spark/GuideActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    return-void
.end method

.method private navigateBackToHome()V
    .locals 2

    .line 361
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 362
    invoke-virtual {p0, v0}, Lcom/spark/GuideActivity;->startActivity(Landroid/content/Intent;)V

    .line 363
    invoke-virtual {p0}, Lcom/spark/GuideActivity;->finish()V

    return-void
.end method


# virtual methods
.method synthetic lambda$initViews$0$com-spark-GuideActivity(Landroid/view/View;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/spark/GuideActivity;->navigateBackToHome()V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 356
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    .line 357
    invoke-direct {p0}, Lcom/spark/GuideActivity;->navigateBackToHome()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 24
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 25
    sget p1, Lcom/spark/R$layout;->guide:I

    invoke-virtual {p0, p1}, Lcom/spark/GuideActivity;->setContentView(I)V

    .line 27
    const-string p1, "sh"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/spark/GuideActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/spark/GuideActivity;->sh:Landroid/content/SharedPreferences;

    .line 28
    invoke-direct {p0}, Lcom/spark/GuideActivity;->initViews()V

    .line 29
    invoke-direct {p0}, Lcom/spark/GuideActivity;->buildMonochromeGuide()V

    .line 30
    sget p1, Lcom/spark/R$id;->guideScroll:I

    invoke-virtual {p0, p1}, Lcom/spark/GuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    invoke-static {p1}, Lcom/spark/ScrollHintHelper;->attach(Landroid/widget/ScrollView;)V

    return-void
.end method
