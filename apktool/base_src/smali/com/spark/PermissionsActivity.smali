.class public Lcom/spark/PermissionsActivity;
.super Lcom/spark/BaseAssistantActivity;
.source "PermissionsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/spark/PermissionsActivity$Step;,
        Lcom/spark/PermissionsActivity$Check;
    }
.end annotation


# static fields
.field private static final REQ:I = 0x238c


# instance fields
.field private container:Landroid/widget/LinearLayout;

.field private isPersian:Z

.field private lastSpokenStep:I


# direct methods
.method public static synthetic $r8$lambda$4ADIDEjHLwJTKmRmry42PRw8uHQ(Lcom/spark/PermissionsActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->openBatterySettings()V

    return-void
.end method

.method public static synthetic $r8$lambda$LVvZGhh0qXzWxWiJoRJ2Hnhug_Q(Lcom/spark/PermissionsActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->canDrawOverlays()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$UDElWYgy_b2My1tgKqV1di3Ht_c(Lcom/spark/PermissionsActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->restrictedDone()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$WKlUxPCB2EIYzRn5mEWSA17U5oQ(Lcom/spark/PermissionsActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->isIgnoringBattery()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$hSDQn5C2fSlcKVKBWCO4Vm5ZmhI(Lcom/spark/PermissionsActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->isNotificationListenerEnabled()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$osH6Hi1PRhStaOT-oEzoTycPoHg(Lcom/spark/PermissionsActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->isAccessibilityEnabled()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$t8Y_NJx5jG3pg8BNX7v66jo-Nk4(Lcom/spark/PermissionsActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->canScheduleExactAlarms()Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lcom/spark/BaseAssistantActivity;-><init>()V

    const/4 v0, -0x1

    .line 34
    iput v0, p0, Lcom/spark/PermissionsActivity;->lastSpokenStep:I

    return-void
.end method

.method private addRow(Lcom/spark/PermissionsActivity$Step;I)V
    .locals 13

    .line 282
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 283
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0xc

    .line 284
    invoke-direct {p0, v2}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v2

    .line 285
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 286
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x6

    .line 287
    invoke-direct {p0, v5}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 288
    invoke-direct {p0, v5}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 289
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v2, -0xeaeaeb

    const/4 v6, 0x0

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x0

    if-ne p2, v1, :cond_1

    .line 292
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 293
    invoke-virtual {v10, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v11, 0xe

    .line 294
    invoke-direct {p0, v11}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 295
    invoke-direct {p0, v1}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v11

    const v12, -0xc5c5c6

    invoke-virtual {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 296
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 298
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 299
    iget-boolean v11, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v11, :cond_0

    const-string v11, "\u0647\u0645\u06cc\u0646 \u0631\u0627 \u0641\u0639\u0627\u0644 \u06a9\u0646"

    goto :goto_0

    :cond_0
    const-string v11, "Enable this now"

    :goto_0
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 300
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41200000    # 10.0f

    .line 301
    invoke-virtual {v10, v8, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 302
    invoke-virtual {v10, v6, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 303
    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 304
    invoke-direct {p0, v5}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v10, v9, v9, v9, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 305
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    :cond_1
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 309
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    .line 310
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 312
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 313
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 314
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v11, v9, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 315
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 318
    iget-object v11, p1, Lcom/spark/PermissionsActivity$Step;->title:Ljava/lang/String;

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 319
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41500000    # 13.0f

    .line 320
    invoke-virtual {v4, v8, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 321
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 322
    invoke-virtual {v4, v6, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 323
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 325
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 326
    iget-object v11, p1, Lcom/spark/PermissionsActivity$Step;->desc:Ljava/lang/String;

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v11, -0x616162

    .line 327
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41300000    # 11.0f

    .line 328
    invoke-virtual {v4, v8, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 329
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 330
    invoke-direct {p0, v7}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v4, v9, v7, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 331
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 332
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 334
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 335
    invoke-virtual {v4, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v7, 0x8

    const/16 v9, 0xa

    if-nez p2, :cond_3

    .line 337
    iget-boolean p1, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz p1, :cond_2

    const-string p1, "\u0641\u0639\u0627\u0644 \u2713"

    goto :goto_1

    :cond_2
    const-string p1, "On \u2713"

    :goto_1
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x994496

    .line 338
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 339
    invoke-virtual {v4, v6, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 340
    invoke-direct {p0, v9}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v7}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v9}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v4, p1, v6, v9, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_4

    :cond_3
    if-ne p2, v1, :cond_5

    .line 342
    iget-boolean v7, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v7, :cond_4

    const-string v7, "\u0641\u0639\u0627\u0644\u200c\u0633\u0627\u0632\u06cc"

    goto :goto_2

    :cond_4
    const-string v7, "Enable"

    :goto_2
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, -0x1000000

    .line 343
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 344
    invoke-virtual {v4, v6, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 345
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 346
    invoke-virtual {v6, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v7, 0x14

    .line 347
    invoke-direct {p0, v7}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 348
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v6, 0x12

    .line 349
    invoke-direct {p0, v6}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v7

    const/16 v9, 0x9

    invoke-direct {p0, v9}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v6}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v9}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v9

    invoke-virtual {v4, v7, v10, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 350
    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda19;

    invoke-direct {v6, p1}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda19;-><init>(Lcom/spark/PermissionsActivity$Step;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    .line 354
    :cond_5
    iget-boolean p1, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz p1, :cond_6

    const-string p1, "\u0628\u0639\u062f\u06cc"

    goto :goto_3

    :cond_6
    const-string p1, "Next"

    :goto_3
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x9e9e9f

    .line 355
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 356
    invoke-direct {p0, v9}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v7}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v9}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v4, p1, v6, v9, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 358
    :goto_4
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 359
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-ne p2, v8, :cond_7

    const p1, 0x3ee66666    # 0.45f

    .line 361
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 362
    :cond_7
    iget-object p1, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eq p2, v1, :cond_8

    .line 365
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 366
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {p2, v3, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 367
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 368
    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 369
    iget-object p2, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_8
    return-void
.end method

.method private buildRows()V
    .locals 13

    .line 197
    iget-object v0, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 198
    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->buildSteps()Ljava/util/List;

    move-result-object v0

    .line 200
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    move v4, v2

    move v6, v4

    move v5, v3

    :goto_0
    if-ge v4, v1, :cond_2

    .line 204
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/spark/PermissionsActivity$Step;

    invoke-direct {p0, v7}, Lcom/spark/PermissionsActivity;->safeCheck(Lcom/spark/PermissionsActivity$Step;)Z

    move-result v7

    if-eqz v7, :cond_0

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    if-ne v5, v3, :cond_1

    move v5, v4

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 208
    :cond_2
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 209
    iget-boolean v7, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v7, :cond_3

    const-string v7, "\u0631\u0627\u0647\u0646\u0645\u0627\u06cc \u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u0647\u0627"

    goto :goto_2

    :cond_3
    const-string v7, "Permissions Setup"

    :goto_2
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41900000    # 18.0f

    const/4 v8, 0x2

    .line 211
    invoke-virtual {v4, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v7, 0x3

    .line 212
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v9, 0x0

    const/4 v10, 0x1

    .line 213
    invoke-virtual {v4, v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 214
    iget-object v11, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 216
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 217
    iget-boolean v11, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v11, :cond_4

    .line 218
    const-string v11, "\u06cc\u06a9\u06cc\u200c\u06cc\u06a9\u06cc \u0648 \u0628\u0647 \u062a\u0631\u062a\u06cc\u0628 \u0641\u0639\u0627\u0644 \u06a9\u0646 \u062a\u0627 \u0642\u0627\u0637\u06cc \u0646\u0634\u0648\u062f. \u0641\u0642\u0637 \u0645\u0648\u0631\u062f\u0650 \u0631\u0648\u0634\u0646\u200c\u0634\u062f\u0647 \u0631\u0627 \u0641\u0639\u0627\u0644 \u06a9\u0646."

    goto :goto_3

    .line 219
    :cond_4
    const-string v11, "Enable them one by one, in order, so nothing gets mixed up. Just do the highlighted one."

    .line 217
    :goto_3
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v11, -0x424243

    .line 220
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41400000    # 12.0f

    .line 221
    invoke-virtual {v4, v8, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 222
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v11, 0x6

    .line 223
    invoke-direct {p0, v11}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v11

    const/4 v12, 0x4

    invoke-direct {p0, v12}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v12

    invoke-virtual {v4, v2, v11, v2, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 224
    iget-object v11, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 227
    iget-boolean v11, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v11, :cond_5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u0627\u0632 "

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u0641\u0639\u0627\u0644 \u0634\u062f"

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    .line 228
    :cond_5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " of "

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " done"

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 227
    :goto_4
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v6, -0x994496

    .line 229
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41300000    # 11.0f

    .line 230
    invoke-virtual {v4, v8, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 231
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 232
    invoke-virtual {v4, v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v6, 0xc

    .line 233
    invoke-direct {p0, v6}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v2, v2, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 234
    iget-object v6, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v4, v2

    :goto_5
    if-ge v4, v1, :cond_8

    .line 238
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/spark/PermissionsActivity$Step;

    invoke-direct {p0, v6}, Lcom/spark/PermissionsActivity;->safeCheck(Lcom/spark/PermissionsActivity$Step;)Z

    move-result v6

    if-eqz v6, :cond_6

    move v6, v2

    goto :goto_6

    :cond_6
    if-ne v4, v5, :cond_7

    move v6, v10

    goto :goto_6

    :cond_7
    move v6, v8

    .line 241
    :goto_6
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/spark/PermissionsActivity$Step;

    invoke-direct {p0, v7, v6}, Lcom/spark/PermissionsActivity;->addRow(Lcom/spark/PermissionsActivity$Step;I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_8
    if-ne v5, v3, :cond_9

    move v2, v10

    .line 245
    :cond_9
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_b

    .line 246
    iget-boolean v2, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v2, :cond_a

    const-string v2, "\u062a\u0645\u0627\u0645! \u0628\u0627\u0632\u06af\u0634\u062a"

    goto :goto_7

    :cond_a
    const-string v2, "All set! Done"

    goto :goto_7

    .line 247
    :cond_b
    iget-boolean v2, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v2, :cond_c

    const-string v2, "\u0628\u0627\u0632\u06af\u0634\u062a"

    goto :goto_7

    :cond_c
    const-string v2, "Done"

    .line 246
    :goto_7
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v2, 0x11

    .line 248
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, -0x1000000

    .line 249
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 250
    invoke-virtual {v1, v8, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 251
    invoke-virtual {v1, v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 252
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 253
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v4, 0x1a

    .line 254
    invoke-direct {p0, v4}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 255
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 256
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0xb4

    invoke-direct {p0, v4}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v4

    const/4 v6, -0x2

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 257
    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v4, 0x18

    .line 258
    invoke-direct {p0, v4}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v7, 0x1c

    .line 259
    invoke-direct {p0, v7}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 260
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 261
    invoke-direct {p0, v4}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v2

    const/16 v7, 0xd

    invoke-direct {p0, v7}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v4}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v7}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v1, v2, v8, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 262
    new-instance v2, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda20;-><init>(Lcom/spark/PermissionsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    iget-object v2, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 265
    iget-object v1, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    invoke-static {v1}, Lcom/spark/Fonts;->apply(Landroid/view/View;)V

    if-eq v5, v3, :cond_d

    .line 267
    iget v1, p0, Lcom/spark/PermissionsActivity;->lastSpokenStep:I

    if-eq v5, v1, :cond_d

    .line 268
    iput v5, p0, Lcom/spark/PermissionsActivity;->lastSpokenStep:I

    .line 269
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/spark/PermissionsActivity$Step;

    iget-object v0, v0, Lcom/spark/PermissionsActivity$Step;->voice:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/spark/PermissionsActivity;->speakOut(Ljava/lang/String;)V

    goto :goto_9

    :cond_d
    if-ne v5, v3, :cond_f

    .line 270
    iget v0, p0, Lcom/spark/PermissionsActivity;->lastSpokenStep:I

    if-eq v0, v6, :cond_f

    .line 271
    iput v6, p0, Lcom/spark/PermissionsActivity;->lastSpokenStep:I

    .line 272
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_e

    const-string v0, "\u0647\u0645\u0647\u200c\u06cc \u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u0647\u0627 \u0641\u0639\u0627\u0644 \u0634\u062f. \u062d\u0627\u0644\u0627 \u0627\u0633\u067e\u0627\u0631\u06a9 \u06a9\u0627\u0645\u0644 \u06a9\u0627\u0631 \u0645\u06cc\u200c\u06a9\u0646\u062f."

    goto :goto_8

    .line 273
    :cond_e
    const-string v0, "All permissions are enabled. Spark is fully ready now."

    .line 272
    :goto_8
    invoke-virtual {p0, v0}, Lcom/spark/PermissionsActivity;->speakOut(Ljava/lang/String;)V

    :cond_f
    :goto_9
    return-void
.end method

.method private buildSteps()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/spark/PermissionsActivity$Step;",
            ">;"
        }
    .end annotation

    .line 84
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 86
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 87
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_0

    const-string v1, "\u0645\u06cc\u06a9\u0631\u0648\u0641\u0648\u0646"

    goto :goto_0

    :cond_0
    const-string v1, "Microphone"

    :goto_0
    move-object v2, v1

    if-eqz v0, :cond_1

    .line 88
    const-string v1, "\u0628\u0631\u0627\u06cc \u0634\u0646\u06cc\u062f\u0646 \u062f\u0633\u062a\u0648\u0631\u0647\u0627\u06cc \u0635\u0648\u062a\u06cc"

    goto :goto_1

    :cond_1
    const-string v1, "To hear your voice commands"

    :goto_1
    move-object v3, v1

    if-eqz v0, :cond_2

    .line 89
    const-string v0, "\u0628\u0631\u0627\u06cc \u0634\u0646\u06cc\u062f\u0646 \u0635\u062f\u0627\u06cc \u062a\u0648 \u0628\u0647 \u0645\u06cc\u06a9\u0631\u0648\u0641\u0648\u0646 \u0646\u06cc\u0627\u0632 \u062f\u0627\u0631\u0645. \u0631\u0648\u06cc \u0641\u0639\u0627\u0644\u200c\u0633\u0627\u0632\u06cc \u0628\u0632\u0646 \u0648 \u0627\u062c\u0627\u0632\u0647 \u0628\u062f\u0647."

    goto :goto_2

    .line 90
    :cond_2
    const-string v0, "I need the microphone to hear you. Tap enable and allow it."

    :goto_2
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda21;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda21;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda8;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 86
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 95
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_3

    const-string v1, "\u0645\u062e\u0627\u0637\u0628\u06cc\u0646"

    goto :goto_3

    :cond_3
    const-string v1, "Contacts"

    :goto_3
    move-object v2, v1

    if-eqz v0, :cond_4

    .line 96
    const-string v1, "\u0628\u0631\u0627\u06cc \u062a\u0645\u0627\u0633 \u0648 \u067e\u06cc\u0627\u0645 \u0628\u0627 \u0646\u0627\u0645 \u0627\u0641\u0631\u0627\u062f"

    goto :goto_4

    :cond_4
    const-string v1, "To call or message by name"

    :goto_4
    move-object v3, v1

    if-eqz v0, :cond_5

    .line 97
    const-string v0, "\u0628\u0631\u0627\u06cc \u062a\u0645\u0627\u0633 \u0648 \u067e\u06cc\u0627\u0645 \u0628\u0627 \u0627\u0633\u0645 \u0627\u0641\u0631\u0627\u062f\u060c \u0628\u0647 \u0645\u062e\u0627\u0637\u0628\u06cc\u0646 \u0646\u06cc\u0627\u0632 \u062f\u0627\u0631\u0645. \u0627\u062c\u0627\u0632\u0647 \u0628\u062f\u0647."

    goto :goto_5

    .line 98
    :cond_5
    const-string v0, "I need contacts to call or message people by name. Please allow it."

    :goto_5
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda11;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda11;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda12;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda12;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 94
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 103
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_6

    const-string v1, "\u062a\u0644\u0641\u0646 \u0648 \u062a\u0645\u0627\u0633"

    goto :goto_6

    :cond_6
    const-string v1, "Phone & Calls"

    :goto_6
    move-object v2, v1

    if-eqz v0, :cond_7

    .line 104
    const-string v1, "\u0628\u0631\u0627\u06cc \u062a\u0645\u0627\u0633 \u0648 \u067e\u0627\u0633\u062e/\u0631\u062f \u062a\u0645\u0627\u0633\u200c\u0647\u0627"

    goto :goto_7

    :cond_7
    const-string v1, "To call and answer/reject calls"

    :goto_7
    move-object v3, v1

    if-eqz v0, :cond_8

    .line 105
    const-string v0, "\u0628\u0631\u0627\u06cc \u06af\u0631\u0641\u062a\u0646 \u0648 \u062c\u0648\u0627\u0628 \u062f\u0627\u062f\u0646 \u062a\u0645\u0627\u0633\u200c\u0647\u0627\u060c \u062f\u0633\u062a\u0631\u0633\u06cc \u062a\u0644\u0641\u0646 \u0631\u0627 \u0627\u062c\u0627\u0632\u0647 \u0628\u062f\u0647."

    goto :goto_8

    .line 106
    :cond_8
    const-string v0, "To make and answer calls, allow phone access."

    :goto_8
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda13;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda13;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda14;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda14;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 102
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 115
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_9

    const-string v1, "\u067e\u06cc\u0627\u0645\u06a9"

    goto :goto_9

    :cond_9
    const-string v1, "SMS"

    :goto_9
    move-object v2, v1

    if-eqz v0, :cond_a

    .line 116
    const-string v1, "\u0628\u0631\u0627\u06cc \u0627\u0631\u0633\u0627\u0644 \u0648 \u062e\u0648\u0627\u0646\u062f\u0646 \u067e\u06cc\u0627\u0645\u06a9"

    goto :goto_a

    :cond_a
    const-string v1, "To send and read SMS"

    :goto_a
    move-object v3, v1

    if-eqz v0, :cond_b

    .line 117
    const-string v0, "\u0628\u0631\u0627\u06cc \u062e\u0648\u0627\u0646\u062f\u0646 \u0648 \u0641\u0631\u0633\u062a\u0627\u062f\u0646 \u067e\u06cc\u0627\u0645\u06a9\u060c \u062f\u0633\u062a\u0631\u0633\u06cc \u067e\u06cc\u0627\u0645\u06a9 \u0631\u0627 \u0627\u062c\u0627\u0632\u0647 \u0628\u062f\u0647."

    goto :goto_b

    .line 118
    :cond_b
    const-string v0, "To read and send texts, allow SMS access."

    :goto_b
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda15;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda15;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda16;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda16;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 114
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_f

    .line 126
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 127
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_c

    const-string v1, "\u0646\u0645\u0627\u06cc\u0634 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627"

    goto :goto_c

    :cond_c
    const-string v1, "Show Notifications"

    :goto_c
    move-object v2, v1

    if-eqz v0, :cond_d

    .line 128
    const-string v1, "\u0628\u0631\u0627\u06cc \u0646\u0634\u0627\u0646 \u062f\u0627\u062f\u0646 \u06cc\u0627\u062f\u0622\u0648\u0631\u0647\u0627 \u0648 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627"

    goto :goto_d

    :cond_d
    const-string v1, "To show reminders and alerts"

    :goto_d
    move-object v3, v1

    if-eqz v0, :cond_e

    .line 129
    const-string v0, "\u0627\u062c\u0627\u0632\u0647 \u0628\u062f\u0647 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627 \u0648 \u06cc\u0627\u062f\u0622\u0648\u0631\u0647\u0627 \u0631\u0627 \u0646\u0634\u0627\u0646\u062a \u0628\u062f\u0647\u0645."

    goto :goto_e

    .line 130
    :cond_e
    const-string v0, "Allow me to show you notifications and reminders."

    :goto_e
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda17;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda18;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda18;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 126
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    :cond_f
    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->needsRestricted()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 135
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 136
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_10

    const-string v1, "\u0622\u0632\u0627\u062f\u0633\u0627\u0632\u06cc \u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u0647\u0627\u06cc \u0645\u062d\u062f\u0648\u062f\u0634\u062f\u0647"

    goto :goto_f

    :cond_10
    const-string v1, "Allow Restricted Settings"

    :goto_f
    move-object v2, v1

    if-eqz v0, :cond_11

    .line 137
    const-string v1, "\u0686\u0648\u0646 \u0628\u0631\u0646\u0627\u0645\u0647 \u0627\u0632 \u0628\u06cc\u0631\u0648\u0646\u0650 \u06af\u0648\u06af\u0644\u200c\u067e\u0644\u06cc \u0646\u0635\u0628 \u0634\u062f\u0647\u060c \u0627\u0648\u0644 \u0628\u0627\u06cc\u062f \u0627\u06cc\u0646 \u0631\u0627 \u0622\u0632\u0627\u062f \u06a9\u0646\u06cc"

    goto :goto_10

    .line 138
    :cond_11
    const-string v1, "Since the app was installed outside Google Play, allow this first"

    :goto_10
    move-object v3, v1

    if-eqz v0, :cond_12

    .line 139
    const-string v0, "\u0627\u0648\u0644 \u0628\u0627\u06cc\u062f \u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u0647\u0627\u06cc \u0645\u062d\u062f\u0648\u062f\u0634\u062f\u0647 \u0631\u0627 \u0622\u0632\u0627\u062f \u06a9\u0646\u06cc\u060c \u0648\u06af\u0631\u0646\u0647 \u062f\u0648 \u0645\u0648\u0631\u062f \u0628\u0639\u062f\u06cc \u062e\u0627\u06a9\u0633\u062a\u0631\u06cc \u0648 \u063a\u06cc\u0631\u0641\u0639\u0627\u0644 \u0645\u06cc\u200c\u0645\u0627\u0646\u0646\u062f. \u0631\u0648\u06cc \u062f\u06a9\u0645\u0647 \u0628\u0632\u0646 \u062a\u0627 \u0635\u0641\u062d\u0647\u200c\u06cc \u0627\u0637\u0644\u0627\u0639\u0627\u062a \u0628\u0631\u0646\u0627\u0645\u0647 \u0628\u0627\u0632 \u0634\u0648\u062f\u060c \u0628\u0639\u062f \u0631\u0648\u06cc \u0633\u0647\u200c\u0646\u0642\u0637\u0647\u200c\u06cc \u0628\u0627\u0644\u0627 \u0628\u0632\u0646 \u0648 \u06af\u0632\u06cc\u0646\u0647\u200c\u06cc Allow restricted settings \u0631\u0627 \u0627\u0646\u062a\u062e\u0627\u0628 \u06a9\u0646 \u0648 \u0628\u0631\u06af\u0631\u062f."

    goto :goto_11

    .line 140
    :cond_12
    const-string v0, "First you must allow restricted settings, otherwise the next two will stay greyed out. Tap the button to open app info, then tap the three-dot menu at the top and choose Allow restricted settings, then come back."

    :goto_11
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda22;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda22;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda23;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda23;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 135
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    :cond_13
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 150
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_14

    const-string v1, "\u062f\u0633\u062a\u0631\u0633\u06cc \u0628\u0647 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627"

    goto :goto_12

    :cond_14
    const-string v1, "Notification Access"

    :goto_12
    move-object v2, v1

    if-eqz v0, :cond_15

    .line 151
    const-string v1, "\u0628\u0631\u0627\u06cc \u062e\u0648\u0627\u0646\u062f\u0646 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627 \u0648 \u067e\u06cc\u0627\u0645\u200c\u0647\u0627\u06cc \u0628\u0631\u0646\u0627\u0645\u0647\u200c\u0647\u0627"

    goto :goto_13

    :cond_15
    const-string v1, "To read app notifications and messages"

    :goto_13
    move-object v3, v1

    if-eqz v0, :cond_16

    .line 152
    const-string v0, "\u0628\u0631\u0627\u06cc \u062e\u0648\u0627\u0646\u062f\u0646 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627 \u0648 \u067e\u06cc\u0627\u0645\u06a9\u200c\u0647\u0627\u060c \u062f\u0631 \u0635\u0641\u062d\u0647\u200c\u0627\u06cc \u06a9\u0647 \u0628\u0627\u0632 \u0645\u06cc\u200c\u0634\u0648\u062f \u0627\u0633\u067e\u0627\u0631\u06a9 \u0631\u0627 \u067e\u06cc\u062f\u0627 \u06a9\u0646 \u0648 \u0631\u0648\u0634\u0646\u0634 \u06a9\u0646\u060c \u0628\u0639\u062f \u0628\u0631\u06af\u0631\u062f."

    goto :goto_14

    .line 153
    :cond_16
    const-string v0, "To read notifications and texts, find Spark in the screen that opens and turn it on, then come back."

    :goto_14
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda24;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda24;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda25;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda25;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 149
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 158
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_17

    const-string v1, "\u0633\u0631\u0648\u06cc\u0633 \u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u067e\u0630\u06cc\u0631\u06cc"

    goto :goto_15

    :cond_17
    const-string v1, "Accessibility Service"

    :goto_15
    move-object v2, v1

    if-eqz v0, :cond_18

    .line 159
    const-string v1, "\u0628\u0631\u0627\u06cc \u0627\u062c\u0631\u0627\u06cc \u062e\u0648\u062f\u06a9\u0627\u0631 \u06a9\u0627\u0631\u0647\u0627 \u062f\u0631 \u0627\u067e\u200c\u0647\u0627"

    goto :goto_16

    :cond_18
    const-string v1, "To automate tasks inside apps"

    :goto_16
    move-object v3, v1

    if-eqz v0, :cond_19

    .line 160
    const-string v0, "\u0628\u0631\u0627\u06cc \u0627\u0646\u062c\u0627\u0645 \u062e\u0648\u062f\u06a9\u0627\u0631 \u06a9\u0627\u0631\u0647\u0627 \u062f\u0631 \u0627\u067e\u200c\u0647\u0627\u060c \u062f\u0631 \u0635\u0641\u062d\u0647\u200c\u06cc \u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u067e\u0630\u06cc\u0631\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9 \u0631\u0627 \u067e\u06cc\u062f\u0627 \u06a9\u0646 \u0648 \u0631\u0648\u0634\u0646\u0634 \u06a9\u0646\u060c \u0628\u0639\u062f \u0628\u0631\u06af\u0631\u062f."

    goto :goto_17

    .line 161
    :cond_19
    const-string v0, "To automate tasks in apps, find Spark in the accessibility screen and turn it on, then come back."

    :goto_17
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda26;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda26;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda3;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 157
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 166
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_1a

    const-string v1, "\u0646\u0645\u0627\u06cc\u0634 \u0631\u0648\u06cc \u0628\u0631\u0646\u0627\u0645\u0647\u200c\u0647\u0627\u06cc \u062f\u06cc\u06af\u0631"

    goto :goto_18

    :cond_1a
    const-string v1, "Display Over Other Apps"

    :goto_18
    move-object v2, v1

    if-eqz v0, :cond_1b

    .line 167
    const-string v1, "\u0628\u0631\u0627\u06cc \u062f\u06a9\u0645\u0647\u200c\u06cc \u0634\u0646\u0627\u0648\u0631 \u0648 \u0641\u0639\u0627\u0644\u200c\u0633\u0627\u0632\u06cc \u0627\u0632 \u0647\u0631 \u062c\u0627"

    goto :goto_19

    :cond_1b
    const-string v1, "For the floating button and anywhere activation"

    :goto_19
    move-object v3, v1

    if-eqz v0, :cond_1c

    .line 168
    const-string v0, "\u0628\u0631\u0627\u06cc \u0646\u0645\u0627\u06cc\u0634 \u0631\u0648\u06cc \u0628\u0631\u0646\u0627\u0645\u0647\u200c\u0647\u0627\u06cc \u062f\u06cc\u06af\u0631\u060c \u062f\u0631 \u0635\u0641\u062d\u0647\u200c\u0627\u06cc \u06a9\u0647 \u0628\u0627\u0632 \u0645\u06cc\u200c\u0634\u0648\u062f \u0627\u062c\u0627\u0632\u0647 \u0631\u0627 \u0631\u0648\u0634\u0646 \u06a9\u0646."

    goto :goto_1a

    .line 169
    :cond_1c
    const-string v0, "To display over other apps, turn on the permission in the screen that opens."

    :goto_1a
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda4;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda5;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda5;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 165
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 175
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_1d

    const-string v1, "\u0645\u0635\u0631\u0641 \u0628\u0627\u062a\u0631\u06cc \u0628\u062f\u0648\u0646 \u0645\u062d\u062f\u0648\u062f\u06cc\u062a"

    goto :goto_1b

    :cond_1d
    const-string v1, "Unrestricted Battery"

    :goto_1b
    move-object v2, v1

    if-eqz v0, :cond_1e

    .line 176
    const-string v1, "\u0628\u0631\u0627\u06cc \u06a9\u0627\u0631 \u062f\u0627\u0626\u0645\u06cc \u062f\u0631 \u067e\u0633\u200c\u0632\u0645\u06cc\u0646\u0647"

    goto :goto_1c

    :cond_1e
    const-string v1, "For always-on background work"

    :goto_1c
    move-object v3, v1

    if-eqz v0, :cond_1f

    .line 177
    const-string v0, "\u0628\u0631\u0627\u06cc \u0627\u06cc\u0646\u06a9\u0647 \u0647\u0645\u06cc\u0634\u0647 \u062f\u0631 \u067e\u0633\u200c\u0632\u0645\u06cc\u0646\u0647 \u0628\u06cc\u062f\u0627\u0631 \u0628\u0645\u0627\u0646\u0645\u060c \u0645\u062d\u062f\u0648\u062f\u06cc\u062a \u0628\u0627\u062a\u0631\u06cc \u0631\u0627 \u0628\u0631\u062f\u0627\u0631 \u0648 \u0627\u062c\u0627\u0632\u0647 \u0628\u062f\u0647."

    goto :goto_1d

    .line 178
    :cond_1f
    const-string v0, "So I stay awake in the background, remove the battery restriction and allow it."

    :goto_1d
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda6;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda7;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 174
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_23

    .line 183
    new-instance v8, Lcom/spark/PermissionsActivity$Step;

    .line 184
    iget-boolean v0, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    if-eqz v0, :cond_20

    const-string v1, "\u0622\u0644\u0627\u0631\u0645 \u062f\u0642\u06cc\u0642"

    goto :goto_1e

    :cond_20
    const-string v1, "Exact Alarms"

    :goto_1e
    move-object v2, v1

    if-eqz v0, :cond_21

    .line 185
    const-string v1, "\u0628\u0631\u0627\u06cc \u06cc\u0627\u062f\u0622\u0648\u0631\u0647\u0627\u06cc \u0633\u0631 \u0648\u0642\u062a"

    goto :goto_1f

    :cond_21
    const-string v1, "For on-time reminders"

    :goto_1f
    move-object v3, v1

    if-eqz v0, :cond_22

    .line 186
    const-string v0, "\u0628\u0631\u0627\u06cc \u06cc\u0627\u062f\u0622\u0648\u0631\u0647\u0627\u06cc \u0633\u0631\u0650\u0648\u0642\u062a\u060c \u0622\u0644\u0627\u0631\u0645 \u062f\u0642\u06cc\u0642 \u0631\u0627 \u0627\u062c\u0627\u0632\u0647 \u0628\u062f\u0647."

    goto :goto_20

    .line 187
    :cond_22
    const-string v0, "For on-time reminders, allow exact alarms."

    :goto_20
    move-object v4, v0

    new-instance v5, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda9;

    invoke-direct {v5, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda9;-><init>(Lcom/spark/PermissionsActivity;)V

    new-instance v6, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda10;

    invoke-direct {v6, p0}, Lcom/spark/PermissionsActivity$$ExternalSyntheticLambda10;-><init>(Lcom/spark/PermissionsActivity;)V

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/spark/PermissionsActivity$Step;-><init>(Lcom/spark/PermissionsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/spark/PermissionsActivity$Check;Ljava/lang/Runnable;)V

    .line 183
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_23
    return-object v7
.end method

.method private canDrawOverlays()Z
    .locals 1

    .line 438
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method private canScheduleExactAlarms()Z
    .locals 3

    .line 448
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    return v2

    .line 449
    :cond_0
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Lcom/spark/PermissionsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    if-eqz v0, :cond_1

    .line 450
    invoke-static {v0}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/AlarmManager;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method private dp(I)I
    .locals 1

    .line 454
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getResources()Landroid/content/res/Resources;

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

.method private hasPerm(Ljava/lang/String;)Z
    .locals 0

    .line 397
    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private installedFromPlay()Z
    .locals 2

    .line 376
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 377
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/pm/InstallSourceInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/spark/FileUtil$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/pm/InstallSourceInfo;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 379
    :cond_0
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 381
    :goto_0
    const-string v1, "com.android.vending"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method private isAccessibilityEnabled()Z
    .locals 4

    const/4 v0, 0x0

    .line 428
    :try_start_0
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "accessibility_enabled"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    return v0

    .line 430
    :cond_0
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "enabled_accessibility_services"

    invoke-static {v1, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 431
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1

    move v0, v2

    :catch_0
    :cond_1
    return v0
.end method

.method private isIgnoringBattery()Z
    .locals 2

    .line 443
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/spark/PermissionsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-eqz v0, :cond_0

    .line 444
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isNotificationListenerEnabled()Z
    .locals 2

    .line 422
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enabled_notification_listeners"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 423
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$addRow$16(Lcom/spark/PermissionsActivity$Step;Landroid/view/View;)V
    .locals 0

    .line 351
    :try_start_0
    iget-object p0, p0, Lcom/spark/PermissionsActivity$Step;->action:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private needsRestricted()Z
    .locals 3

    .line 386
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 387
    :cond_0
    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->installedFromPlay()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 388
    :cond_1
    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->isNotificationListenerEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->isAccessibilityEnabled()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    const/4 v2, 0x1

    :cond_3
    return v2
.end method

.method private openBatterySettings()V
    .locals 4

    const-string v0, "package:"

    .line 414
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 415
    invoke-virtual {p0, v1}, Lcom/spark/PermissionsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 417
    :catch_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->openSettings(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method private openSettings(Landroid/content/Intent;)V
    .locals 1

    .line 406
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/spark/PermissionsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 408
    :catch_0
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/spark/PermissionsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_0
    return-void
.end method

.method private requestRuntime([Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x238c

    .line 401
    :try_start_0
    invoke-static {p0, p1, v0}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private restrictedDone()Z
    .locals 3

    .line 392
    iget-object v0, p0, Lcom/spark/PermissionsActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "perm_restricted_done"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 393
    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->isNotificationListenerEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->isAccessibilityEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v2, 0x1

    :cond_1
    return v2
.end method

.method private safeCheck(Lcom/spark/PermissionsActivity$Step;)Z
    .locals 0

    .line 278
    :try_start_0
    iget-object p1, p1, Lcom/spark/PermissionsActivity$Step;->check:Lcom/spark/PermissionsActivity$Check;

    invoke-interface {p1}, Lcom/spark/PermissionsActivity$Check;->done()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method synthetic lambda$buildRows$15$com-spark-PermissionsActivity(Landroid/view/View;)V
    .locals 0

    .line 262
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->finish()V

    return-void
.end method

.method synthetic lambda$buildSteps$0$com-spark-PermissionsActivity()Z
    .locals 1

    .line 91
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->hasPerm(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$buildSteps$1$com-spark-PermissionsActivity()V
    .locals 1

    .line 92
    const-string v0, "android.permission.RECORD_AUDIO"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->requestRuntime([Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildSteps$10$com-spark-PermissionsActivity()V
    .locals 3

    .line 143
    iget-object v0, p0, Lcom/spark/PermissionsActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "perm_restricted_done"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 144
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 145
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 144
    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->openSettings(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$buildSteps$11$com-spark-PermissionsActivity()V
    .locals 2

    .line 155
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->openSettings(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$buildSteps$12$com-spark-PermissionsActivity()V
    .locals 2

    .line 163
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->openSettings(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$buildSteps$13$com-spark-PermissionsActivity()V
    .locals 3

    .line 171
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 172
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 171
    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->openSettings(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$buildSteps$14$com-spark-PermissionsActivity()V
    .locals 3

    .line 189
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 190
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 189
    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->openSettings(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$buildSteps$2$com-spark-PermissionsActivity()Z
    .locals 1

    .line 99
    const-string v0, "android.permission.READ_CONTACTS"

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->hasPerm(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$buildSteps$3$com-spark-PermissionsActivity()V
    .locals 1

    .line 100
    const-string v0, "android.permission.READ_CONTACTS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->requestRuntime([Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildSteps$4$com-spark-PermissionsActivity()Z
    .locals 1

    .line 107
    const-string v0, "android.permission.CALL_PHONE"

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->hasPerm(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "android.permission.READ_PHONE_STATE"

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->hasPerm(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$buildSteps$5$com-spark-PermissionsActivity()V
    .locals 4

    .line 108
    const-string v0, "android.permission.READ_CALL_LOG"

    const-string v1, "android.permission.ANSWER_PHONE_CALLS"

    const-string v2, "android.permission.CALL_PHONE"

    const-string v3, "android.permission.READ_PHONE_STATE"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->requestRuntime([Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildSteps$6$com-spark-PermissionsActivity()Z
    .locals 1

    .line 119
    const-string v0, "android.permission.SEND_SMS"

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->hasPerm(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "android.permission.RECEIVE_SMS"

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->hasPerm(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$buildSteps$7$com-spark-PermissionsActivity()V
    .locals 3

    .line 120
    const-string v0, "android.permission.RECEIVE_SMS"

    const-string v1, "android.permission.READ_SMS"

    const-string v2, "android.permission.SEND_SMS"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->requestRuntime([Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildSteps$8$com-spark-PermissionsActivity()Z
    .locals 1

    .line 131
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->hasPerm(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$buildSteps$9$com-spark-PermissionsActivity()V
    .locals 1

    .line 132
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/spark/PermissionsActivity;->requestRuntime([Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 50
    invoke-super {p0, p1}, Lcom/spark/BaseAssistantActivity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    const-string p1, "sh"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/spark/PermissionsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/spark/PermissionsActivity;->sh:Landroid/content/SharedPreferences;

    .line 52
    iget-object p1, p0, Lcom/spark/PermissionsActivity;->sh:Landroid/content/SharedPreferences;

    const-string v0, "s_language"

    const-string v1, "persian"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/spark/PermissionsActivity;->isPersian:Z

    .line 53
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, -0x1000000

    if-eqz p1, :cond_0

    .line 54
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 55
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 57
    :cond_0
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 58
    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    const/4 v1, 0x1

    .line 59
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 60
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    .line 61
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    .line 62
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 63
    invoke-direct {p0, v1}, Lcom/spark/PermissionsActivity;->dp(I)I

    move-result v1

    .line 64
    iget-object v2, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 65
    iget-object v1, p0, Lcom/spark/PermissionsActivity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 66
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 67
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 68
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    invoke-virtual {p0, v1}, Lcom/spark/PermissionsActivity;->setContentView(Landroid/view/View;)V

    .line 72
    invoke-static {p1}, Lcom/spark/ScrollHintHelper;->attach(Landroid/widget/ScrollView;)V

    .line 73
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->initAudioTrack()V

    .line 74
    invoke-virtual {p0}, Lcom/spark/PermissionsActivity;->initOkHttpAndSocket()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 459
    invoke-super {p0, p1, p2, p3}, Lcom/spark/BaseAssistantActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 460
    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->buildRows()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 79
    invoke-super {p0}, Lcom/spark/BaseAssistantActivity;->onResume()V

    .line 80
    invoke-direct {p0}, Lcom/spark/PermissionsActivity;->buildRows()V

    return-void
.end method
