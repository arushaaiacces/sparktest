.class public Lcom/spark/WelcomeActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "WelcomeActivity.java"


# instance fields
.field private backgroundMedia:Landroid/media/MediaPlayer;

.field private checkboxTerms:Landroid/widget/CheckBox;

.field private featuresContainer:Landroid/widget/FrameLayout;

.field private featuresTitle:Landroid/widget/TextView;

.field private final infiniteScrollFrameCallback:Landroid/view/Choreographer$FrameCallback;

.field private isAutoscrolling:Z

.field private layoutFeaturesA:Landroid/widget/LinearLayout;

.field private layoutFeaturesB:Landroid/widget/LinearLayout;

.field private layoutModelA:Landroid/widget/LinearLayout;

.field private layoutModelB:Landroid/widget/LinearLayout;

.field private layoutModelC:Landroid/widget/LinearLayout;

.field private layoutModelD:Landroid/widget/LinearLayout;

.field private linear4:Landroid/widget/LinearLayout;

.field private linearTerms:Landroid/widget/LinearLayout;

.field private final mainHandler:Landroid/os/Handler;

.field private rootContainer:Landroid/view/ViewGroup;

.field private scrollOffset:F

.field private sh:Landroid/content/SharedPreferences;

.field private slide:Ljava/lang/String;

.field private switchAutoAlert:Landroid/widget/Switch;

.field private switchBubble:Landroid/widget/Switch;

.field private switchCalls:Landroid/widget/Switch;

.field private switchCharger:Landroid/widget/Switch;

.field private switchNotif:Landroid/widget/Switch;

.field private switchSms:Landroid/widget/Switch;

.field private termsBody:Landroid/widget/TextView;

.field private termsTitle:Landroid/widget/TextView;

.field private textModelA:Landroid/widget/TextView;

.field private textModelB:Landroid/widget/TextView;

.field private textModelC:Landroid/widget/TextView;

.field private textModelD:Landroid/widget/TextView;

.field private text_stt_google:Landroid/widget/TextView;

.field private text_stt_vosk:Landroid/widget/TextView;

.field private text_voice_all:Landroid/widget/TextView;

.field private text_voice_owner:Landroid/widget/TextView;

.field private text_voice_reenroll:Landroid/widget/TextView;

.field private textview1:Landroid/widget/TextView;

.field private textview11:Landroid/widget/TextView;

.field private textview12:Landroid/widget/TextView;

.field private textview13:Landroid/widget/TextView;

.field private textview17:Landroid/widget/TextView;

.field private textview18:Landroid/widget/TextView;

.field private textview19:Landroid/widget/TextView;

.field private textview2:Landroid/widget/TextView;

.field private textview20:Landroid/widget/TextView;

.field private textview21:Landroid/widget/TextView;

.field private textview22:Landroid/widget/TextView;

.field private textview23:Landroid/widget/TextView;

.field private textview3:Landroid/widget/TextView;

.field private textview5:Landroid/widget/TextView;

.field private textview6:Landroid/widget/TextView;

.field private textview7:Landroid/widget/TextView;

.field private textview_model_title:Landroid/widget/TextView;

.field private textview_stt_title:Landroid/widget/TextView;

.field private textview_voice_title:Landroid/widget/TextView;

.field private totalPanelHeight:F

.field private videoMain:Landroid/view/TextureView;

.field private videoModelA:Landroid/view/TextureView;

.field private videoModelB:Landroid/view/TextureView;

.field private videoModelC:Landroid/view/TextureView;

.field private videoModelD:Landroid/view/TextureView;

.field private final videoPlayers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/media/MediaPlayer;",
            ">;"
        }
    .end annotation
.end field

.field private viewFadeBottom:Landroid/view/View;

.field private viewFadeTop:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 36
    const-string v0, "1"

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/spark/WelcomeActivity;->isAutoscrolling:Z

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lcom/spark/WelcomeActivity;->scrollOffset:F

    .line 55
    iput v0, p0, Lcom/spark/WelcomeActivity;->totalPanelHeight:F

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->videoPlayers:Ljava/util/List;

    .line 70
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->mainHandler:Landroid/os/Handler;

    .line 277
    new-instance v0, Lcom/spark/WelcomeActivity$1;

    invoke-direct {v0, p0}, Lcom/spark/WelcomeActivity$1;-><init>(Lcom/spark/WelcomeActivity;)V

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->infiniteScrollFrameCallback:Landroid/view/Choreographer$FrameCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/spark/WelcomeActivity;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/spark/WelcomeActivity;->isAutoscrolling:Z

    return p0
.end method

.method static synthetic access$100(Lcom/spark/WelcomeActivity;)F
    .locals 0

    .line 34
    iget p0, p0, Lcom/spark/WelcomeActivity;->totalPanelHeight:F

    return p0
.end method

.method static synthetic access$200(Lcom/spark/WelcomeActivity;)F
    .locals 0

    .line 34
    iget p0, p0, Lcom/spark/WelcomeActivity;->scrollOffset:F

    return p0
.end method

.method static synthetic access$216(Lcom/spark/WelcomeActivity;F)F
    .locals 1

    .line 34
    iget v0, p0, Lcom/spark/WelcomeActivity;->scrollOffset:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/spark/WelcomeActivity;->scrollOffset:F

    return v0
.end method

.method static synthetic access$224(Lcom/spark/WelcomeActivity;F)F
    .locals 1

    .line 34
    iget v0, p0, Lcom/spark/WelcomeActivity;->scrollOffset:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/spark/WelcomeActivity;->scrollOffset:F

    return v0
.end method

.method static synthetic access$300(Lcom/spark/WelcomeActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesA:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$400(Lcom/spark/WelcomeActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesB:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500(Lcom/spark/WelcomeActivity;)Ljava/util/List;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/spark/WelcomeActivity;->videoPlayers:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lcom/spark/WelcomeActivity;Landroid/view/TextureView;II)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Lcom/spark/WelcomeActivity;->adjustTextureViewAspectRatio(Landroid/view/TextureView;II)V

    return-void
.end method

.method private adjustTextureViewAspectRatio(Landroid/view/TextureView;II)V
    .locals 4

    .line 516
    invoke-virtual {p1}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    .line 517
    invoke-virtual {p1}, Landroid/view/TextureView;->getHeight()I

    move-result v1

    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    if-eqz p2, :cond_2

    if-nez p3, :cond_0

    goto :goto_1

    :cond_0
    int-to-float v0, v0

    int-to-float v1, v1

    div-float v2, v0, v1

    int-to-float p2, p2

    int-to-float p3, p3

    div-float/2addr p2, p3

    cmpl-float p3, v2, p2

    const/high16 v3, 0x3f800000    # 1.0f

    if-lez p3, :cond_1

    div-float/2addr p2, v2

    move v2, v3

    move v3, p2

    goto :goto_0

    :cond_1
    div-float/2addr v2, p2

    .line 532
    :goto_0
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr v0, p3

    div-float/2addr v1, p3

    .line 533
    invoke-virtual {p2, v3, v2, v0, v1}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 534
    invoke-virtual {p1, p2}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private animateTransition()V
    .locals 3

    .line 664
    new-instance v0, Landroid/transition/AutoTransition;

    invoke-direct {v0}, Landroid/transition/AutoTransition;-><init>()V

    const-wide/16 v1, 0x12c

    .line 665
    invoke-virtual {v0, v1, v2}, Landroid/transition/AutoTransition;->setDuration(J)Landroid/transition/TransitionSet;

    .line 666
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->rootContainer:Landroid/view/ViewGroup;

    invoke-static {v1, v0}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    return-void
.end method

.method private applyFeatureTexts(Z)V
    .locals 2

    .line 785
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->featuresTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const-string v1, "\u0642\u0627\u0628\u0644\u06cc\u062a\u200c\u0647\u0627 (\u0631\u0648\u0634\u0646/\u062e\u0627\u0645\u0648\u0634)"

    goto :goto_0

    :cond_0
    const-string v1, "Features (On/Off)"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 786
    :cond_1
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchCalls:Landroid/widget/Switch;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    const-string v1, "\u0645\u062f\u06cc\u0631\u06cc\u062a \u062a\u0645\u0627\u0633\u200c\u0647\u0627\u06cc \u0648\u0631\u0648\u062f\u06cc"

    goto :goto_1

    :cond_2
    const-string v1, "Handle incoming calls"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 787
    :cond_3
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchSms:Landroid/widget/Switch;

    if-eqz v0, :cond_5

    if-eqz p1, :cond_4

    const-string v1, "\u062e\u0648\u0627\u0646\u062f\u0646 \u067e\u06cc\u0627\u0645\u06a9\u200c\u0647\u0627\u06cc \u062f\u0631\u06cc\u0627\u0641\u062a\u06cc"

    goto :goto_2

    :cond_4
    const-string v1, "Read incoming SMS"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 788
    :cond_5
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchNotif:Landroid/widget/Switch;

    if-eqz v0, :cond_7

    if-eqz p1, :cond_6

    const-string v1, "\u062e\u0648\u0627\u0646\u062f\u0646 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627"

    goto :goto_3

    :cond_6
    const-string v1, "Read notifications"

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 789
    :cond_7
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchCharger:Landroid/widget/Switch;

    if-eqz v0, :cond_9

    if-eqz p1, :cond_8

    const-string v1, "\u0627\u0639\u0644\u0627\u0645 \u0627\u062a\u0635\u0627\u0644 \u0634\u0627\u0631\u0698\u0631"

    goto :goto_4

    :cond_8
    const-string v1, "Charger announcements"

    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 790
    :cond_9
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchBubble:Landroid/widget/Switch;

    if-eqz v0, :cond_b

    if-eqz p1, :cond_a

    const-string v1, "\u062f\u06a9\u0645\u0647\u200c\u06cc \u0634\u0646\u0627\u0648\u0631"

    goto :goto_5

    :cond_a
    const-string v1, "Floating button"

    :goto_5
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 791
    :cond_b
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchAutoAlert:Landroid/widget/Switch;

    if-eqz v0, :cond_d

    if-eqz p1, :cond_c

    const-string p1, "\u0628\u0627\u0632 \u0634\u062f\u0646 \u062e\u0648\u062f\u06a9\u0627\u0631 \u0628\u0631\u0627\u06cc \u067e\u06cc\u0627\u0645\u200c\u0647\u0627\u06cc \u062c\u062f\u06cc\u062f"

    goto :goto_6

    :cond_c
    const-string p1, "Pop up for new messages"

    :goto_6
    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    :cond_d
    return-void
.end method

.method private applyPersianTextsIfNeeded()V
    .locals 6

    .line 706
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "s_language"

    const-string v2, "persian"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 707
    const-string v1, "4"

    const-string v2, "5"

    const-string v3, "1"

    if-eqz v0, :cond_a

    .line 708
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 709
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview1:Landroid/widget/TextView;

    const-string v3, "\u0628\u0647 \u0627\u0633\u067e\u0627\u0631\u06a9 \u062e\u0648\u0634 \u0622\u0645\u062f\u06cc\u062f"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 710
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview2:Landroid/widget/TextView;

    const-string v3, "\u0628\u0647 \u0627\u0633\u067e\u0627\u0631\u06a9 \u062e\u0648\u0634 \u0622\u0645\u062f\u06cc\u062f\u060c \u062f\u0633\u062a\u06cc\u0627\u0631 \u0635\u0648\u062a\u06cc \u0642\u062f\u0631\u062a\u0645\u0646\u062f\u06cc \u06a9\u0647 \u0628\u0631\u0627\u06cc \u0633\u0627\u062f\u0647\u200c\u0633\u0627\u0632\u06cc \u0632\u0646\u062f\u06af\u06cc \u0634\u0645\u0627 \u0637\u0631\u0627\u062d\u06cc \u0634\u062f\u0647 \u0627\u0633\u062a. \u0628\u0627 \u0627\u0633\u067e\u0627\u0631\u06a9\u060c \u0641\u0642\u0637 \u0635\u062d\u0628\u062a \u06a9\u0646\u06cc\u062f \u0648 \u0627\u0648 \u0628\u0642\u06cc\u0647 \u06a9\u0627\u0631\u0647\u0627 \u0631\u0627 \u0627\u0646\u062c\u0627\u0645 \u0645\u06cc\u200c\u062f\u0647\u062f."

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 712
    :cond_0
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview7:Landroid/widget/TextView;

    const-string v3, "\u0632\u0628\u0627\u0646 \u0646\u0631\u0645\u200c\u0627\u0641\u0632\u0627\u0631 \u0631\u0627 \u0627\u0646\u062a\u062e\u0627\u0628 \u06a9\u0646\u06cc\u062f"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 713
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview_stt_title:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v3, "\u0645\u0648\u062a\u0648\u0631 \u062a\u0634\u062e\u06cc\u0635 \u06af\u0641\u062a\u0627\u0631 \u0631\u0627 \u0627\u0646\u062a\u062e\u0627\u0628 \u06a9\u0646\u06cc\u062f"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 714
    :cond_1
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_stt_vosk:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const-string v3, "\u0648\u0633\u06a9 (\u0622\u0641\u0644\u0627\u06cc\u0646)"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 715
    :cond_2
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_stt_google:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const-string v3, "\u06af\u0648\u06af\u0644 (\u0622\u0646\u0644\u0627\u06cc\u0646)"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 716
    :cond_3
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview_voice_title:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    const-string v3, "\u0641\u0642\u0637 \u0628\u0627 \u0635\u062f\u0627\u06cc \u0645\u0646 \u0628\u06cc\u062f\u0627\u0631 \u0634\u0648"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 717
    :cond_4
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_owner:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    const-string v3, "\u0635\u062f\u0627\u06cc \u0645\u0646"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 718
    :cond_5
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_all:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    const-string v3, "\u0647\u0645\u0647"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 719
    :cond_6
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_reenroll:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    const-string v3, "\u0636\u0628\u0637 \u062f\u0648\u0628\u0627\u0631\u0647\u200c\u06cc \u0635\u062f\u0627\u06cc \u0645\u0646"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 720
    :cond_7
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview5:Landroid/widget/TextView;

    const-string v3, "\u0627\u0646\u06af\u0644\u06cc\u0633\u06cc"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 721
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview6:Landroid/widget/TextView;

    const-string v4, "\u0641\u0627\u0631\u0633\u06cc"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 722
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview11:Landroid/widget/TextView;

    const-string v5, "\u0632\u0628\u0627\u0646 \u06af\u0641\u062a\u06af\u0648 \u0631\u0627 \u0627\u0646\u062a\u062e\u0627\u0628 \u06a9\u0646\u06cc\u062f"

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 723
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview12:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 724
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview13:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 725
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview_model_title:Landroid/widget/TextView;

    const-string v3, "\u0645\u062f\u0644 \u062e\u0648\u062f \u0631\u0627 \u0627\u0646\u062a\u062e\u0627\u0628 \u06a9\u0646\u06cc\u062f"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 726
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelA:Landroid/widget/TextView;

    const-string v3, "\u0644\u0648\u0645\u0627"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 727
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelB:Landroid/widget/TextView;

    const-string v3, "\u0641\u0644\u0648\u06a9\u0633\u0627"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 728
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelC:Landroid/widget/TextView;

    const-string v3, "\u0633\u0648\u0644\u0627"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 729
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelD:Landroid/widget/TextView;

    const-string v3, "\u0627\u06cc\u0631\u0627"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 730
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview17:Landroid/widget/TextView;

    const-string v3, "\u0633\u0628\u06a9 \u06af\u0641\u062a\u06af\u0648 \u0631\u0627 \u0627\u0646\u062a\u062e\u0627\u0628 \u06a9\u0646\u06cc\u062f"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 731
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview18:Landroid/widget/TextView;

    const-string v3, "\u06a9\u0648\u062f\u0627"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 732
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview19:Landroid/widget/TextView;

    const-string v3, "\u0646\u06a9\u0633\u0627"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 733
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview23:Landroid/widget/TextView;

    const-string v3, "\u0648\u0644\u0648\u0631\u0627"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 734
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview20:Landroid/widget/TextView;

    const-string v3, "\u0627\u0633\u062a\u0631\u0627\u062a\u0627"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 735
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview21:Landroid/widget/TextView;

    const-string v3, "\u0627\u0648\u0631\u06cc\u0644"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 736
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview22:Landroid/widget/TextView;

    const-string v3, "\u0632\u0627\u06cc\u0631\u0627"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 737
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 738
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview3:Landroid/widget/TextView;

    const-string v1, "\u067e\u0630\u06cc\u0631\u0634 \u0648 \u0627\u062f\u0627\u0645\u0647"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 740
    :cond_8
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview3:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v1, "\u0634\u0631\u0648\u0639 \u06a9\u0646\u06cc\u062f"

    goto :goto_0

    :cond_9
    const-string v1, "\u0628\u0639\u062f\u06cc"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    const/4 v0, 0x1

    .line 742
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->applyTermsTexts(Z)V

    .line 743
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->applyFeatureTexts(Z)V

    goto/16 :goto_4

    .line 745
    :cond_a
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 746
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview1:Landroid/widget/TextView;

    const-string v3, "Welcome to Spark"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 747
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview2:Landroid/widget/TextView;

    const-string v3, "Welcome to Spark, the powerful voice assistant designed to simplify your life. With Spark, just speak, and it will handle the rest."

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 749
    :cond_b
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview7:Landroid/widget/TextView;

    const-string v3, "Choose the software language"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 750
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview_stt_title:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    const-string v3, "Choose voice recognition engine"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 751
    :cond_c
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_stt_vosk:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    const-string v3, "Vosk (Offline)"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 752
    :cond_d
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_stt_google:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    const-string v3, "Google (Online)"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 753
    :cond_e
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview_voice_title:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    const-string v3, "Wake only to my voice"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 754
    :cond_f
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_owner:Landroid/widget/TextView;

    if-eqz v0, :cond_10

    const-string v3, "My voice"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 755
    :cond_10
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_all:Landroid/widget/TextView;

    if-eqz v0, :cond_11

    const-string v3, "Everyone"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 756
    :cond_11
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_reenroll:Landroid/widget/TextView;

    if-eqz v0, :cond_12

    const-string v3, "Re-record my voice"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 757
    :cond_12
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview5:Landroid/widget/TextView;

    const-string v3, "English"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 758
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview6:Landroid/widget/TextView;

    const-string v4, "Persian"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 759
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview11:Landroid/widget/TextView;

    const-string v5, "Choose the conversation language"

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 760
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview12:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 761
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview13:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 762
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview_model_title:Landroid/widget/TextView;

    const-string v3, "Choose Your Model"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 763
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelA:Landroid/widget/TextView;

    const-string v3, "Luma"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 764
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelB:Landroid/widget/TextView;

    const-string v3, "Fluxa"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 765
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelC:Landroid/widget/TextView;

    const-string v3, "Sola"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 766
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelD:Landroid/widget/TextView;

    const-string v3, "Aera"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 767
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview17:Landroid/widget/TextView;

    const-string v3, "Choose Your Conversation Style"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 768
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview18:Landroid/widget/TextView;

    const-string v3, "Coda"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 769
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview19:Landroid/widget/TextView;

    const-string v3, "Nexa"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 770
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview23:Landroid/widget/TextView;

    const-string v3, "Velora"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 771
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview20:Landroid/widget/TextView;

    const-string v3, "Strata"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 772
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview21:Landroid/widget/TextView;

    const-string v3, "Oriel"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 773
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview22:Landroid/widget/TextView;

    const-string v3, "Zyra"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 774
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 775
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview3:Landroid/widget/TextView;

    const-string v1, "Accept & Continue"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 777
    :cond_13
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview3:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "Get Started"

    goto :goto_2

    :cond_14
    const-string v1, "Next"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3
    const/4 v0, 0x0

    .line 779
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->applyTermsTexts(Z)V

    .line 780
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->applyFeatureTexts(Z)V

    :goto_4
    return-void
.end method

.method private applyTermsTexts(Z)V
    .locals 2

    .line 795
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->termsTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/spark/WelcomeActivity;->termsBody:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/spark/WelcomeActivity;->checkboxTerms:Landroid/widget/CheckBox;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 797
    const-string p1, "\u0642\u0648\u0627\u0646\u06cc\u0646\u060c \u0645\u0642\u0631\u0631\u0627\u062a \u0648 \u062d\u0631\u06cc\u0645 \u062e\u0635\u0648\u0635\u06cc"

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 798
    iget-object p1, p0, Lcom/spark/WelcomeActivity;->checkboxTerms:Landroid/widget/CheckBox;

    const-string v0, "\u0642\u0648\u0627\u0646\u06cc\u0646 \u0648 \u0645\u0642\u0631\u0631\u0627\u062a \u0648 \u0633\u06cc\u0627\u0633\u062a \u062d\u0631\u06cc\u0645 \u062e\u0635\u0648\u0635\u06cc \u0631\u0627 \u062e\u0648\u0627\u0646\u062f\u0647\u200c\u0627\u0645 \u0648 \u0645\u06cc\u200c\u067e\u0630\u06cc\u0631\u0645"

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 799
    iget-object p1, p0, Lcom/spark/WelcomeActivity;->termsBody:Landroid/widget/TextView;

    const-string v0, "\u0628\u0627 \u0627\u0633\u062a\u0641\u0627\u062f\u0647 \u0627\u0632 \u0627\u0633\u067e\u0627\u0631\u06a9\u060c \u0634\u0645\u0627 \u0645\u06cc\u200c\u067e\u0630\u06cc\u0631\u06cc\u062f \u06a9\u0647 \u0627\u06cc\u0646 \u0628\u0631\u0646\u0627\u0645\u0647 \u0628\u0631\u0627\u06cc \u0627\u0631\u0627\u0626\u0647\u200c\u06cc \u062e\u062f\u0645\u0627\u062a \u062f\u0633\u062a\u06cc\u0627\u0631 \u0635\u0648\u062a\u06cc \u0628\u0647 \u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u0647\u0627\u06cc \u0632\u06cc\u0631 \u0646\u06cc\u0627\u0632 \u062f\u0627\u0631\u062f \u0648 \u0628\u0627 \u0641\u0639\u0627\u0644\u200c\u0633\u0627\u0632\u06cc \u0622\u0646\u200c\u0647\u0627 \u0645\u0648\u0627\u0641\u0642\u062a \u0645\u06cc\u200c\u06a9\u0646\u06cc\u062f:\n\n\u2022 \u0645\u06cc\u06a9\u0631\u0648\u0641\u0648\u0646: \u0628\u0631\u0627\u06cc \u0634\u0646\u06cc\u062f\u0646 \u0641\u0631\u0645\u0627\u0646\u200c\u0647\u0627\u06cc \u0635\u0648\u062a\u06cc \u0648 \u062a\u0634\u062e\u06cc\u0635 \u06a9\u0644\u0645\u0647\u200c\u06cc \u00ab\u0647\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9\u00bb\u060c \u0627\u0632 \u062c\u0645\u0644\u0647 \u062f\u0631 \u067e\u0633\u200c\u0632\u0645\u06cc\u0646\u0647.\n\u2022 \u0645\u062e\u0627\u0637\u0628\u06cc\u0646: \u0628\u0631\u0627\u06cc \u0628\u0631\u0642\u0631\u0627\u0631\u06cc \u062a\u0645\u0627\u0633 \u06cc\u0627 \u0627\u0631\u0633\u0627\u0644 \u067e\u06cc\u0627\u0645 \u0628\u0627 \u0646\u0627\u0645 \u0627\u0641\u0631\u0627\u062f.\n\u2022 \u062a\u0644\u0641\u0646 \u0648 \u06af\u0632\u0627\u0631\u0634 \u062a\u0645\u0627\u0633: \u0628\u0631\u0627\u06cc \u062a\u0634\u062e\u06cc\u0635\u060c \u067e\u0627\u0633\u062e \u06cc\u0627 \u0631\u062f \u062a\u0645\u0627\u0633\u200c\u0647\u0627\u06cc \u0648\u0631\u0648\u062f\u06cc \u0628\u0627 \u062f\u0633\u062a\u0648\u0631 \u0635\u0648\u062a\u06cc.\n\u2022 \u067e\u06cc\u0627\u0645\u06a9 (\u0627\u0631\u0633\u0627\u0644/\u062f\u0631\u06cc\u0627\u0641\u062a/\u062e\u0648\u0627\u0646\u062f\u0646): \u0628\u0631\u0627\u06cc \u0627\u0631\u0633\u0627\u0644\u060c \u062e\u0648\u0627\u0646\u062f\u0646 \u0648 \u067e\u0627\u0633\u062e \u0635\u0648\u062a\u06cc \u0628\u0647 \u067e\u06cc\u0627\u0645\u06a9\u200c\u0647\u0627.\n\u2022 \u062f\u0633\u062a\u0631\u0633\u06cc \u0628\u0647 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627: \u0628\u0631\u0627\u06cc \u062e\u0648\u0627\u0646\u062f\u0646 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627\u06cc \u062f\u0631\u06cc\u0627\u0641\u062a\u06cc \u062f\u0631 \u0635\u0648\u0631\u062a \u062f\u0631\u062e\u0648\u0627\u0633\u062a \u0634\u0645\u0627.\n\u2022 \u0633\u0631\u0648\u06cc\u0633 \u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u067e\u0630\u06cc\u0631\u06cc (Accessibility): \u0641\u0642\u0637 \u0628\u0631\u0627\u06cc \u0627\u062c\u0631\u0627\u06cc \u062e\u0648\u062f\u06a9\u0627\u0631 \u06a9\u0627\u0631\u0647\u0627\u06cc\u06cc \u06a9\u0647 \u062e\u0648\u062f\u062a\u0627\u0646 \u062f\u0631\u062e\u0648\u0627\u0633\u062a \u0645\u06cc\u200c\u06a9\u0646\u06cc\u062f (\u0645\u062b\u0644 \u0628\u0627\u0632 \u06a9\u0631\u062f\u0646 \u0627\u067e \u0648 \u062a\u0627\u06cc\u067e).\n\u2022 \u0646\u0645\u0627\u06cc\u0634 \u0631\u0648\u06cc \u0628\u0631\u0646\u0627\u0645\u0647\u200c\u0647\u0627\u06cc \u062f\u06cc\u06af\u0631 \u0648 \u0627\u062c\u0631\u0627\u06cc \u067e\u0633\u200c\u0632\u0645\u06cc\u0646\u0647: \u0628\u0631\u0627\u06cc \u062f\u06a9\u0645\u0647\u200c\u06cc \u0634\u0646\u0627\u0648\u0631 \u0648 \u0641\u0639\u0627\u0644 \u0628\u0648\u062f\u0646 \u062f\u0633\u062a\u06cc\u0627\u0631 \u0627\u0632 \u0647\u0631 \u0635\u0641\u062d\u0647.\n\n\u062f\u0627\u062f\u0647\u200c\u0647\u0627\u06cc \u0635\u0648\u062a\u06cc \u0648 \u0645\u062a\u0646\u06cc \u0644\u0627\u0632\u0645 \u0628\u0631\u0627\u06cc \u067e\u0627\u0633\u062e\u200c\u06af\u0648\u06cc\u06cc \u0628\u0647 \u0633\u0631\u0648\u0631\u0647\u0627\u06cc \u0633\u0631\u0648\u06cc\u0633 \u0627\u0631\u0633\u0627\u0644 \u0648 \u067e\u0631\u062f\u0627\u0632\u0634 \u0645\u06cc\u200c\u0634\u0648\u0646\u062f. \u0627\u0637\u0644\u0627\u0639\u0627\u062a \u0634\u0645\u0627 \u0641\u0642\u0637 \u0628\u0631\u0627\u06cc \u0627\u0631\u0627\u0626\u0647\u200c\u06cc \u0647\u0645\u06cc\u0646 \u062e\u062f\u0645\u0627\u062a \u0627\u0633\u062a\u0641\u0627\u062f\u0647 \u0645\u06cc\u200c\u0634\u0648\u062f \u0648 \u0628\u062f\u0648\u0646 \u0631\u0636\u0627\u06cc\u062a \u0634\u0645\u0627 \u062f\u0631 \u0627\u062e\u062a\u06cc\u0627\u0631 \u0627\u0634\u062e\u0627\u0635 \u062b\u0627\u0644\u062b \u0642\u0631\u0627\u0631 \u0646\u0645\u06cc\u200c\u06af\u06cc\u0631\u062f. \u0627\u0633\u062a\u0641\u0627\u062f\u0647 \u0627\u0632 \u062f\u0633\u062a\u06cc\u0627\u0631 \u0648 \u0647\u0645\u0647\u200c\u06cc \u062f\u0633\u062a\u0631\u0633\u06cc\u200c\u0647\u0627 \u06a9\u0627\u0645\u0644\u0627\u064b \u0627\u062e\u062a\u06cc\u0627\u0631\u06cc \u0627\u0633\u062a \u0648 \u0645\u06cc\u200c\u062a\u0648\u0627\u0646\u06cc\u062f \u0647\u0631 \u0632\u0645\u0627\u0646 \u0622\u0646\u200c\u0647\u0627 \u0631\u0627 \u0627\u0632 \u062a\u0646\u0638\u06cc\u0645\u0627\u062a \u06af\u0648\u0634\u06cc \u063a\u06cc\u0631\u0641\u0639\u0627\u0644 \u06a9\u0646\u06cc\u062f. \u0645\u0633\u0626\u0648\u0644\u06cc\u062a \u0627\u0633\u062a\u0641\u0627\u062f\u0647 \u0627\u0632 \u0642\u0627\u0628\u0644\u06cc\u062a\u200c\u0647\u0627\u06cc\u06cc \u0645\u0627\u0646\u0646\u062f \u062a\u0645\u0627\u0633\u060c \u067e\u06cc\u0627\u0645\u06a9 \u0648 \u0627\u062c\u0631\u0627\u06cc \u062e\u0648\u062f\u06a9\u0627\u0631 \u0628\u0631 \u0639\u0647\u062f\u0647\u200c\u06cc \u06a9\u0627\u0631\u0628\u0631 \u0627\u0633\u062a."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 813
    :cond_1
    const-string p1, "Terms, Conditions & Privacy"

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 814
    iget-object p1, p0, Lcom/spark/WelcomeActivity;->checkboxTerms:Landroid/widget/CheckBox;

    const-string v0, "I have read and accept the Terms and the Privacy Policy"

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 815
    iget-object p1, p0, Lcom/spark/WelcomeActivity;->termsBody:Landroid/widget/TextView;

    const-string v0, "By using Spark, you acknowledge and agree that the app requires the following permissions to provide its voice assistant features, and you consent to enabling them:\n\n\u2022 Microphone: to hear your voice commands and detect the \u201cHey Spark\u201d wake word, including in the background.\n\u2022 Contacts: to call or message people by name.\n\u2022 Phone & Call Log: to detect, answer, or reject incoming calls by voice.\n\u2022 SMS (send/receive/read): to send, read, and voice-reply to text messages.\n\u2022 Notification access: to read incoming notifications when you ask.\n\u2022 Accessibility service: only to automate tasks you explicitly request (opening apps, typing).\n\u2022 Display over other apps & background execution: for the floating button and anywhere activation.\n\nVoice and text data needed to answer you are sent to and processed by the service servers. Your information is used only to provide these features and is not shared with third parties without your consent. Using the assistant and all permissions is entirely optional, and you can disable them anytime from your device settings. You are responsible for your use of features such as calling, messaging, and automation."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private bindLooperVideoToTextureView(Landroid/view/TextureView;Ljava/io/File;)V
    .locals 1

    if-eqz p2, :cond_1

    .line 479
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 481
    :cond_0
    new-instance v0, Lcom/spark/WelcomeActivity$2;

    invoke-direct {v0, p0, p2, p1}, Lcom/spark/WelcomeActivity$2;-><init>(Lcom/spark/WelcomeActivity;Ljava/io/File;Landroid/view/TextureView;)V

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private createFeatureTextView(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 4

    .line 263
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 264
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 266
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x333334

    .line 268
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    .line 269
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, 0x7

    const/4 v1, 0x0

    .line 270
    invoke-virtual {v0, v1, p1, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 271
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 p1, 0x0

    .line 272
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    if-eqz p2, :cond_0

    const/4 p1, 0x5

    goto :goto_0

    :cond_0
    const/4 p1, 0x3

    .line 273
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method private finishOnboarding()V
    .locals 3

    .line 630
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "login"

    const-string v2, "true"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 631
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->releaseAudio()V

    .line 632
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/spark/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 633
    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 634
    invoke-virtual {p0}, Lcom/spark/WelcomeActivity;->finish()V

    return-void
.end method

.method private getCachedAssetFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 538
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/spark/WelcomeActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 539
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p2, v1, v3

    if-lez p2, :cond_0

    return-object v0

    .line 544
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/spark/WelcomeActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 546
    :catch_0
    :try_start_1
    invoke-virtual {p0}, Lcom/spark/WelcomeActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string v1, "sc/"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 549
    :goto_0
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/16 v1, 0x2000

    .line 550
    :try_start_2
    new-array v1, v1, [B

    .line 552
    :goto_1
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    .line 553
    invoke-virtual {p2, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 555
    :cond_1
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 556
    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 557
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    return-object v0

    :catchall_0
    move-exception p1

    .line 549
    :try_start_4
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    :try_start_5
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private getCapabilitiesList(Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 180
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_0

    .line 182
    const-string p1, "\u2022 \u0627\u062c\u0631\u0627\u06cc \u062e\u0648\u062f\u06a9\u0627\u0631 \u06a9\u0627\u0631\u0647\u0627 \u062f\u0631 \u0627\u067e\u200c\u0647\u0627 (\u062a\u0644\u06af\u0631\u0627\u0645\u060c \u0648\u0627\u062a\u0633\u0627\u067e\u060c \u0627\u06cc\u0646\u0633\u062a\u0627\u06af\u0631\u0627\u0645 \u0648\u2026)"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    const-string p1, "\u2022 \u0628\u0631\u0642\u0631\u0627\u0631\u06cc \u062a\u0645\u0627\u0633 \u0648 \u067e\u0627\u0633\u062e \u06cc\u0627 \u0631\u062f \u0635\u0648\u062a\u06cc \u062a\u0645\u0627\u0633\u200c\u0647\u0627\u06cc \u0648\u0631\u0648\u062f\u06cc"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    const-string p1, "\u2022 \u0627\u0631\u0633\u0627\u0644\u060c \u062e\u0648\u0627\u0646\u062f\u0646 \u0648 \u067e\u0627\u0633\u062e \u0635\u0648\u062a\u06cc \u0628\u0647 \u067e\u06cc\u0627\u0645\u06a9\u200c\u0647\u0627"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 185
    const-string p1, "\u2022 \u0627\u0639\u0644\u0627\u0645 \u0648 \u062e\u0648\u0627\u0646\u062f\u0646 \u0627\u0639\u0644\u0627\u0646\u200c\u0647\u0627\u06cc \u0647\u0645\u0647\u200c\u06cc \u0628\u0631\u0646\u0627\u0645\u0647\u200c\u0647\u0627"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    const-string p1, "\u2022 \u0628\u0627\u0632 \u06a9\u0631\u062f\u0646 \u0633\u0631\u06cc\u0639 \u0647\u0631 \u0628\u0631\u0646\u0627\u0645\u0647 \u0648 \u0628\u0627\u0632\u06cc \u0646\u0635\u0628\u200c\u0634\u062f\u0647"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    const-string p1, "\u2022 \u067e\u062e\u0634 \u0622\u0646\u0644\u0627\u06cc\u0646 \u0645\u0648\u0633\u06cc\u0642\u06cc \u0627\u0632 \u0633\u0627\u0646\u062f\u06a9\u0644\u0627\u062f \u0628\u0627 \u067e\u0644\u06cc\u0631 \u0627\u062e\u062a\u0635\u0627\u0635\u06cc"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 188
    const-string p1, "\u2022 \u0622\u0628\u200c\u0648\u0647\u0648\u0627\u06cc \u0632\u0646\u062f\u0647 \u0648 \u067e\u06cc\u0634\u200c\u0628\u06cc\u0646\u06cc \u0631\u0648\u0632\u0647\u0627\u06cc \u0622\u06cc\u0646\u062f\u0647"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    const-string p1, "\u2022 \u0646\u0631\u062e \u0644\u062d\u0638\u0647\u200c\u0627\u06cc \u062f\u0644\u0627\u0631\u060c \u06cc\u0648\u0631\u0648\u060c \u0637\u0644\u0627\u060c \u0633\u06a9\u0647 \u0648 \u0631\u0645\u0632\u0627\u0631\u0632\u0647\u0627"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    const-string p1, "\u2022 \u062c\u0633\u062a\u062c\u0648\u06cc \u0647\u0648\u0634\u0645\u0646\u062f \u062f\u0631 \u06af\u0648\u06af\u0644 \u0648 \u067e\u0627\u0633\u062e \u0628\u0647 \u0633\u0648\u0627\u0644\u200c\u0647\u0627"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    const-string p1, "\u2022 \u062a\u0646\u0638\u06cc\u0645 \u0622\u0644\u0627\u0631\u0645 \u0648 \u062a\u0627\u06cc\u0645\u0631 \u0645\u0639\u06a9\u0648\u0633 \u0635\u0648\u062a\u06cc"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 192
    const-string p1, "\u2022 \u062b\u0628\u062a \u0631\u0648\u06cc\u062f\u0627\u062f\u060c \u062c\u0644\u0633\u0647 \u0648 \u0642\u0631\u0627\u0631 \u062f\u0631 \u062a\u0642\u0648\u06cc\u0645"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 193
    const-string p1, "\u2022 \u06cc\u0627\u062f\u0622\u0648\u0631\u0650 \u0632\u0645\u0627\u0646\u200c\u062f\u0627\u0631 \u06a9\u0647 \u0628\u0639\u062f\u0627\u064b \u062e\u0648\u062f\u0634 \u0646\u0648\u062a\u06cc\u0641 \u0645\u06cc\u200c\u0632\u0646\u062f"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    const-string p1, "\u2022 \u06a9\u0646\u062a\u0631\u0644 \u0686\u0631\u0627\u063a\u200c\u0642\u0648\u0647\u060c \u0648\u0627\u06cc\u200c\u0641\u0627\u06cc \u0648 \u0628\u0644\u0648\u062a\u0648\u062b"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 195
    const-string p1, "\u2022 \u0628\u0631\u0631\u0633\u06cc \u0634\u0627\u0631\u0698 \u0628\u0627\u062a\u0631\u06cc \u0648 \u0627\u0639\u0644\u0627\u0645 \u0627\u062a\u0635\u0627\u0644 \u0648 \u0642\u0637\u0639 \u0634\u0627\u0631\u0698\u0631"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    const-string p1, "\u2022 \u06a9\u0646\u062a\u0631\u0644 \u0628\u0644\u0646\u062f\u06cc \u0635\u062f\u0627 \u0648 \u0631\u0648\u0634\u0646\u0627\u06cc\u06cc \u0635\u0641\u062d\u0647"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    const-string p1, "\u2022 \u0630\u062e\u06cc\u0631\u0647 \u0648 \u062e\u0648\u0627\u0646\u062f\u0646 \u06cc\u0627\u062f\u062f\u0627\u0634\u062a\u200c\u0647\u0627\u06cc \u0635\u0648\u062a\u06cc"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    const-string p1, "\u2022 \u06af\u0632\u0627\u0631\u0634 \u0635\u0628\u062d\u06af\u0627\u0647\u06cc (\u0633\u0627\u0639\u062a\u060c \u0628\u0627\u062a\u0631\u06cc \u0648 \u06cc\u0627\u062f\u062f\u0627\u0634\u062a\u200c\u0647\u0627)"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    const-string p1, "\u2022 \u0627\u0639\u0644\u0627\u0645 \u0633\u0627\u0639\u062a\u060c \u062a\u0627\u0631\u06cc\u062e \u0648 \u0631\u0648\u0632 \u0647\u0641\u062a\u0647 (\u0634\u0645\u0633\u06cc \u0648 \u0645\u06cc\u0644\u0627\u062f\u06cc)"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    const-string p1, "\u2022 \u06af\u0641\u062a\u06af\u0648\u06cc \u0637\u0628\u06cc\u0639\u06cc\u060c \u062a\u0631\u062c\u0645\u0647 \u0648 \u0646\u0648\u0634\u062a\u0646 \u0645\u062a\u0646"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 201
    const-string p1, "\u2022 \u062a\u062d\u0644\u06cc\u0644 \u0648 \u062a\u0648\u0636\u06cc\u062d \u062a\u0635\u0627\u0648\u06cc\u0631"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 202
    const-string p1, "\u2022 \u062a\u0634\u062e\u06cc\u0635 \u00ab\u0647\u06cc \u0627\u0633\u067e\u0627\u0631\u06a9\u00bb \u0648 \u06a9\u0627\u0631 \u062f\u0631 \u067e\u0633\u200c\u0632\u0645\u06cc\u0646\u0647 \u062d\u062a\u06cc \u0628\u0627 \u0635\u0641\u062d\u0647 \u062e\u0627\u0645\u0648\u0634"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    const-string p1, "\u2022 \u0641\u0639\u0627\u0644\u200c\u0633\u0627\u0632\u06cc \u0641\u0642\u0637 \u0628\u0627 \u0635\u062f\u0627\u06cc \u0635\u0627\u062d\u0628 \u06af\u0648\u0634\u06cc"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 204
    const-string p1, "\u2022 \u062d\u0627\u0641\u0638\u0647\u200c\u06cc \u0647\u0648\u0634\u0645\u0646\u062f \u0648 \u0635\u062f\u0627 \u0632\u062f\u0646 \u0634\u0645\u0627 \u0628\u0627 \u0646\u0627\u0645 \u062e\u0648\u062f\u062a\u0627\u0646"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    const-string p1, "\u2022 \u067e\u0634\u062a\u06cc\u0628\u0627\u0646\u06cc \u06a9\u0627\u0645\u0644 \u062f\u0648\u0632\u0628\u0627\u0646\u0647 (\u0641\u0627\u0631\u0633\u06cc \u0648 \u0627\u0646\u06af\u0644\u06cc\u0633\u06cc)"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 207
    :cond_0
    const-string p1, "\u2022 Autonomous in-app tasks (Telegram, WhatsApp, Instagram, \u2026)"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 208
    const-string p1, "\u2022 Place calls and answer or reject incoming calls by voice"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 209
    const-string p1, "\u2022 Send, read, and voice-reply to text messages"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    const-string p1, "\u2022 Read incoming notifications from any app aloud"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    const-string p1, "\u2022 Fast launch for any installed app or game"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    const-string p1, "\u2022 Online music streaming via SoundCloud with a native player"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 213
    const-string p1, "\u2022 Live weather and multi-day forecasts"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 214
    const-string p1, "\u2022 Real-time USD, EUR, gold, coin, and crypto rates"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    const-string p1, "\u2022 Smart Google web search and Q&A"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    const-string p1, "\u2022 Set alarms and spoken countdown timers"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    const-string p1, "\u2022 Add events, meetings, and appointments to the calendar"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 218
    const-string p1, "\u2022 Time-based reminders that notify you later"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    const-string p1, "\u2022 Toggle flashlight, Wi-Fi, and Bluetooth"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    const-string p1, "\u2022 Battery status and charger connect/disconnect alerts"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 221
    const-string p1, "\u2022 Control media volume and screen brightness"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 222
    const-string p1, "\u2022 Dictate, save, and recite voice notes"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 223
    const-string p1, "\u2022 Daily morning briefing (time, battery, notes)"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    const-string p1, "\u2022 Announce time, date, and weekday"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 225
    const-string p1, "\u2022 Natural conversation, translation, and writing"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    const-string p1, "\u2022 Image analysis and description"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    const-string p1, "\u2022 \u201cHey Spark\u201d wake word, works in background even screen-off"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 228
    const-string p1, "\u2022 Wake only to the owner\'s voice"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    const-string p1, "\u2022 Smart memory and greeting you by your name"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    const-string p1, "\u2022 Full bilingual support (Persian and English)"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-object v0
.end method

.method private goToSlide4()V
    .locals 3

    .line 650
    const-string v0, "4"

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    .line 651
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->stopAutoscroll()V

    .line 652
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->featuresContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 654
    :cond_0
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->animateTransition()V

    .line 655
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->linear4:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 657
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "s_language"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "persian"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 658
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->textview3:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v0, "\u0634\u0631\u0648\u0639 \u06a9\u0646\u06cc\u062f"

    goto :goto_0

    :cond_1
    const-string v0, "Get Started"

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 660
    sget v0, Lcom/spark/R$raw;->setting:I

    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->playBackgroundAudio(I)V

    return-void
.end method

.method private goToSlide5()V
    .locals 3

    .line 638
    const-string v0, "5"

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    .line 639
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->stopAutoscroll()V

    .line 640
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->featuresContainer:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 641
    :cond_0
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->animateTransition()V

    .line 642
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->linear4:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 643
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->linearTerms:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 644
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "s_language"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "persian"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 645
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->textview3:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v2, "\u067e\u0630\u06cc\u0631\u0634 \u0648 \u0627\u062f\u0627\u0645\u0647"

    goto :goto_0

    :cond_1
    const-string v2, "Accept & Continue"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 646
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->applyTermsTexts(Z)V

    return-void
.end method

.method private handleIntentAndStart()V
    .locals 2

    .line 363
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->restoreSavedSettings()V

    .line 365
    invoke-virtual {p0}, Lcom/spark/WelcomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "slide"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 366
    const-string v1, "settings"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 367
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->goToSlide4()V

    goto :goto_0

    .line 369
    :cond_0
    sget v0, Lcom/spark/R$raw;->welcome:I

    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->playBackgroundAudio(I)V

    :goto_0
    return-void
.end method

.method private highlightAppLanguage(Ljava/lang/String;)V
    .locals 4

    .line 427
    const-string v0, "english"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 428
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview5:Landroid/widget/TextView;

    const/4 v1, -0x1

    const v2, -0x8a8a8b

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 429
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview6:Landroid/widget/TextView;

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private highlightChatLanguage(Ljava/lang/String;)V
    .locals 4

    .line 438
    const-string v0, "en-US"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 439
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview12:Landroid/widget/TextView;

    const/4 v1, -0x1

    const v2, -0x8a8a8b

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 440
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview13:Landroid/widget/TextView;

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private highlightSttEngine(Ljava/lang/String;)V
    .locals 4

    .line 328
    const-string v0, "vosk"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 329
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_stt_vosk:Landroid/widget/TextView;

    const/4 v1, -0x1

    const v2, -0x8a8a8b

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 330
    :cond_1
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_stt_google:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3
    return-void
.end method

.method private highlightVoice(Ljava/lang/String;)V
    .locals 2

    .line 449
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview18:Landroid/widget/TextView;

    const v1, -0x8a8a8b

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 450
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview19:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 451
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview23:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 452
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview20:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 453
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview21:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 454
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview22:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 456
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    :goto_0
    move p1, v1

    goto :goto_1

    :sswitch_0
    const-string v0, "shimmer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x5

    goto :goto_1

    :sswitch_1
    const-string v0, "fable"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "alloy"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x3

    goto :goto_1

    :sswitch_3
    const-string v0, "onyx"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 p1, 0x2

    goto :goto_1

    :sswitch_4
    const-string v0, "nova"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 p1, 0x1

    goto :goto_1

    :sswitch_5
    const-string v0, "echo"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    :goto_1
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    .line 462
    :pswitch_0
    iget-object p1, p0, Lcom/spark/WelcomeActivity;->textview22:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 459
    :pswitch_1
    iget-object p1, p0, Lcom/spark/WelcomeActivity;->textview23:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 457
    :pswitch_2
    iget-object p1, p0, Lcom/spark/WelcomeActivity;->textview18:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 460
    :pswitch_3
    iget-object p1, p0, Lcom/spark/WelcomeActivity;->textview20:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 461
    :pswitch_4
    iget-object p1, p0, Lcom/spark/WelcomeActivity;->textview21:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 458
    :pswitch_5
    iget-object p1, p0, Lcom/spark/WelcomeActivity;->textview19:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x2f6a25 -> :sswitch_5
        0x33b02c -> :sswitch_4
        0x34213e -> :sswitch_3
        0x589a34b -> :sswitch_2
        0x5caf2c0 -> :sswitch_1
        0x7adf7501 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private highlightVoiceMode(Ljava/lang/String;)V
    .locals 4

    .line 322
    const-string v0, "owner"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 323
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_owner:Landroid/widget/TextView;

    const/4 v1, -0x1

    const v2, -0x8a8a8b

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 324
    :cond_1
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_all:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3
    return-void
.end method

.method private initData()V
    .locals 2

    .line 155
    const-string v0, "sh"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/spark/WelcomeActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    .line 157
    invoke-virtual {p0}, Lcom/spark/WelcomeActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 158
    invoke-virtual {p0}, Lcom/spark/WelcomeActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 159
    invoke-virtual {p0}, Lcom/spark/WelcomeActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 162
    :cond_0
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->applyPersianTextsIfNeeded()V

    return-void
.end method

.method private initViews()V
    .locals 1

    .line 87
    sget v0, Lcom/spark/R$id;->linear1:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->rootContainer:Landroid/view/ViewGroup;

    .line 88
    sget v0, Lcom/spark/R$id;->video_main:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->videoMain:Landroid/view/TextureView;

    .line 89
    sget v0, Lcom/spark/R$id;->textview1:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview1:Landroid/widget/TextView;

    .line 90
    sget v0, Lcom/spark/R$id;->textview2:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview2:Landroid/widget/TextView;

    .line 92
    sget v0, Lcom/spark/R$id;->features_container:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->featuresContainer:Landroid/widget/FrameLayout;

    .line 93
    sget v0, Lcom/spark/R$id;->layout_features_a:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesA:Landroid/widget/LinearLayout;

    .line 94
    sget v0, Lcom/spark/R$id;->layout_features_b:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesB:Landroid/widget/LinearLayout;

    .line 95
    sget v0, Lcom/spark/R$id;->view_fade_top:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->viewFadeTop:Landroid/view/View;

    .line 96
    sget v0, Lcom/spark/R$id;->view_fade_bottom:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->viewFadeBottom:Landroid/view/View;

    .line 98
    sget v0, Lcom/spark/R$id;->textview_stt_title:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview_stt_title:Landroid/widget/TextView;

    .line 99
    sget v0, Lcom/spark/R$id;->text_stt_vosk:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->text_stt_vosk:Landroid/widget/TextView;

    .line 100
    sget v0, Lcom/spark/R$id;->text_stt_google:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->text_stt_google:Landroid/widget/TextView;

    .line 101
    sget v0, Lcom/spark/R$id;->textview_voice_title:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview_voice_title:Landroid/widget/TextView;

    .line 102
    sget v0, Lcom/spark/R$id;->text_voice_owner:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_owner:Landroid/widget/TextView;

    .line 103
    sget v0, Lcom/spark/R$id;->text_voice_all:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_all:Landroid/widget/TextView;

    .line 104
    sget v0, Lcom/spark/R$id;->text_voice_reenroll:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_reenroll:Landroid/widget/TextView;

    .line 105
    sget v0, Lcom/spark/R$id;->linear4:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->linear4:Landroid/widget/LinearLayout;

    .line 106
    sget v0, Lcom/spark/R$id;->linear_terms:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->linearTerms:Landroid/widget/LinearLayout;

    .line 107
    sget v0, Lcom/spark/R$id;->textview_terms_title:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->termsTitle:Landroid/widget/TextView;

    .line 108
    sget v0, Lcom/spark/R$id;->textview_terms_body:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->termsBody:Landroid/widget/TextView;

    .line 109
    sget v0, Lcom/spark/R$id;->checkbox_terms:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->checkboxTerms:Landroid/widget/CheckBox;

    .line 110
    sget v0, Lcom/spark/R$id;->textview_features_title:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->featuresTitle:Landroid/widget/TextView;

    .line 111
    sget v0, Lcom/spark/R$id;->switch_calls:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->switchCalls:Landroid/widget/Switch;

    .line 112
    sget v0, Lcom/spark/R$id;->switch_sms:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->switchSms:Landroid/widget/Switch;

    .line 113
    sget v0, Lcom/spark/R$id;->switch_notif:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->switchNotif:Landroid/widget/Switch;

    .line 114
    sget v0, Lcom/spark/R$id;->switch_charger:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->switchCharger:Landroid/widget/Switch;

    .line 115
    sget v0, Lcom/spark/R$id;->switch_bubble:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->switchBubble:Landroid/widget/Switch;

    .line 116
    sget v0, Lcom/spark/R$id;->switch_auto_alert:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->switchAutoAlert:Landroid/widget/Switch;

    .line 117
    sget v0, Lcom/spark/R$id;->textview3:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview3:Landroid/widget/TextView;

    .line 119
    sget v0, Lcom/spark/R$id;->layout_model_a:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->layoutModelA:Landroid/widget/LinearLayout;

    .line 120
    sget v0, Lcom/spark/R$id;->layout_model_b:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->layoutModelB:Landroid/widget/LinearLayout;

    .line 121
    sget v0, Lcom/spark/R$id;->layout_model_c:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->layoutModelC:Landroid/widget/LinearLayout;

    .line 122
    sget v0, Lcom/spark/R$id;->layout_model_d:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->layoutModelD:Landroid/widget/LinearLayout;

    .line 124
    sget v0, Lcom/spark/R$id;->video_model_a:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelA:Landroid/view/TextureView;

    .line 125
    sget v0, Lcom/spark/R$id;->video_model_b:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelB:Landroid/view/TextureView;

    .line 126
    sget v0, Lcom/spark/R$id;->video_model_c:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelC:Landroid/view/TextureView;

    .line 127
    sget v0, Lcom/spark/R$id;->video_model_d:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelD:Landroid/view/TextureView;

    .line 129
    sget v0, Lcom/spark/R$id;->text_model_a:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textModelA:Landroid/widget/TextView;

    .line 130
    sget v0, Lcom/spark/R$id;->text_model_b:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textModelB:Landroid/widget/TextView;

    .line 131
    sget v0, Lcom/spark/R$id;->text_model_c:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textModelC:Landroid/widget/TextView;

    .line 132
    sget v0, Lcom/spark/R$id;->text_model_d:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textModelD:Landroid/widget/TextView;

    .line 134
    sget v0, Lcom/spark/R$id;->textview_model_title:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview_model_title:Landroid/widget/TextView;

    .line 136
    sget v0, Lcom/spark/R$id;->textview7:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview7:Landroid/widget/TextView;

    .line 137
    sget v0, Lcom/spark/R$id;->textview5:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview5:Landroid/widget/TextView;

    .line 138
    sget v0, Lcom/spark/R$id;->textview6:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview6:Landroid/widget/TextView;

    .line 139
    sget v0, Lcom/spark/R$id;->textview11:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview11:Landroid/widget/TextView;

    .line 140
    sget v0, Lcom/spark/R$id;->textview12:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview12:Landroid/widget/TextView;

    .line 141
    sget v0, Lcom/spark/R$id;->textview13:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview13:Landroid/widget/TextView;

    .line 143
    sget v0, Lcom/spark/R$id;->textview17:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview17:Landroid/widget/TextView;

    .line 144
    sget v0, Lcom/spark/R$id;->textview18:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview18:Landroid/widget/TextView;

    .line 145
    sget v0, Lcom/spark/R$id;->textview19:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview19:Landroid/widget/TextView;

    .line 146
    sget v0, Lcom/spark/R$id;->textview23:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview23:Landroid/widget/TextView;

    .line 147
    sget v0, Lcom/spark/R$id;->textview20:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview20:Landroid/widget/TextView;

    .line 148
    sget v0, Lcom/spark/R$id;->textview21:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview21:Landroid/widget/TextView;

    .line 149
    sget v0, Lcom/spark/R$id;->textview22:I

    invoke-virtual {p0, v0}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/spark/WelcomeActivity;->textview22:Landroid/widget/TextView;

    .line 151
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->setupClickListeners()V

    return-void
.end method

.method private onNextClicked()V
    .locals 8

    .line 565
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "s_language"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "persian"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 567
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const-string v3, "3"

    const-string v4, "2"

    const-string v5, "1"

    const/4 v6, 0x0

    const/4 v7, -0x1

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v2, "5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v7, 0x4

    goto :goto_0

    :pswitch_1
    const-string v2, "4"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v7, 0x3

    goto :goto_0

    :pswitch_2
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v7, 0x2

    goto :goto_0

    :pswitch_3
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v7, 0x1

    goto :goto_0

    :pswitch_4
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    move v7, v6

    :goto_0
    const-string v1, "terms_accepted"

    const-string v2, "true"

    packed-switch v7, :pswitch_data_1

    goto/16 :goto_3

    .line 613
    :pswitch_5
    iget-object v3, p0, Lcom/spark/WelcomeActivity;->checkboxTerms:Landroid/widget/CheckBox;

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_1

    .line 619
    :cond_5
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 620
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "terms_accepted_at"

    .line 621
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "terms_version"

    .line 622
    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 623
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 624
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->finishOnboarding()V

    goto/16 :goto_3

    :cond_6
    :goto_1
    if-eqz v0, :cond_7

    .line 615
    const-string v0, "\u0628\u0631\u0627\u06cc \u0627\u062f\u0627\u0645\u0647 \u0628\u0627\u06cc\u062f \u0642\u0648\u0627\u0646\u06cc\u0646 \u0648 \u0645\u0642\u0631\u0631\u0627\u062a \u0631\u0627 \u0628\u067e\u0630\u06cc\u0631\u06cc\u062f"

    goto :goto_2

    .line 616
    :cond_7
    const-string v0, "You must accept the terms to continue"

    .line 614
    :goto_2
    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 616
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_3

    .line 605
    :pswitch_6
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v3, "false"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 606
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->finishOnboarding()V

    goto/16 :goto_3

    .line 608
    :cond_8
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->goToSlide5()V

    goto :goto_3

    .line 601
    :pswitch_7
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->goToSlide4()V

    goto :goto_3

    .line 584
    :pswitch_8
    iput-object v3, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    .line 585
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->animateTransition()V

    .line 586
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->stopAutoscroll()V

    .line 587
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->featuresContainer:Landroid/widget/FrameLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    if-eqz v0, :cond_9

    .line 590
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview1:Landroid/widget/TextView;

    const-string v1, "\u0647\u0648\u0634\u0645\u0646\u062f\u060c \u0633\u0631\u06cc\u0639 \u0648 \u0642\u0627\u0628\u0644 \u0627\u0639\u062a\u0645\u0627\u062f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 591
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview2:Landroid/widget/TextView;

    const-string v1, "\u0628\u0627 \u0628\u0647\u0631\u0647\u200c\u06af\u06cc\u0631\u06cc \u0627\u0632 \u0647\u0648\u0634 \u0645\u0635\u0646\u0648\u0639\u06cc \u0646\u0633\u0644 \u062c\u062f\u06cc\u062f\u060c \u0627\u0646\u062c\u0627\u0645 \u06a9\u0627\u0631\u0647\u0627\u06cc \u06af\u0648\u0634\u06cc \u0648 \u062f\u0631\u06cc\u0627\u0641\u062a \u067e\u0627\u0633\u062e\u200c\u0647\u0627 \u0633\u0631\u06cc\u0639\u200c\u062a\u0631 \u0648 \u0633\u0627\u062f\u0647\u200c\u062a\u0631 \u0627\u0632 \u0647\u0645\u06cc\u0634\u0647 \u0627\u0633\u062a."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 592
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview3:Landroid/widget/TextView;

    const-string v1, "\u062a\u0646\u0638\u06cc\u0645\u0627\u062a \u0627\u0648\u0644\u06cc\u0647"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 594
    :cond_9
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview1:Landroid/widget/TextView;

    const-string v1, "Intelligent and Reliable"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 595
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview2:Landroid/widget/TextView;

    const-string v1, "Powered by advanced AI technology, handling device actions and finding answers is faster than ever."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 596
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview3:Landroid/widget/TextView;

    const-string v1, "Initial Settings"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 569
    :pswitch_9
    iput-object v4, p0, Lcom/spark/WelcomeActivity;->slide:Ljava/lang/String;

    .line 570
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->animateTransition()V

    .line 571
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->featuresContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 572
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->setupInfiniteAutoscroll()V

    if-eqz v0, :cond_a

    .line 575
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview1:Landroid/widget/TextView;

    const-string v1, "\u0647\u0645\u06cc\u0634\u0647 \u062f\u0631 \u06a9\u0646\u0627\u0631 \u0634\u0645\u0627"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 576
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview2:Landroid/widget/TextView;

    const-string v1, "\u0627\u0633\u067e\u0627\u0631\u06a9 \u062a\u0646\u0647\u0627 \u06cc\u06a9 \u0627\u0628\u0632\u0627\u0631 \u0646\u06cc\u0633\u062a\u061b \u0628\u0644\u06a9\u0647 \u062f\u0633\u062a\u06cc\u0627\u0631 \u0647\u0648\u0634\u0645\u0646\u062f \u0648 \u0647\u0645\u0631\u0627\u0647 \u0634\u0645\u0627 \u062f\u0631 \u062a\u0645\u0627\u0645\u06cc \u06a9\u0627\u0631\u0647\u0627\u06cc \u0631\u0648\u0632\u0645\u0631\u0647 \u0627\u0633\u062a."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 578
    :cond_a
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview1:Landroid/widget/TextView;

    const-string v1, "Always by your side"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 579
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview2:Landroid/widget/TextView;

    const-string v1, "Spark is not just a tool; it is your autonomous companion in daily tasks."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x31
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method

.method private playBackgroundAudio(I)V
    .locals 1

    .line 832
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->releaseAudio()V

    .line 834
    :try_start_0
    invoke-virtual {p0}, Lcom/spark/WelcomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object p1

    iput-object p1, p0, Lcom/spark/WelcomeActivity;->backgroundMedia:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_0

    .line 836
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 839
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private releaseAudio()V
    .locals 1

    .line 844
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->backgroundMedia:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 846
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 847
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->backgroundMedia:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 849
    :cond_0
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->backgroundMedia:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    .line 851
    iput-object v0, p0, Lcom/spark/WelcomeActivity;->backgroundMedia:Landroid/media/MediaPlayer;

    :cond_1
    return-void
.end method

.method private restoreSavedSettings()V
    .locals 3

    .line 375
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "stt_engine"

    const-string v2, "google"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 376
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->highlightSttEngine(Ljava/lang/String;)V

    .line 377
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "voice_mode"

    const-string v2, "all"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->highlightVoiceMode(Ljava/lang/String;)V

    .line 378
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_reenroll:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 380
    invoke-static {p0}, Lcom/spark/OpenWakeWordDetector;->loadProfile(Landroid/content/Context;)[F

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    .line 379
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 383
    :cond_1
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "s_language"

    const-string v2, "persian"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 384
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->highlightAppLanguage(Ljava/lang/String;)V

    .line 386
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "c_language"

    const-string v2, "fa-IR"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 387
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->highlightChatLanguage(Ljava/lang/String;)V

    .line 389
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "model"

    const-string v2, "a"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 390
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->selectModel(Ljava/lang/String;)V

    .line 392
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "voice"

    const-string v2, "alloy"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 393
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->highlightVoice(Ljava/lang/String;)V

    .line 395
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchCalls:Landroid/widget/Switch;

    const-string v1, "feat_calls"

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->setupFeatureToggle(Landroid/widget/Switch;Ljava/lang/String;)V

    .line 396
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchSms:Landroid/widget/Switch;

    const-string v1, "feat_sms_read"

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->setupFeatureToggle(Landroid/widget/Switch;Ljava/lang/String;)V

    .line 397
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchNotif:Landroid/widget/Switch;

    const-string v1, "feat_notif_read"

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->setupFeatureToggle(Landroid/widget/Switch;Ljava/lang/String;)V

    .line 398
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchCharger:Landroid/widget/Switch;

    const-string v1, "feat_charger"

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->setupFeatureToggle(Landroid/widget/Switch;Ljava/lang/String;)V

    .line 399
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchBubble:Landroid/widget/Switch;

    const-string v1, "feat_bubble"

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->setupFeatureToggle(Landroid/widget/Switch;Ljava/lang/String;)V

    .line 400
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->switchAutoAlert:Landroid/widget/Switch;

    const-string v1, "feat_auto_alert"

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->setupFeatureToggleOff(Landroid/widget/Switch;Ljava/lang/String;)V

    return-void
.end method

.method private selectModel(Ljava/lang/String;)V
    .locals 2

    .line 670
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "model"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 675
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelA:Landroid/widget/TextView;

    const v1, -0x8a8a8b

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 676
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelB:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 677
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelC:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 678
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textModelD:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 680
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelA:Landroid/view/TextureView;

    const v1, 0x3ecccccd    # 0.4f

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setAlpha(F)V

    .line 681
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelB:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setAlpha(F)V

    .line 682
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelC:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setAlpha(F)V

    .line 683
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelD:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setAlpha(F)V

    .line 685
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "d"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    goto :goto_0

    :pswitch_1
    const-string v0, "c"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    goto :goto_0

    :pswitch_2
    const-string v0, "b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    goto :goto_0

    :pswitch_3
    const-string v0, "a"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    const/high16 p1, 0x3f800000    # 1.0f

    const v0, -0x1f1f20

    packed-switch v1, :pswitch_data_1

    goto :goto_1

    .line 699
    :pswitch_4
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->textModelD:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 700
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelD:Landroid/view/TextureView;

    invoke-virtual {v0, p1}, Landroid/view/TextureView;->setAlpha(F)V

    goto :goto_1

    .line 695
    :pswitch_5
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->textModelC:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 696
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelC:Landroid/view/TextureView;

    invoke-virtual {v0, p1}, Landroid/view/TextureView;->setAlpha(F)V

    goto :goto_1

    .line 691
    :pswitch_6
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->textModelB:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 692
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelB:Landroid/view/TextureView;

    invoke-virtual {v0, p1}, Landroid/view/TextureView;->setAlpha(F)V

    goto :goto_1

    .line 687
    :pswitch_7
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->textModelA:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 688
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelA:Landroid/view/TextureView;

    invoke-virtual {v0, p1}, Landroid/view/TextureView;->setAlpha(F)V

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x61
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch
.end method

.method private setAppLanguage(Ljava/lang/String;)V
    .locals 2

    .line 422
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "s_language"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 423
    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->highlightAppLanguage(Ljava/lang/String;)V

    return-void
.end method

.method private setChatLanguage(Ljava/lang/String;)V
    .locals 2

    .line 433
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "c_language"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 434
    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->highlightChatLanguage(Ljava/lang/String;)V

    return-void
.end method

.method private setSttEngine(Ljava/lang/String;)V
    .locals 2

    .line 300
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "stt_engine"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 301
    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->highlightSttEngine(Ljava/lang/String;)V

    return-void
.end method

.method private setVoice(Ljava/lang/String;)V
    .locals 2

    .line 444
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "voice"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 445
    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->highlightVoice(Ljava/lang/String;)V

    return-void
.end method

.method private setVoiceMode(Ljava/lang/String;)V
    .locals 2

    .line 305
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "voice_mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 306
    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->highlightVoiceMode(Ljava/lang/String;)V

    .line 307
    const-string v0, "owner"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/spark/OpenWakeWordDetector;->loadProfile(Landroid/content/Context;)[F

    move-result-object p1

    if-nez p1, :cond_0

    .line 308
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/spark/VoiceEnrollActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/spark/WelcomeActivity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method private setupClickListeners()V
    .locals 2

    .line 334
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->layoutModelA:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda11;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 335
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->layoutModelB:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda3;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 336
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->layoutModelC:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda4;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 337
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->layoutModelD:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda5;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 338
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_stt_vosk:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda6;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 339
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_stt_google:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda7;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 341
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_owner:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda8;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 342
    :cond_0
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_all:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda9;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 343
    :cond_1
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_reenroll:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda10;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 346
    :cond_2
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview3:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda12;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 348
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview5:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda15;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 349
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview6:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda16;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 351
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview12:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda17;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 352
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview13:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda18;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 354
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview18:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda19;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview19:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda20;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 356
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview23:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda21;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 357
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview20:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda22;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 358
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview21:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda1;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 359
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->textview22:Landroid/widget/TextView;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda2;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setupFadeOverlays()V
    .locals 5

    .line 166
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v2, -0x1000000

    const/4 v3, 0x0

    filled-new-array {v2, v3}, [I

    move-result-object v4

    invoke-direct {v0, v1, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 170
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->viewFadeTop:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 172
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 176
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->viewFadeBottom:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setupFeatureToggle(Landroid/widget/Switch;Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 414
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setLayoutDirection(I)V

    const/16 v0, 0x13

    .line 415
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setGravity(I)V

    .line 416
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "true"

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "false"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 417
    new-instance v0, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p2}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda14;-><init>(Lcom/spark/WelcomeActivity;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private setupFeatureToggleOff(Landroid/widget/Switch;Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 405
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setLayoutDirection(I)V

    const/16 v0, 0x13

    .line 406
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setGravity(I)V

    .line 407
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "false"

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 408
    new-instance v0, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p2}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda13;-><init>(Lcom/spark/WelcomeActivity;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private setupInfiniteAutoscroll()V
    .locals 5

    .line 236
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->stopAutoscroll()V

    .line 238
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesA:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 239
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesB:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 241
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    const-string v1, "s_language"

    const-string v2, "persian"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 242
    invoke-direct {p0, v0}, Lcom/spark/WelcomeActivity;->getCapabilitiesList(Z)Ljava/util/List;

    move-result-object v1

    .line 244
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 245
    iget-object v3, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesA:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2, v0}, Lcom/spark/WelcomeActivity;->createFeatureTextView(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 246
    iget-object v3, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesB:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2, v0}, Lcom/spark/WelcomeActivity;->createFeatureTextView(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 249
    :cond_0
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesA:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/spark/WelcomeActivity$$ExternalSyntheticLambda0;-><init>(Lcom/spark/WelcomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private setupMainVideo()V
    .locals 2

    .line 467
    const-string v0, "sc/st"

    const-string v1, "video_st.mp4"

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->getCachedAssetFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 468
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->videoMain:Landroid/view/TextureView;

    invoke-direct {p0, v1, v0}, Lcom/spark/WelcomeActivity;->bindLooperVideoToTextureView(Landroid/view/TextureView;Ljava/io/File;)V

    return-void
.end method

.method private setupModelVideos()V
    .locals 3

    .line 472
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelA:Landroid/view/TextureView;

    const-string v1, "sc/a"

    const-string v2, "video_a.mp4"

    invoke-direct {p0, v1, v2}, Lcom/spark/WelcomeActivity;->getCachedAssetFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->bindLooperVideoToTextureView(Landroid/view/TextureView;Ljava/io/File;)V

    .line 473
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelB:Landroid/view/TextureView;

    const-string v1, "sc/b"

    const-string v2, "video_b.mp4"

    invoke-direct {p0, v1, v2}, Lcom/spark/WelcomeActivity;->getCachedAssetFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->bindLooperVideoToTextureView(Landroid/view/TextureView;Ljava/io/File;)V

    .line 474
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelC:Landroid/view/TextureView;

    const-string v1, "sc/c"

    const-string v2, "video_c.mp4"

    invoke-direct {p0, v1, v2}, Lcom/spark/WelcomeActivity;->getCachedAssetFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->bindLooperVideoToTextureView(Landroid/view/TextureView;Ljava/io/File;)V

    .line 475
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoModelD:Landroid/view/TextureView;

    const-string v1, "sc/d"

    const-string v2, "video_d.mp4"

    invoke-direct {p0, v1, v2}, Lcom/spark/WelcomeActivity;->getCachedAssetFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/spark/WelcomeActivity;->bindLooperVideoToTextureView(Landroid/view/TextureView;Ljava/io/File;)V

    return-void
.end method

.method private stopAutoscroll()V
    .locals 2

    const/4 v0, 0x0

    .line 295
    iput-boolean v0, p0, Lcom/spark/WelcomeActivity;->isAutoscrolling:Z

    .line 296
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/spark/WelcomeActivity;->infiniteScrollFrameCallback:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$setupClickListeners$1$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 334
    const-string p1, "a"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->selectModel(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$10$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 346
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->onNextClicked()V

    return-void
.end method

.method synthetic lambda$setupClickListeners$11$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 348
    const-string p1, "english"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setAppLanguage(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$12$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 349
    const-string p1, "persian"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setAppLanguage(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$13$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 351
    const-string p1, "en-US"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setChatLanguage(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$14$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 352
    const-string p1, "fa-IR"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setChatLanguage(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$15$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 354
    const-string p1, "alloy"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setVoice(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$16$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 355
    const-string p1, "echo"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setVoice(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$17$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 356
    const-string p1, "fable"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setVoice(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$18$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 357
    const-string p1, "onyx"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setVoice(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$19$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 358
    const-string p1, "nova"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setVoice(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$2$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 335
    const-string p1, "b"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->selectModel(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$20$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 359
    const-string p1, "shimmer"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setVoice(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$3$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 336
    const-string p1, "c"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->selectModel(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$4$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 337
    const-string p1, "d"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->selectModel(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$5$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 338
    const-string p1, "vosk"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setSttEngine(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$6$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 339
    const-string p1, "google"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setSttEngine(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$7$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 341
    const-string p1, "owner"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setVoiceMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$8$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 0

    .line 342
    const-string p1, "all"

    invoke-direct {p0, p1}, Lcom/spark/WelcomeActivity;->setVoiceMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setupClickListeners$9$com-spark-WelcomeActivity(Landroid/view/View;)V
    .locals 1

    .line 344
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/spark/VoiceEnrollActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/spark/WelcomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$setupFeatureToggle$22$com-spark-WelcomeActivity(Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 418
    iget-object p2, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    if-eqz p3, :cond_0

    const-string p3, "true"

    goto :goto_0

    :cond_0
    const-string p3, "false"

    :goto_0
    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$setupFeatureToggleOff$21$com-spark-WelcomeActivity(Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 409
    iget-object p2, p0, Lcom/spark/WelcomeActivity;->sh:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    if-eqz p3, :cond_0

    const-string p3, "true"

    goto :goto_0

    :cond_0
    const-string p3, "false"

    :goto_0
    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$setupInfiniteAutoscroll$0$com-spark-WelcomeActivity()V
    .locals 2

    .line 250
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesA:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/spark/WelcomeActivity;->totalPanelHeight:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    return-void

    .line 253
    :cond_0
    iput v1, p0, Lcom/spark/WelcomeActivity;->scrollOffset:F

    .line 254
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesA:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 255
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->layoutFeaturesB:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/spark/WelcomeActivity;->totalPanelHeight:F

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    const/4 v0, 0x1

    .line 257
    iput-boolean v0, p0, Lcom/spark/WelcomeActivity;->isAutoscrolling:Z

    .line 258
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/spark/WelcomeActivity;->infiniteScrollFrameCallback:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 74
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 75
    sget p1, Lcom/spark/R$layout;->welcome:I

    invoke-virtual {p0, p1}, Lcom/spark/WelcomeActivity;->setContentView(I)V

    .line 77
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->initViews()V

    .line 78
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->initData()V

    .line 79
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->setupFadeOverlays()V

    .line 80
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->setupMainVideo()V

    .line 81
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->setupModelVideos()V

    .line 82
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->handleIntentAndStart()V

    .line 83
    sget p1, Lcom/spark/R$id;->welcomeScroll:I

    invoke-virtual {p0, p1}, Lcom/spark/WelcomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    invoke-static {p1}, Lcom/spark/ScrollHintHelper;->attach(Landroid/widget/ScrollView;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 860
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 861
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->stopAutoscroll()V

    .line 862
    invoke-direct {p0}, Lcom/spark/WelcomeActivity;->releaseAudio()V

    .line 864
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->videoPlayers:Ljava/util/List;

    monitor-enter v0

    .line 865
    :try_start_0
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->videoPlayers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catch_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/MediaPlayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 867
    :try_start_1
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->stop()V

    .line 868
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 871
    :cond_0
    :try_start_2
    iget-object v1, p0, Lcom/spark/WelcomeActivity;->videoPlayers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 872
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 874
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception v1

    .line 872
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1
.end method

.method protected onResume()V
    .locals 2

    .line 314
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 315
    iget-object v0, p0, Lcom/spark/WelcomeActivity;->text_voice_reenroll:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 317
    invoke-static {p0}, Lcom/spark/OpenWakeWordDetector;->loadProfile(Landroid/content/Context;)[F

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    .line 316
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method
