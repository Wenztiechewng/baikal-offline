.class abstract Lcom/baikal/offline/TravelUi;
.super Landroid/app/Activity;
.source "TravelUi.java"


# static fields
.field static final INK:I = -0xe7c4b9

.field static final LIGHT:I = -0x1e1115

.field static final MUTE:I = -0xa68b85

.field static final PAPER:I = -0xf0c11

.field static final TEAL:I = -0xff8b88

.field static final WHITE:I = -0x1


# instance fields
.field body:Landroid/widget/LinearLayout;

.field lang:I

.field root:Landroid/widget/LinearLayout;

.field scroll:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 12
    const/4 v0, 0x0

    iput v0, p0, Lcom/baikal/offline/TravelUi;->lang:I

    .line 10
    return-void
.end method

.method static synthetic lambda$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 3

    .line 18
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0, v2, v1}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p1}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$2(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 29
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V
    .locals 1

    .line 30
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    if-gez p3, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result p3

    :goto_0
    if-gez p4, :cond_1

    goto :goto_1

    :cond_1
    int-to-float p4, p4

    invoke-virtual {p0, p4}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result p4

    :goto_1
    invoke-direct {v0, p3, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    int-to-float p3, p6

    invoke-virtual {p0, p3}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method bg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 24
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p2

    invoke-virtual {p0, p1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method block(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    .line 31
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method bold(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2, p3}, Lcom/baikal/offline/TravelUi;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x0

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-object p1
.end method

.method button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 3

    .line 29
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p0, p1, v0, p3}, Lcom/baikal/offline/TravelUi;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/16 p3, 0x11

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p3, 0x41100000    # 9.0f

    invoke-virtual {p0, p3}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v2

    invoke-virtual {p0, p3}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result p3

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v1

    invoke-virtual {p1, v0, v2, p3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 p3, 0xb

    invoke-virtual {p0, p2, p3}, Lcom/baikal/offline/TravelUi;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Lcom/baikal/offline/TravelUi$$ExternalSyntheticLambda3;

    invoke-direct {p2, p4}, Lcom/baikal/offline/TravelUi$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 5

    .line 32
    invoke-virtual {p0}, Lcom/baikal/offline/TravelUi;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, -0x1

    const/16 v2, 0xf

    invoke-virtual {p0, v1, v2}, Lcom/baikal/offline/TravelUi;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v1, 0x9

    invoke-virtual {p0, p1, v0, v1}, Lcom/baikal/offline/TravelUi;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-object v0
.end method

.method col()Landroid/widget/LinearLayout;
    .locals 2

    .line 26
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method copy(Ljava/lang/String;)V
    .locals 2

    .line 33
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TravelUi;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "Baikal"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string p1, "Copied"

    const-string v0, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043e"

    const-string v1, "\u5df2\u590d\u5236"

    invoke-virtual {p0, v1, p1, v0}, Lcom/baikal/offline/TravelUi;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method dp(F)I
    .locals 1

    .line 14
    invoke-virtual {p0}, Lcom/baikal/offline/TravelUi;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method full(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 34
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xb4

    if-le v0, v1, :cond_0

    const/16 v0, 0x16

    goto :goto_0

    :cond_0
    const/16 v0, 0x1e

    :goto_0
    int-to-float v0, v0

    const v1, -0xe7c4b9

    invoke-virtual {p0, p1, v0, v1}, Lcom/baikal/offline/TravelUi;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "Copy"

    const-string v1, "\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    const-string v2, "\u590d\u5236"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/TravelUi;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/baikal/offline/TravelUi$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/baikal/offline/TravelUi$$ExternalSyntheticLambda0;-><init>(Lcom/baikal/offline/TravelUi;Ljava/lang/String;)V

    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Back"

    const-string v0, "\u041d\u0430\u0437\u0430\u0434"

    const-string v1, "\u8fd4\u56de"

    invoke-virtual {p0, v1, p2, v0}, Lcom/baikal/offline/TravelUi;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$1$com-baikal-offline-TravelUi()V
    .locals 0

    .line 20
    invoke-virtual {p0}, Lcom/baikal/offline/TravelUi;->finish()V

    return-void
.end method

.method synthetic lambda$3$com-baikal-offline-TravelUi(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lcom/baikal/offline/TravelUi;->copy(Ljava/lang/String;)V

    return-void
.end method

.method layout(Ljava/lang/String;Ljava/lang/String;)V
    .locals 15

    .line 16
    move-object v7, p0

    invoke-virtual {p0}, Lcom/baikal/offline/TravelUi;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "lang"

    const/4 v8, 0x0

    invoke-virtual {v0, v1, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v7, Lcom/baikal/offline/TravelUi;->lang:I

    .line 17
    invoke-virtual {p0}, Lcom/baikal/offline/TravelUi;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v7, Lcom/baikal/offline/TravelUi;->root:Landroid/widget/LinearLayout;

    iget-object v0, v7, Lcom/baikal/offline/TravelUi;->root:Landroid/widget/LinearLayout;

    const v1, -0xf0c11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 18
    iget-object v0, v7, Lcom/baikal/offline/TravelUi;->root:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/baikal/offline/TravelUi$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/baikal/offline/TravelUi$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 19
    invoke-virtual {p0}, Lcom/baikal/offline/TravelUi;->col()Landroid/widget/LinearLayout;

    move-result-object v9

    const v0, -0xe7c4b9

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v1

    const/high16 v10, 0x41000000    # 8.0f

    invoke-virtual {p0, v10}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v2

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v0

    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {p0, v11}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v3

    invoke-virtual {v9, v1, v2, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 20
    invoke-virtual {p0}, Lcom/baikal/offline/TravelUi;->row()Landroid/widget/LinearLayout;

    move-result-object v12

    new-instance v0, Lcom/baikal/offline/TravelUi$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/baikal/offline/TravelUi$$ExternalSyntheticLambda2;-><init>(Lcom/baikal/offline/TravelUi;)V

    const-string v1, "\u2039"

    const v2, -0xc7a699

    const/4 v13, -0x1

    invoke-virtual {p0, v1, v2, v13, v0}, Lcom/baikal/offline/TravelUi;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x0

    const/16 v6, 0xa

    const/16 v3, 0x28

    const/16 v4, 0x28

    move-object v0, p0

    move-object v1, v12

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TravelUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/high16 v14, 0x41b00000    # 22.0f

    move-object/from16 v0, p1

    invoke-virtual {p0, v0, v14, v13}, Lcom/baikal/offline/TravelUi;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x2a

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TravelUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 21
    const v0, -0x482827

    move-object/from16 v1, p2

    invoke-virtual {p0, v1, v11, v0}, Lcom/baikal/offline/TravelUi;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, v7, Lcom/baikal/offline/TravelUi;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 22
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, v7, Lcom/baikal/offline/TravelUi;->scroll:Landroid/widget/ScrollView;

    iget-object v0, v7, Lcom/baikal/offline/TravelUi;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {p0}, Lcom/baikal/offline/TravelUi;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v7, Lcom/baikal/offline/TravelUi;->body:Landroid/widget/LinearLayout;

    iget-object v0, v7, Lcom/baikal/offline/TravelUi;->body:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v2

    invoke-virtual {p0, v10}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v1

    invoke-virtual {p0, v14}, Lcom/baikal/offline/TravelUi;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, v7, Lcom/baikal/offline/TravelUi;->scroll:Landroid/widget/ScrollView;

    iget-object v1, v7, Lcom/baikal/offline/TravelUi;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v0, v7, Lcom/baikal/offline/TravelUi;->root:Landroid/widget/LinearLayout;

    iget-object v1, v7, Lcom/baikal/offline/TravelUi;->scroll:Landroid/widget/ScrollView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v13, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v7, Lcom/baikal/offline/TravelUi;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TravelUi;->setContentView(Landroid/view/View;)V

    .line 23
    invoke-static/range {p0 .. p0}, Lcom/baikal/offline/Enhance;->attachTravel(Lcom/baikal/offline/TravelUi;)V

    return-void
.end method

.method row()Landroid/widget/LinearLayout;
    .locals 2

    .line 25
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 13
    iget v0, p0, Lcom/baikal/offline/TravelUi;->lang:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/baikal/offline/TravelUi;->lang:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    move-object p1, p2

    goto :goto_0

    :cond_1
    move-object p1, p3

    :goto_0
    return-object p1
.end method

.method text(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 27
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method toast(Ljava/lang/String;)V
    .locals 1

    .line 35
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
