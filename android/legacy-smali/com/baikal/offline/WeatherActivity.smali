.class public final Lcom/baikal/offline/WeatherActivity;
.super Landroid/app/Activity;
.source "WeatherActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/baikal/offline/WeatherActivity$Chart;
    }
.end annotation


# static fields
.field static final COORDS:[[D

.field static final ENDPOINT:Ljava/lang/String; = "https://api.open-meteo.com/v1/forecast?"

.field static final INK:I = -0xe7c4b9

.field static final MUTE:I = -0xa68b85

.field static final NAMES:[[Ljava/lang/String;

.field static final PAPER:I = -0xe0c11

.field static final PARAMS:Ljava/lang/String; = "&current=temperature_2m,apparent_temperature,relative_humidity_2m,weather_code,wind_speed_10m,wind_gusts_10m,wind_direction_10m,snowfall&hourly=temperature_2m,apparent_temperature,weather_code,wind_speed_10m,precipitation_probability&daily=weather_code,temperature_2m_max,temperature_2m_min,apparent_temperature_min,wind_speed_10m_max,wind_gusts_10m_max,precipitation_sum,snowfall_sum,precipitation_probability_max,sunrise,sunset&timezone=Asia%2FIrkutsk&forecast_days=16"

.field static final TEAL:I = -0xff8b88

.field static final WHITE:I = -0x1


# instance fields
.field bar:Landroid/widget/LinearLayout;

.field cache:Landroid/content/SharedPreferences;

.field cachedAt:J

.field card:Landroid/widget/LinearLayout;

.field climate:Landroid/widget/LinearLayout;

.field climateData:Lorg/json/JSONObject;

.field data:Lorg/json/JSONObject;

.field dead:Z

.field error:Ljava/lang/String;

.field forecast:Landroid/widget/LinearLayout;

.field heading:Landroid/widget/TextView;

.field lang:I

.field loading:Z

.field main:Landroid/widget/LinearLayout;

.field network:Ljava/util/concurrent/ExecutorService;

.field place:I

.field refresh:Landroid/widget/TextView;

.field request:I

.field scroll:Landroid/widget/ScrollView;

.field showClimate:Z

.field status:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 21
    const/4 v0, 0x2

    new-array v1, v0, [D

    fill-array-data v1, :array_0

    new-array v2, v0, [D

    fill-array-data v2, :array_1

    new-array v0, v0, [D

    fill-array-data v0, :array_2

    filled-new-array {v1, v2, v0}, [[D

    move-result-object v0

    sput-object v0, Lcom/baikal/offline/WeatherActivity;->COORDS:[[D

    .line 22
    const-string v0, "Irkutsk"

    const-string v1, "\u0418\u0440\u043a\u0443\u0442\u0441\u043a"

    const-string v2, "\u4f0a\u5c14\u5e93\u8328\u514b"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "Listvyanka"

    const-string v2, "\u041b\u0438\u0441\u0442\u0432\u044f\u043d\u043a\u0430"

    const-string v3, "\u5229\u65af\u7279\u7ef4\u626c\u5361"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "Khuzhir (Olkhon)"

    const-string v3, "\u0425\u0443\u0436\u0438\u0440 (\u041e\u043b\u044c\u0445\u043e\u043d)"

    const-string v4, "\u80e1\u65e5\u5c14\uff08\u5965\u5229\u6d2a\u5c9b\uff09"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/baikal/offline/WeatherActivity;->NAMES:[[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 8
        0x404a249ba5e353f8L    # 52.286
        0x405a11eb851eb852L    # 104.28
    .end array-data

    :array_1
    .array-data 8
        0x4049eccccccccccdL    # 51.85
        0x405a37ae147ae148L    # 104.87
    .end array-data

    :array_2
    .array-data 8
        0x404a9851eb851eb8L    # 53.19
        0x405ad5c28f5c28f6L    # 107.34
    .end array-data
.end method

.method public constructor <init>()V
    .locals 3

    .line 17
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 23
    const/4 v0, 0x0

    iput v0, p0, Lcom/baikal/offline/WeatherActivity;->lang:I

    iput v0, p0, Lcom/baikal/offline/WeatherActivity;->place:I

    iput v0, p0, Lcom/baikal/offline/WeatherActivity;->request:I

    .line 25
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/baikal/offline/WeatherActivity;->network:Ljava/util/concurrent/ExecutorService;

    .line 30
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/baikal/offline/WeatherActivity;->cachedAt:J

    .line 31
    iput-boolean v0, p0, Lcom/baikal/offline/WeatherActivity;->dead:Z

    iput-boolean v0, p0, Lcom/baikal/offline/WeatherActivity;->loading:Z

    iput-boolean v0, p0, Lcom/baikal/offline/WeatherActivity;->showClimate:Z

    .line 32
    const-string v0, ""

    iput-object v0, p0, Lcom/baikal/offline/WeatherActivity;->error:Ljava/lang/String;

    .line 17
    return-void
.end method

.method static synthetic lambda$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 40
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$1(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 3

    .line 53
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

.method static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v2, 0x2000

    :try_start_1
    new-array v2, v2, [B

    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p0, :cond_0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_0
    return-object v2

    :cond_1
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    add-int/2addr v4, v3

    const v5, 0x2dc6c0

    if-gt v4, v5, :cond_2

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Response size"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception v0

    :try_start_5
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v1

    if-nez v0, :cond_3

    move-object v0, v1

    goto :goto_1

    :cond_3
    if-eq v0, v1, :cond_4

    :try_start_6
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :catchall_2
    move-exception p0

    goto :goto_2

    :cond_4
    :goto_1
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_5
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_2
    if-eqz v0, :cond_7

    if-eq v0, p0, :cond_6

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    move-object p0, v0

    :cond_7
    throw p0
.end method


# virtual methods
.method add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V
    .locals 1

    .line 41
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    if-gez p3, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result p3

    :goto_0
    if-gez p4, :cond_1

    goto :goto_1

    :cond_1
    int-to-float p4, p4

    invoke-virtual {p0, p4}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result p4

    :goto_1
    invoke-direct {v0, p3, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    int-to-float p3, p6

    invoke-virtual {p0, p3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method bg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 35
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p2

    invoke-virtual {p0, p1}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method block(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    .line 42
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method bold(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 0

    .line 37
    invoke-virtual {p0, p1, p2, p3}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x0

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-object p1
.end method

.method build()V
    .locals 14

    .line 52
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/WeatherActivity;->main:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->main:Landroid/widget/LinearLayout;

    const v1, -0xe0c11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 53
    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->main:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 54
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, -0xe7c4b9

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p0, v1}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {p0, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {p0, v4}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 55
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda6;-><init>(Lcom/baikal/offline/WeatherActivity;)V

    const-string v3, "\u2039"

    const v5, -0xcea99b

    const/4 v13, -0x1

    invoke-virtual {p0, v3, v5, v13, v2}, Lcom/baikal/offline/WeatherActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v11, 0x0

    const/16 v12, 0x9

    const/16 v9, 0x28

    const/16 v10, 0x28

    move-object v6, p0

    move-object v7, v1

    invoke-virtual/range {v6 .. v12}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 56
    const-string v2, "BAIKAL WEATHER"

    const-string v3, "\u041f\u041e\u0413\u041e\u0414\u0410 \u0411\u0410\u0419\u041a\u0410\u041b\u0410"

    const-string v5, "\u8d1d\u52a0\u5c14\u6e56\u5929\u6c14"

    invoke-virtual {p0, v5, v2, v3}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {p0, v2, v3, v13}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/baikal/offline/WeatherActivity;->heading:Landroid/widget/TextView;

    iget-object v8, p0, Lcom/baikal/offline/WeatherActivity;->heading:Landroid/widget/TextView;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x2a

    invoke-virtual/range {v6 .. v12}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 57
    const-string v1, "Forecast \u00b7 online  |  Climate \u00b7 offline"

    const-string v2, "\u041f\u0440\u043e\u0433\u043d\u043e\u0437 \u00b7 \u043e\u043d\u043b\u0430\u0439\u043d  |  \u041a\u043b\u0438\u043c\u0430\u0442 \u00b7 \u043e\u0444\u043b\u0430\u0439\u043d"

    const-string v3, "\u5929\u6c14\u9884\u62a5 \u00b7 \u5728\u7ebf  |  \u6c14\u5019\u5e38\u5e74\u503c \u00b7 \u79bb\u7ebf"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, -0x472623

    invoke-virtual {p0, v1, v4, v2}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/baikal/offline/WeatherActivity;->main:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 58
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/WeatherActivity;->bar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v4}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

    invoke-virtual {p0, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {p0, v5}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->main:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/baikal/offline/WeatherActivity;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->refreshTabs()V

    .line 59
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p0, v4}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {p0, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v5

    invoke-virtual {p0, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v1, Landroid/widget/Spinner;

    invoke-direct {v1, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/String;

    move v5, v12

    :goto_0
    if-lt v5, v2, :cond_0

    new-instance v2, Landroid/widget/ArrayAdapter;

    const v5, 0x1090009

    invoke-direct {v2, p0, v5, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    iget v2, p0, Lcom/baikal/offline/WeatherActivity;->place:I

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x6

    const/4 v8, 0x0

    const/16 v9, 0x2a

    move-object v5, p0

    move-object v6, v0

    move-object v7, v1

    invoke-virtual/range {v5 .. v11}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 60
    const-string v2, "Refresh"

    const-string v3, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c"

    const-string v5, "\u5237\u65b0"

    invoke-virtual {p0, v5, v2, v3}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda7;-><init>(Lcom/baikal/offline/WeatherActivity;)V

    const v5, -0xff8b88

    invoke-virtual {p0, v2, v5, v13, v3}, Lcom/baikal/offline/WeatherActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/baikal/offline/WeatherActivity;->refresh:Landroid/widget/TextView;

    iget-object v7, p0, Lcom/baikal/offline/WeatherActivity;->refresh:Landroid/widget/TextView;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, -0x2

    const/16 v9, 0x28

    move-object v5, p0

    invoke-virtual/range {v5 .. v11}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    iget-object v2, p0, Lcom/baikal/offline/WeatherActivity;->main:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    const-string v0, ""

    const v2, -0xa68b85

    invoke-virtual {p0, v0, v4, v2}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/WeatherActivity;->status:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->status:Landroid/widget/TextView;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {p0, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {p0, v5}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v6

    invoke-virtual {p0, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v7

    invoke-virtual {v0, v3, v6, v2, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->main:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/baikal/offline/WeatherActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/baikal/offline/WeatherActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v4}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {p0, v5}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->main:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/baikal/offline/WeatherActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v13, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->main:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/WeatherActivity;->setContentView(Landroid/view/View;)V

    .line 63
    new-instance v0, Lcom/baikal/offline/WeatherActivity$1;

    invoke-direct {v0, p0}, Lcom/baikal/offline/WeatherActivity$1;-><init>(Lcom/baikal/offline/WeatherActivity;)V

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 64
    return-void

    .line 59
    :cond_0
    sget-object v6, Lcom/baikal/offline/WeatherActivity;->NAMES:[[Ljava/lang/String;

    aget-object v6, v6, v5

    iget v7, p0, Lcom/baikal/offline/WeatherActivity;->lang:I

    aget-object v6, v6, v7

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0
.end method

.method button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 2

    .line 40
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p0, p1, v0, p3}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/16 p3, 0xa

    invoke-virtual {p0, p2, p3}, Lcom/baikal/offline/WeatherActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p2, 0x41200000    # 10.0f

    invoke-virtual {p0, p2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result p3

    const/high16 v0, 0x41100000    # 9.0f

    invoke-virtual {p0, v0}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    invoke-virtual {p0, p2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result p2

    invoke-virtual {p0, v0}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v0

    invoke-virtual {p1, p3, v1, p2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p2, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda0;

    invoke-direct {p2, p4}, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method clock(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 100
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    const/16 v0, 0xb

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "\u2014"

    :goto_0
    return-object p1
.end method

.method code(Lorg/json/JSONObject;Ljava/lang/String;I)I
    .locals 0

    .line 98
    invoke-virtual {p0, p1, p2, p3}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    double-to-int p1, p1

    :goto_0
    return p1
.end method

.method column()Landroid/widget/LinearLayout;
    .locals 2

    .line 39
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method condition(I)Ljava/lang/String;
    .locals 2

    .line 103
    sparse-switch p1, :sswitch_data_0

    const-string p1, "\u2014"

    return-object p1

    :sswitch_0
    const-string p1, "Thunderstorm"

    const-string v0, "\u0413\u0440\u043e\u0437\u0430"

    const-string v1, "\u96f7\u66b4"

    :goto_0
    invoke-virtual {p0, v1, p1, v0}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_1
    const-string p1, "Snow showers"

    const-string v0, "\u0421\u043d\u0435\u0436\u043d\u044b\u0435 \u0437\u0430\u0440\u044f\u0434\u044b"

    const-string v1, "\u9635\u96ea"

    goto :goto_0

    :sswitch_2
    const-string p1, "Rain showers"

    const-string v0, "\u041b\u0438\u0432\u043d\u0438"

    const-string v1, "\u9635\u96e8"

    goto :goto_0

    :sswitch_3
    const-string p1, "Snow"

    const-string v0, "\u0421\u043d\u0435\u0433"

    const-string v1, "\u964d\u96ea"

    goto :goto_0

    :sswitch_4
    const-string p1, "Freezing rain"

    const-string v0, "\u041b\u0435\u0434\u044f\u043d\u043e\u0439 \u0434\u043e\u0436\u0434\u044c"

    const-string v1, "\u51bb\u96e8"

    goto :goto_0

    :sswitch_5
    const-string p1, "Rain"

    const-string v0, "\u0414\u043e\u0436\u0434\u044c"

    const-string v1, "\u964d\u96e8"

    goto :goto_0

    :sswitch_6
    const-string p1, "Freezing drizzle"

    const-string v0, "\u041f\u0435\u0440\u0435\u043e\u0445\u043b\u0430\u0436\u0434\u0451\u043d\u043d\u0430\u044f \u043c\u043e\u0440\u043e\u0441\u044c"

    const-string v1, "\u51bb\u6bdb\u6bdb\u96e8"

    goto :goto_0

    :sswitch_7
    const-string p1, "Drizzle"

    const-string v0, "\u041c\u043e\u0440\u043e\u0441\u044c"

    const-string v1, "\u6bdb\u6bdb\u96e8"

    goto :goto_0

    :sswitch_8
    const-string p1, "Fog / rime"

    const-string v0, "\u0422\u0443\u043c\u0430\u043d / \u0438\u0437\u043c\u043e\u0440\u043e\u0437\u044c"

    const-string v1, "\u96fe / \u96fe\u51c7"

    goto :goto_0

    :sswitch_9
    const-string p1, "Overcast"

    const-string v0, "\u041f\u0430\u0441\u043c\u0443\u0440\u043d\u043e"

    const-string v1, "\u9634\u5929"

    goto :goto_0

    :sswitch_a
    const-string p1, "Partly cloudy"

    const-string v0, "\u041f\u0435\u0440\u0435\u043c\u0435\u043d\u043d\u0430\u044f \u043e\u0431\u043b\u0430\u0447\u043d\u043e\u0441\u0442\u044c"

    const-string v1, "\u5c40\u90e8\u591a\u4e91"

    goto :goto_0

    :sswitch_b
    const-string p1, "Mostly clear"

    const-string v0, "\u041c\u0430\u043b\u043e\u043e\u0431\u043b\u0430\u0447\u043d\u043e"

    const-string v1, "\u5927\u81f4\u6674\u6717"

    goto :goto_0

    :sswitch_c
    const-string p1, "Clear"

    const-string v0, "\u042f\u0441\u043d\u043e"

    const-string v1, "\u6674"

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_c
        0x1 -> :sswitch_b
        0x2 -> :sswitch_a
        0x3 -> :sswitch_9
        0x2d -> :sswitch_8
        0x30 -> :sswitch_8
        0x33 -> :sswitch_7
        0x35 -> :sswitch_7
        0x37 -> :sswitch_7
        0x38 -> :sswitch_6
        0x39 -> :sswitch_6
        0x3d -> :sswitch_5
        0x3f -> :sswitch_5
        0x41 -> :sswitch_5
        0x42 -> :sswitch_4
        0x43 -> :sswitch_4
        0x47 -> :sswitch_3
        0x49 -> :sswitch_3
        0x4b -> :sswitch_3
        0x4d -> :sswitch_3
        0x50 -> :sswitch_2
        0x51 -> :sswitch_2
        0x52 -> :sswitch_2
        0x55 -> :sswitch_1
        0x56 -> :sswitch_1
        0x5f -> :sswitch_0
        0x60 -> :sswitch_0
        0x63 -> :sswitch_0
    .end sparse-switch
.end method

.method day(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 101
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_0

    const/4 v0, 0x5

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "\u2014"

    :goto_0
    return-object p1
.end method

.method dp(F)I
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method fetch(Z)V
    .locals 4

    .line 76
    iget-boolean v0, p0, Lcom/baikal/offline/WeatherActivity;->loading:Z

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    return-void

    .line 77
    :cond_0
    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/baikal/offline/WeatherActivity;->data:Lorg/json/JSONObject;

    if-eqz p1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/baikal/offline/WeatherActivity;->cachedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-ltz p1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/baikal/offline/WeatherActivity;->cachedAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x124f80

    cmp-long p1, v0, v2

    if-gez p1, :cond_1

    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->render()V

    return-void

    .line 78
    :cond_1
    iget p1, p0, Lcom/baikal/offline/WeatherActivity;->place:I

    iget v0, p0, Lcom/baikal/offline/WeatherActivity;->request:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/baikal/offline/WeatherActivity;->request:I

    iput-boolean v1, p0, Lcom/baikal/offline/WeatherActivity;->loading:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/baikal/offline/WeatherActivity;->error:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->render()V

    .line 79
    iget-object v1, p0, Lcom/baikal/offline/WeatherActivity;->network:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v0}, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda1;-><init>(Lcom/baikal/offline/WeatherActivity;II)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 91
    return-void
.end method

.method icon(I)Ljava/lang/String;
    .locals 1

    .line 105
    if-nez p1, :cond_0

    const-string p1, "\u2600"

    return-object p1

    :cond_0
    const/4 v0, 0x1

    if-eq p1, v0, :cond_a

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    goto :goto_2

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    const-string p1, "\u2601"

    return-object p1

    :cond_2
    const/16 v0, 0x2d

    if-eq p1, v0, :cond_9

    const/16 v0, 0x30

    if-ne p1, v0, :cond_3

    goto :goto_1

    :cond_3
    const/16 v0, 0x47

    if-lt p1, v0, :cond_4

    const/16 v0, 0x4d

    if-le p1, v0, :cond_8

    :cond_4
    const/16 v0, 0x55

    if-eq p1, v0, :cond_8

    const/16 v0, 0x56

    if-ne p1, v0, :cond_5

    goto :goto_0

    :cond_5
    const/16 v0, 0x5f

    if-lt p1, v0, :cond_6

    const-string p1, "\u26a1"

    return-object p1

    :cond_6
    const/16 v0, 0x33

    if-lt p1, v0, :cond_7

    const-string p1, "\u2602"

    return-object p1

    :cond_7
    const-string p1, "\u00b7"

    return-object p1

    :cond_8
    :goto_0
    const-string p1, "\u2744"

    return-object p1

    :cond_9
    :goto_1
    const-string p1, "\u224b"

    return-object p1

    :cond_a
    :goto_2
    const-string p1, "\u26c5"

    return-object p1
.end method

.method synthetic lambda$2$com-baikal-offline-WeatherActivity()V
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->finish()V

    return-void
.end method

.method synthetic lambda$3$com-baikal-offline-WeatherActivity()V
    .locals 1

    .line 60
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/baikal/offline/WeatherActivity;->fetch(Z)V

    return-void
.end method

.method synthetic lambda$4$com-baikal-offline-WeatherActivity()V
    .locals 1

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/baikal/offline/WeatherActivity;->showClimate:Z

    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->refreshTabs()V

    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->render()V

    return-void
.end method

.method synthetic lambda$5$com-baikal-offline-WeatherActivity()V
    .locals 1

    .line 67
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/baikal/offline/WeatherActivity;->showClimate:Z

    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->refreshTabs()V

    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->render()V

    return-void
.end method

.method synthetic lambda$6$com-baikal-offline-WeatherActivity(II)V
    .locals 11

    .line 80
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 82
    const/4 v3, 0x0

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "https://api.open-meteo.com/v1/forecast?"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "latitude=%.3f&longitude=%.3f"

    sget-object v7, Lcom/baikal/offline/WeatherActivity;->COORDS:[[D

    aget-object v7, v7, p1

    const/4 v8, 0x0

    aget-wide v9, v7, v8

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    sget-object v8, Lcom/baikal/offline/WeatherActivity;->COORDS:[[D

    aget-object v8, v8, p1

    const/4 v9, 0x1

    aget-wide v9, v8, v9

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "&current=temperature_2m,apparent_temperature,relative_humidity_2m,weather_code,wind_speed_10m,wind_gusts_10m,wind_direction_10m,snowfall&hourly=temperature_2m,apparent_temperature,weather_code,wind_speed_10m,precipitation_probability&daily=weather_code,temperature_2m_max,temperature_2m_min,apparent_temperature_min,wind_speed_10m_max,wind_gusts_10m_max,precipitation_sum,snowfall_sum,precipitation_probability_max,sunrise,sunset&timezone=Asia%2FIrkutsk&forecast_days=16"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 83
    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v0, 0x2ee0

    :try_start_1
    invoke-virtual {v5, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x4650

    invoke-virtual {v5, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v0, "Accept"

    const-string v6, "application/json"

    invoke-virtual {v5, v0, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "User-Agent"

    const-string v6, "BaikalOffline/1.1"

    invoke-virtual {v5, v0, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v6, 0xc8

    if-ne v0, v6, :cond_2

    .line 84
    new-instance v6, Lorg/json/JSONObject;

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/baikal/offline/WeatherActivity;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string v0, "error"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "current"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v0, "daily"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v0, "hourly"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 85
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 86
    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->cache:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "data_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v7, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "time_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 87
    if-eqz v5, :cond_0

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 88
    :cond_0
    move-wide v7, v1

    move-object v5, v3

    goto :goto_2

    .line 84
    :cond_1
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Incomplete forecast"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 87
    :catch_0
    move-exception v0

    goto :goto_0

    .line 83
    :cond_2
    :try_start_4
    new-instance v0, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "HTTP "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 87
    :catchall_0
    move-exception v0

    move-object v3, v5

    goto :goto_3

    :catch_1
    move-exception v0

    move-object v6, v3

    :goto_0
    move-object v3, v5

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    move-object v6, v3

    :goto_1
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 88
    :cond_3
    move-object v5, v0

    move-wide v7, v1

    .line 89
    :goto_2
    new-instance v0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;

    move-object v1, v0

    move-object v2, p0

    move v3, p2

    move v4, p1

    invoke-direct/range {v1 .. v8}, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;-><init>(Lcom/baikal/offline/WeatherActivity;IILjava/lang/String;Lorg/json/JSONObject;J)V

    invoke-virtual {p0, v0}, Lcom/baikal/offline/WeatherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 90
    return-void

    .line 87
    :goto_3
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    throw v0
.end method

.method synthetic lambda$7$com-baikal-offline-WeatherActivity(IILjava/lang/String;Lorg/json/JSONObject;J)V
    .locals 1

    .line 89
    iget-boolean v0, p0, Lcom/baikal/offline/WeatherActivity;->dead:Z

    if-nez v0, :cond_3

    iget v0, p0, Lcom/baikal/offline/WeatherActivity;->request:I

    if-ne p1, v0, :cond_3

    iget p1, p0, Lcom/baikal/offline/WeatherActivity;->place:I

    if-eq p2, p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/baikal/offline/WeatherActivity;->loading:Z

    const-string p1, ""

    if-nez p3, :cond_1

    if-eqz p4, :cond_1

    iput-object p4, p0, Lcom/baikal/offline/WeatherActivity;->data:Lorg/json/JSONObject;

    iput-wide p5, p0, Lcom/baikal/offline/WeatherActivity;->cachedAt:J

    iput-object p1, p0, Lcom/baikal/offline/WeatherActivity;->error:Ljava/lang/String;

    goto :goto_0

    :cond_1
    if-nez p3, :cond_2

    move-object p3, p1

    :cond_2
    iput-object p3, p0, Lcom/baikal/offline/WeatherActivity;->error:Ljava/lang/String;

    :goto_0
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->render()V

    :cond_3
    :goto_1
    return-void
.end method

.method synthetic lambda$8$com-baikal-offline-WeatherActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 156
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Lcom/baikal/offline/WeatherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void
.end method

.method link(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 156
    const/high16 v0, 0x41500000    # 13.0f

    const v1, -0xff8b88

    invoke-virtual {p0, p1, v0, v1}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v0

    or-int/lit8 v0, v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPaintFlags(I)V

    new-instance v0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p2}, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda8;-><init>(Lcom/baikal/offline/WeatherActivity;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method metric(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 106
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    const/high16 v0, 0x40e00000    # 7.0f

    invoke-virtual {p0, v0}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {p0, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v4

    invoke-virtual {p0, v0}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v0

    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {p0, v5}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v2, v1, v4, v0, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v0, -0x120c10

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/WeatherActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v0, -0xa68b85

    invoke-virtual {p0, p2, v3, v0}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p2, 0x41880000    # 17.0f

    const v0, -0xe7c4b9

    invoke-virtual {p0, p3, p2, v0}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x6

    const/4 v3, 0x0

    const/4 v4, -0x2

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    return-void
.end method

.method n(Lorg/json/JSONObject;Ljava/lang/String;)D
    .locals 2

    .line 96
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method n(Lorg/json/JSONObject;Ljava/lang/String;I)D
    .locals 2

    .line 97
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_0
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1, p3, v0, v1}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v0

    :goto_1
    return-wide v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 45
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "lang"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/baikal/offline/WeatherActivity;->lang:I

    const-string v0, "weather-cache"

    invoke-virtual {p0, v0, v2}, Lcom/baikal/offline/WeatherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/WeatherActivity;->cache:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->cache:Landroid/content/SharedPreferences;

    const-string v3, "place"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/baikal/offline/WeatherActivity;->place:I

    .line 46
    if-eqz p1, :cond_0

    iget v0, p0, Lcom/baikal/offline/WeatherActivity;->place:I

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/baikal/offline/WeatherActivity;->place:I

    const-string v0, "climate"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/baikal/offline/WeatherActivity;->showClimate:Z

    .line 47
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "irkutsk_climate.json"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/baikal/offline/WeatherActivity;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/baikal/offline/WeatherActivity;->climateData:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/baikal/offline/WeatherActivity;->climateData:Lorg/json/JSONObject;

    .line 48
    :goto_0
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->build()V

    iget p1, p0, Lcom/baikal/offline/WeatherActivity;->place:I

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/baikal/offline/WeatherActivity;->selectPlace(IZ)V

    .line 49
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 182
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/baikal/offline/WeatherActivity;->dead:Z

    iget v1, p0, Lcom/baikal/offline/WeatherActivity;->request:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/baikal/offline/WeatherActivity;->request:I

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->network:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 50
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "place"

    iget v1, p0, Lcom/baikal/offline/WeatherActivity;->place:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "climate"

    iget-boolean v1, p0, Lcom/baikal/offline/WeatherActivity;->showClimate:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;
    .locals 5

    .line 43
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p0, v1}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {p0, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    invoke-virtual {p0, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v1, -0x1

    const/16 v2, 0xf

    invoke-virtual {p0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p1, v0, p2}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-object v0
.end method

.method refreshTabs()V
    .locals 11

    .line 66
    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, p0, Lcom/baikal/offline/WeatherActivity;->bar:Landroid/widget/LinearLayout;

    const-string v0, "Weather & forecast"

    const-string v2, "\u041f\u0440\u043e\u0433\u043d\u043e\u0437"

    const-string v3, "\u5b9e\u65f6\u4e0e\u9884\u62a5"

    invoke-virtual {p0, v3, v0, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v2, p0, Lcom/baikal/offline/WeatherActivity;->showClimate:Z

    const v7, -0x23171b

    const v8, -0xff8b88

    if-eqz v2, :cond_0

    move v2, v7

    goto :goto_0

    :cond_0
    move v2, v8

    :goto_0
    iget-boolean v3, p0, Lcom/baikal/offline/WeatherActivity;->showClimate:Z

    const v9, -0xe7c4b9

    const/4 v10, -0x1

    if-eqz v3, :cond_1

    move v3, v9

    goto :goto_1

    :cond_1
    move v3, v10

    :goto_1
    new-instance v4, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda2;-><init>(Lcom/baikal/offline/WeatherActivity;)V

    invoke-virtual {p0, v0, v2, v3, v4}, Lcom/baikal/offline/WeatherActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x7

    const/4 v3, 0x0

    const/16 v4, 0x28

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 67
    iget-object v1, p0, Lcom/baikal/offline/WeatherActivity;->bar:Landroid/widget/LinearLayout;

    const-string v0, "Climate"

    const-string v2, "\u041a\u043b\u0438\u043c\u0430\u0442"

    const-string v3, "\u6c14\u5019\u8d44\u6599"

    invoke-virtual {p0, v3, v0, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v2, p0, Lcom/baikal/offline/WeatherActivity;->showClimate:Z

    if-eqz v2, :cond_2

    move v7, v8

    :cond_2
    iget-boolean v2, p0, Lcom/baikal/offline/WeatherActivity;->showClimate:Z

    if-eqz v2, :cond_3

    move v9, v10

    :cond_3
    new-instance v2, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda3;-><init>(Lcom/baikal/offline/WeatherActivity;)V

    invoke-virtual {p0, v0, v7, v9, v2}, Lcom/baikal/offline/WeatherActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x28

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 68
    return-void
.end method

.method render()V
    .locals 36

    .line 108
    move-object/from16 v7, p0

    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 109
    iget-boolean v0, v7, Lcom/baikal/offline/WeatherActivity;->showClimate:Z

    if-eqz v0, :cond_1

    .line 110
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->status:Landroid/widget/TextView;

    const-string v1, "Climate averages are not a daily forecast."

    const-string v2, "\u041a\u043b\u0438\u043c\u0430\u0442 \u2014 \u043c\u043d\u043e\u0433\u043e\u043b\u0435\u0442\u043d\u0438\u0435 \u0441\u0440\u0435\u0434\u043d\u0438\u0435, \u043d\u0435 \u043f\u0440\u043e\u0433\u043d\u043e\u0437."

    const-string v3, "\u6c14\u5019\u662f\u591a\u5e74\u5e73\u5747\u503c\uff0c\u4e0d\u662f\u67d0\u65e5\u9884\u62a5\u3002"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity;->renderClimate()V

    return-void

    .line 113
    :cond_1
    iget-boolean v0, v7, Lcom/baikal/offline/WeatherActivity;->loading:Z

    const-string v8, " "

    if-eqz v0, :cond_2

    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->status:Landroid/widget/TextView;

    const-string v1, "Refreshing online\u2026"

    const-string v2, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435\u2026"

    const-string v3, "\u6b63\u5728\u8054\u7f51\u5237\u65b0\u2026"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 114
    :cond_2
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->status:Landroid/widget/TextView;

    const-string v1, "Network unavailable; cached data only, if available."

    const-string v2, "\u041d\u0435\u0442 \u0441\u0435\u0442\u0438; \u043f\u043e\u043a\u0430\u0437\u0430\u043d \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d\u043d\u044b\u0439 \u043f\u0440\u043e\u0433\u043d\u043e\u0437, \u0435\u0441\u043b\u0438 \u0435\u0441\u0442\u044c."

    const-string v3, "\u8054\u7f51\u5931\u8d25\uff1b\u4ec5\u663e\u793a\u4e0a\u6b21\u7f13\u5b58\uff08\u82e5\u6709\uff09\u3002"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 115
    :cond_3
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->data:Lorg/json/JSONObject;

    if-eqz v0, :cond_4

    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Updated (local time)"

    const-string v3, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u043e (\u043c\u0435\u0441\u0442\u043d\u043e\u0435 \u0432\u0440\u0435\u043c\u044f)"

    const-string v4, "\u6700\u540e\u66f4\u65b0\uff08\u5f53\u5730\u65f6\u95f4\uff09"

    invoke-virtual {v7, v4, v2, v3}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v7, Lcom/baikal/offline/WeatherActivity;->cachedAt:J

    invoke-virtual {v7, v2, v3}, Lcom/baikal/offline/WeatherActivity;->stamp(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 116
    :cond_4
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->status:Landroid/widget/TextView;

    const-string v1, "Waiting for network"

    const-string v2, "\u041e\u0436\u0438\u0434\u0430\u043d\u0438\u0435 \u0441\u0435\u0442\u0438"

    const-string v3, "\u7b49\u5f85\u8054\u7f51\u66f4\u65b0"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    :goto_0
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->data:Lorg/json/JSONObject;

    const/16 v9, 0x8

    const/high16 v10, 0x41a00000    # 20.0f

    const v11, -0xa68b85

    const v12, -0xe7c4b9

    if-nez v0, :cond_5

    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v9}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "No forecast yet"

    const-string v2, "\u041f\u0440\u043e\u0433\u043d\u043e\u0437 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    const-string v3, "\u6682\u65e0\u5728\u7ebf\u5929\u6c14"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1, v10, v12}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Connect and refresh. Climate and map remain offline."

    const-string v2, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u0442\u0435\u0441\u044c \u0438 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0435. \u041a\u043b\u0438\u043c\u0430\u0442 \u0438 \u043a\u0430\u0440\u0442\u0430 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b \u043e\u0444\u043b\u0430\u0439\u043d."

    const-string v3, "\u8fde\u63a5\u7f51\u7edc\u540e\u70b9\u5237\u65b0\u3002\u6c14\u5019\u8d44\u6599\u548c\u5730\u56fe\u4e0d\u53d7\u5f71\u54cd\u3002"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v7, v1, v2, v11}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v0, v1, v9}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void

    .line 118
    :cond_5
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->data:Lorg/json/JSONObject;

    const-string v1, "current"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->data:Lorg/json/JSONObject;

    const-string v1, "daily"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->data:Lorg/json/JSONObject;

    const-string v1, "hourly"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    .line 119
    if-eqz v13, :cond_12

    if-eqz v14, :cond_12

    if-nez v15, :cond_6

    goto/16 :goto_a

    .line 120
    :cond_6
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    const/4 v1, 0x7

    invoke-virtual {v7, v0, v1}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v0, 0x10

    invoke-virtual {v7, v12, v0}, Lcom/baikal/offline/WeatherActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 121
    sget-object v0, Lcom/baikal/offline/WeatherActivity;->NAMES:[[Ljava/lang/String;

    iget v1, v7, Lcom/baikal/offline/WeatherActivity;->place:I

    aget-object v0, v0, v1

    iget v1, v7, Lcom/baikal/offline/WeatherActivity;->lang:I

    aget-object v0, v0, v1

    const/4 v5, -0x1

    invoke-virtual {v7, v0, v10, v5}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    const-string v4, "time"

    invoke-virtual {v13, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Current model conditions \u00b7 local time"

    const-string v2, "\u0422\u0435\u043a\u0443\u0449\u0430\u044f \u043c\u043e\u0434\u0435\u043b\u044c \u00b7 \u043c\u0435\u0441\u0442\u043d\u043e\u0435 \u0432\u0440\u0435\u043c\u044f"

    const-string v11, "\u6a21\u578b\u5f53\u524d\u5929\u6c14 \u00b7 \u5f53\u5730\u65f6\u95f4"

    invoke-virtual {v7, v11, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v7, v3}, Lcom/baikal/offline/WeatherActivity;->day(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v7, v3}, Lcom/baikal/offline/WeatherActivity;->clock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, -0x472623

    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {v7, v0, v11, v1}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v7, v6, v0, v1}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 123
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const-string v1, "weather_code"

    invoke-virtual {v13, v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const-string v11, "temperature_2m"

    invoke-virtual {v7, v13, v11}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v9

    const-string v11, "\u00b0C"

    const/4 v12, 0x1

    invoke-virtual {v7, v9, v10, v11, v12}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    const/high16 v10, 0x42400000    # 48.0f

    invoke-virtual {v7, v9, v10, v5}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    const/high16 v10, 0x3f800000    # 1.0f

    const/16 v19, 0x8

    const/16 v20, 0x0

    const/16 v21, 0x4b

    move v12, v0

    move-object/from16 v0, p0

    move-object/from16 v22, v1

    move-object v1, v2

    move-object/from16 v23, v2

    move-object v2, v9

    move-object v9, v3

    move/from16 v3, v20

    move-object/from16 v24, v4

    move/from16 v4, v21

    move v5, v10

    move-object v10, v6

    move/from16 v6, v19

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Lcom/baikal/offline/WeatherActivity;->icon(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v7, v12}, Lcom/baikal/offline/WeatherActivity;->condition(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v12, 0x41900000    # 18.0f

    const/4 v6, -0x1

    invoke-virtual {v7, v0, v12, v6}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/16 v5, 0x11

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v19, 0x0

    const/4 v3, -0x2

    const/4 v4, -0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v23

    move/from16 v5, v19

    move/from16 v6, v20

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    move-object/from16 v0, v23

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Feels like"

    const-string v2, "\u041e\u0449\u0443\u0449\u0430\u0435\u0442\u0441\u044f"

    const-string v3, "\u4f53\u611f\u6e29\u5ea6"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "apparent_temperature"

    invoke-virtual {v7, v13, v6}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v1

    const/4 v3, 0x1

    invoke-virtual {v7, v1, v2, v11, v3}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, -0x491c20

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v7, v0, v2, v1}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, v7, Lcom/baikal/offline/WeatherActivity;->cachedAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x6ddd00

    cmp-long v0, v0, v2

    const/high16 v5, 0x41500000    # 13.0f

    if-gtz v0, :cond_7

    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    :cond_7
    const-string v0, "Cached forecast \u00b7 not live"

    const-string v1, "\u041a\u044d\u0448 \u00b7 \u043d\u0435 \u0442\u0435\u043a\u0443\u0449\u0438\u0435 \u0434\u0430\u043d\u043d\u044b\u0435"

    const-string v2, "\u7f13\u5b58\u5929\u6c14 \u00b7 \u4e0d\u662f\u5b9e\u65f6\u5929\u6c14"

    invoke-virtual {v7, v2, v0, v1}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, -0x2f6f

    invoke-virtual {v7, v0, v5, v1}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v7, v10, v0, v1}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 127
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Wind"

    const-string v2, "\u0412\u0435\u0442\u0435\u0440"

    const-string v3, "\u98ce\u901f"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "wind_speed_10m"

    invoke-virtual {v7, v13, v2}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v2

    const-string v10, " km/h"

    const/4 v4, 0x1

    invoke-virtual {v7, v2, v3, v10, v4}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->metric(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Gusts"

    const-string v2, "\u041f\u043e\u0440\u044b\u0432\u044b"

    const-string v3, "\u9635\u98ce"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "wind_gusts_10m"

    invoke-virtual {v7, v13, v2}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v7, v2, v3, v10, v4}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->metric(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Humidity"

    const-string v2, "\u0412\u043b\u0430\u0436\u043d\u043e\u0441\u0442\u044c"

    const-string v3, "\u6e7f\u5ea6"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "relative_humidity_2m"

    invoke-virtual {v7, v13, v2}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v2

    const-string v4, "%"

    const/4 v12, 0x0

    invoke-virtual {v7, v2, v3, v4, v12}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->metric(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    const/16 v3, 0xa

    invoke-virtual {v7, v1, v0, v3}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 128
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    const/16 v2, 0x9

    invoke-virtual {v7, v0, v2}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Local sunrise / sunset"

    const-string v3, "\u0412\u043e\u0441\u0445\u043e\u0434 / \u0437\u0430\u043a\u0430\u0442"

    const-string v5, "\u5f53\u5730\u65e5\u51fa / \u65e5\u843d"

    invoke-virtual {v7, v5, v1, v3}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41700000    # 15.0f

    const v5, -0xe7c4b9

    invoke-virtual {v7, v1, v3, v5}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u2191 "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "sunrise"

    invoke-virtual {v7, v14, v3, v12}, Lcom/baikal/offline/WeatherActivity;->str(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Lcom/baikal/offline/WeatherActivity;->clock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "     \u2193 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "sunset"

    invoke-virtual {v7, v14, v3, v12}, Lcom/baikal/offline/WeatherActivity;->str(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Lcom/baikal/offline/WeatherActivity;->clock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v3, -0xff8b88

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {v7, v1, v5, v3}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    invoke-virtual {v7, v13, v6}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v26, -0x3fc7000000000000L    # -25.0

    cmpg-double v0, v0, v26

    if-lez v0, :cond_a

    const-string v0, "apparent_temperature_min"

    invoke-virtual {v7, v14, v0, v12}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v0

    const-wide/high16 v26, -0x3fc2000000000000L    # -30.0

    cmpg-double v0, v0, v26

    if-gtz v0, :cond_9

    goto :goto_1

    :cond_9
    const v5, -0xe7c4b9

    const/high16 v13, 0x41500000    # 13.0f

    goto :goto_2

    :cond_a
    :goto_1
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v2}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, -0xf28

    const/16 v3, 0xc

    invoke-virtual {v7, v1, v3}, Lcom/baikal/offline/WeatherActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v1, "Severe cold"

    const-string v3, "\u0421\u0438\u043b\u044c\u043d\u044b\u0439 \u043c\u043e\u0440\u043e\u0437"

    const-string v5, "\u4e25\u5bd2\u63d0\u793a"

    invoke-virtual {v7, v5, v1, v3}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41700000    # 15.0f

    const v5, -0xe7c4b9

    invoke-virtual {v7, v1, v3, v5}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Very low apparent temperature. Protect exposed skin and batteries; forecasts cannot establish ice safety."

    const-string v3, "\u041e\u0447\u0435\u043d\u044c \u043d\u0438\u0437\u043a\u0430\u044f \u043e\u0449\u0443\u0449\u0430\u0435\u043c\u0430\u044f \u0442\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430. \u0417\u0430\u0449\u0438\u0442\u0438\u0442\u0435 \u043a\u043e\u0436\u0443 \u0438 \u0431\u0430\u0442\u0430\u0440\u0435\u0438; \u043f\u0440\u043e\u0433\u043d\u043e\u0437 \u043d\u0435 \u0433\u0430\u0440\u0430\u043d\u0442\u0438\u0440\u0443\u0435\u0442 \u0431\u0435\u0437\u043e\u043f\u0430\u0441\u043d\u043e\u0441\u0442\u044c \u043b\u044c\u0434\u0430."

    const-string v13, "\u4f53\u611f\u6e29\u5ea6\u5f88\u4f4e\uff1b\u6ce8\u610f\u9632\u98ce\u4fdd\u6696\u3001\u88f8\u9732\u76ae\u80a4\u548c\u7535\u6c60\u7eed\u822a\u3002\u9884\u62a5\u4e0d\u80fd\u5224\u65ad\u51b0\u9762\u662f\u5426\u5b89\u5168\u3002"

    invoke-virtual {v7, v13, v1, v3}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v13, 0x41500000    # 13.0f

    invoke-virtual {v7, v1, v13, v5}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    :goto_2
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    const/16 v1, 0xa

    invoke-virtual {v7, v0, v1}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v3

    const-string v0, "Next 24 hours"

    const-string v1, "\u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0435 24 \u0447\u0430\u0441\u0430"

    const-string v2, "\u672a\u6765 24 \u5c0f\u65f6"

    invoke-virtual {v7, v2, v0, v1}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {v7, v0, v1, v5}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    new-instance v5, Landroid/widget/HorizontalScrollView;

    invoke-direct {v5, v7}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v12}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    move-object/from16 v1, v24

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 132
    move-object/from16 v21, v5

    const-string v5, "\u00b0"

    if-eqz v0, :cond_e

    move-object/from16 v23, v3

    move v3, v12

    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v3, v13, :cond_c

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v13

    if-ltz v13, :cond_b

    goto :goto_4

    :cond_b
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_c
    :goto_4
    move v9, v3

    :goto_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v13

    add-int/lit8 v12, v3, 0x18

    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-lt v9, v12, :cond_d

    move-object/from16 v31, v2

    move-object/from16 v33, v4

    move-object/from16 v35, v5

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    move-object/from16 v34, v21

    move-object/from16 v13, v22

    move-object/from16 v32, v23

    move-object v10, v1

    goto/16 :goto_6

    .line 133
    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v12

    const/high16 v13, 0x40a00000    # 5.0f

    invoke-virtual {v7, v13}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v13

    move-object/from16 v26, v1

    const/high16 v1, 0x41100000    # 9.0f

    invoke-virtual {v7, v1}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    move/from16 v27, v3

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {v7, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    move-object/from16 v28, v10

    const/high16 v10, 0x41100000    # 9.0f

    invoke-virtual {v7, v10}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v10

    invoke-virtual {v12, v13, v1, v3, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, -0x120c10

    const/16 v3, 0xa

    invoke-virtual {v7, v1, v3}, Lcom/baikal/offline/WeatherActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 134
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Lcom/baikal/offline/WeatherActivity;->clock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v10, 0x41400000    # 12.0f

    const v13, -0xa68b85

    invoke-virtual {v7, v1, v10, v13}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/16 v10, 0x11

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    move-object/from16 v13, v22

    invoke-virtual {v7, v15, v13, v9}, Lcom/baikal/offline/WeatherActivity;->code(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v7, v1}, Lcom/baikal/offline/WeatherActivity;->icon(I)Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41b80000    # 23.0f

    move-object/from16 v22, v0

    const v0, -0xff8b88

    invoke-virtual {v7, v1, v3, v0}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    const-string v0, "temperature_2m"

    invoke-virtual {v7, v15, v0, v9}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v0

    const/4 v3, 0x0

    invoke-virtual {v7, v0, v1, v5, v3}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41900000    # 18.0f

    const v3, -0xe7c4b9

    invoke-virtual {v7, v0, v1, v3}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Feels"

    const-string v3, "\u041e\u0449."

    const-string v10, "\u4f53\u611f"

    invoke-virtual {v7, v10, v1, v3}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v29, v11

    invoke-virtual {v7, v15, v6, v9}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v10

    const/4 v1, 0x0

    invoke-virtual {v7, v10, v11, v5, v1}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x41300000    # 11.0f

    const v10, -0xa68b85

    invoke-virtual {v7, v0, v3, v10}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/16 v11, 0x11

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    const-string v0, "precipitation_probability"

    move-object/from16 v25, v12

    invoke-virtual {v7, v15, v0, v9}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v11

    invoke-virtual {v7, v11, v12, v4, v1}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0, v3, v10}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/16 v10, 0x11

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v3, v25

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v11, 0x0

    const/4 v12, 0x6

    const/16 v25, 0x54

    const/16 v30, -0x2

    move-object/from16 v0, p0

    move-object/from16 v10, v26

    move-object v1, v2

    move-object/from16 v31, v2

    move-object v2, v3

    move-object/from16 v32, v23

    move/from16 v17, v27

    move/from16 v3, v25

    move-object/from16 v33, v4

    move/from16 v4, v30

    move-object/from16 v35, v5

    move-object/from16 v34, v21

    move v5, v11

    move-object v11, v6

    move v6, v12

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 132
    add-int/lit8 v9, v9, 0x1

    move-object v1, v10

    move-object v6, v11

    move/from16 v3, v17

    move-object/from16 v0, v22

    move-object/from16 v10, v28

    move-object/from16 v11, v29

    move-object/from16 v2, v31

    move-object/from16 v4, v33

    move-object/from16 v5, v35

    const/4 v12, 0x0

    move-object/from16 v22, v13

    goto/16 :goto_5

    :cond_e
    move-object/from16 v31, v2

    move-object/from16 v32, v3

    move-object/from16 v33, v4

    move-object/from16 v35, v5

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    move-object/from16 v34, v21

    move-object/from16 v13, v22

    move-object v10, v1

    .line 140
    :goto_6
    move-object/from16 v1, v31

    move-object/from16 v0, v34

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    move-object/from16 v1, v32

    const/16 v2, 0x9

    invoke-virtual {v7, v1, v0, v2}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 141
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    const/16 v8, 0xa

    invoke-virtual {v7, v0, v8}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v9

    const-string v0, "16-day outlook"

    const-string v1, "\u041f\u0440\u043e\u0433\u043d\u043e\u0437 \u043d\u0430 16 \u0434\u043d\u0435\u0439"

    const-string v2, "16 \u5929\u9884\u62a5"

    invoke-virtual {v7, v2, v0, v1}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41900000    # 18.0f

    const v2, -0xe7c4b9

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    const-string v0, "Long-range forecasts are less certain; refresh nearer departure."

    const-string v1, "\u0414\u0430\u043b\u044c\u043d\u0438\u0439 \u043f\u0440\u043e\u0433\u043d\u043e\u0437 \u043c\u0435\u043d\u0435\u0435 \u0442\u043e\u0447\u0435\u043d; \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 \u0431\u043b\u0438\u0436\u0435 \u043a \u043f\u043e\u0435\u0437\u0434\u043a\u0435."

    const-string v2, "\u8fdc\u671f\u9884\u6d4b\u4e0d\u786e\u5b9a\u6027\u8f83\u5927\uff0c\u8bf7\u63a5\u8fd1\u51fa\u53d1\u65e5\u671f\u65f6\u5237\u65b0\u3002"

    invoke-virtual {v7, v2, v0, v1}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    const v2, -0xa68b85

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v7, v9, v0, v1}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 143
    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    if-eqz v10, :cond_11

    const/4 v11, 0x0

    :goto_7
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lt v11, v0, :cond_f

    goto/16 :goto_9

    .line 144
    :cond_f
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v12

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v0

    const/high16 v15, 0x41300000    # 11.0f

    invoke-virtual {v7, v15}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v7, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    invoke-virtual {v12, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-virtual {v7, v14, v13, v11}, Lcom/baikal/offline/WeatherActivity;->code(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v5

    .line 145
    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/baikal/offline/WeatherActivity;->day(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41600000    # 14.0f

    const v2, -0xe7c4b9

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    const/16 v16, 0x0

    const/16 v17, 0x2

    const/16 v4, 0x39

    const/16 v19, 0x1e

    move-object/from16 v0, p0

    move-object v1, v6

    move-object v2, v3

    move v3, v4

    move/from16 v4, v19

    move v15, v5

    move/from16 v5, v16

    move-object/from16 v16, v6

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Lcom/baikal/offline/WeatherActivity;->icon(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v7, v15}, Lcom/baikal/offline/WeatherActivity;->condition(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, -0xa68b85

    const/high16 v15, 0x41500000    # 13.0f

    invoke-virtual {v7, v0, v15, v1}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x4

    const/4 v3, 0x0

    const/16 v4, 0x1e

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "temperature_2m_min"

    invoke-virtual {v7, v14, v1, v11}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v1

    move-object/from16 v6, v35

    const/4 v3, 0x0

    invoke-virtual {v7, v1, v2, v6, v3}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "temperature_2m_max"

    invoke-virtual {v7, v14, v1, v11}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v1

    invoke-virtual {v7, v1, v2, v6, v3}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41800000    # 16.0f

    const v5, -0xe7c4b9

    invoke-virtual {v7, v0, v1, v5}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v3, -0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move/from16 v19, v5

    move/from16 v5, v17

    move-object/from16 v17, v6

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    move-object/from16 v0, v16

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Feels min "

    const-string v2, "\u041e\u0449. \u043c\u0438\u043d. "

    const-string v3, "\u6700\u4f4e\u4f53\u611f "

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "apparent_temperature_min"

    invoke-virtual {v7, v14, v1, v11}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v1

    move-object/from16 v3, v29

    const/4 v4, 0x0

    invoke-virtual {v7, v1, v2, v3, v4}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   \u00b7   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Gusts "

    const-string v2, "\u041f\u043e\u0440\u044b\u0432\u044b "

    const-string v5, "\u9635\u98ce "

    invoke-virtual {v7, v5, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "wind_gusts_10m_max"

    invoke-virtual {v7, v14, v1, v11}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v1

    move-object/from16 v5, v28

    invoke-virtual {v7, v1, v2, v5, v4}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 149
    const/high16 v1, 0x41400000    # 12.0f

    const v2, -0xa68b85

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Snow "

    const-string v2, "\u0421\u043d\u0435\u0433 "

    const-string v4, "\u964d\u96ea "

    invoke-virtual {v7, v4, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "snowfall_sum"

    invoke-virtual {v7, v14, v1, v11}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v1

    const-string v4, " cm"

    const/4 v6, 0x1

    invoke-virtual {v7, v1, v2, v4, v6}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   \u00b7   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Precip. "

    const-string v2, "\u041e\u0441\u0430\u0434\u043a\u0438 "

    const-string v4, "\u964d\u6c34 "

    invoke-virtual {v7, v4, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "precipitation_sum"

    invoke-virtual {v7, v14, v1, v11}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v1

    const-string v4, " mm"

    const/4 v6, 0x1

    invoke-virtual {v7, v1, v2, v4, v6}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   \u00b7   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "precipitation_probability_max"

    invoke-virtual {v7, v14, v1, v11}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;I)D

    move-result-wide v1

    move-object/from16 v4, v33

    const/4 v6, 0x0

    invoke-virtual {v7, v1, v2, v4, v6}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    const v2, -0xa68b85

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    if-lez v11, :cond_10

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, -0x1a151a

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v7, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    const/4 v6, -0x1

    invoke-direct {v1, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    :cond_10
    const/4 v6, -0x1

    :goto_8
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v29, v3

    move-object/from16 v33, v4

    move-object/from16 v28, v5

    move-object/from16 v35, v17

    goto/16 :goto_7

    .line 153
    :cond_11
    :goto_9
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v8}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Source: Open-Meteo multi-model forecast; current values are model estimates, not station observations. Only fixed town coordinates are requested, never your GPS position."

    const-string v2, "\u0418\u0441\u0442\u043e\u0447\u043d\u0438\u043a: Open-Meteo; \u0442\u0435\u043a\u0443\u0449\u0438\u0435 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u044f \u043c\u043e\u0434\u0435\u043b\u0438, \u043d\u0435 \u043d\u0430\u0431\u043b\u044e\u0434\u0435\u043d\u0438\u044f \u0441\u0442\u0430\u043d\u0446\u0438\u0438. \u0417\u0430\u043f\u0440\u0430\u0448\u0438\u0432\u0430\u044e\u0442\u0441\u044f \u0444\u0438\u043a\u0441\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u044b\u0435 \u043a\u043e\u043e\u0440\u0434\u0438\u043d\u0430\u0442\u044b \u0433\u043e\u0440\u043e\u0434\u0430, \u043d\u0435 GPS \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044f."

    const-string v3, "\u5929\u6c14\u6765\u6e90\uff1aOpen-Meteo \u591a\u6a21\u578b\u9884\u62a5\uff1b\u5f53\u524d\u503c\u662f\u6a21\u578b\u4f30\u8ba1\uff0c\u975e\u73b0\u573a\u6c14\u8c61\u7ad9\u5b9e\u6d4b\u3002\u4ec5\u83b7\u53d6\u6240\u9009\u57ce\u9547\u56fa\u5b9a\u5750\u6807\u7684\u5929\u6c14\uff0c\u4e0d\u4e0a\u4f20\u4f60\u7684 GPS \u4f4d\u7f6e\u3002"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0xa68b85

    invoke-virtual {v7, v1, v2, v3}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    const-string v1, "open-meteo.com"

    const-string v2, "https://open-meteo.com/en/docs"

    invoke-virtual {v7, v1, v2}, Lcom/baikal/offline/WeatherActivity;->link(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 155
    return-void

    .line 119
    :cond_12
    :goto_a
    return-void
.end method

.method renderClimate()V
    .locals 20

    .line 158
    move-object/from16 v7, p0

    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    const/16 v1, 0x9

    invoke-virtual {v7, v0, v1}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Irkutsk climate normals"

    const-string v2, "\u041a\u043b\u0438\u043c\u0430\u0442 \u0418\u0440\u043a\u0443\u0442\u0441\u043a\u0430"

    const-string v3, "\u4f0a\u5c14\u5e93\u8328\u514b\u6c14\u5019\u5e38\u5e74\u503c"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41a80000    # 21.0f

    const v8, -0xe7c4b9

    invoke-virtual {v7, v1, v2, v8}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    const-string v1, "1991\u20132020 \u00b7 ERA5 reanalysis"

    const-string v2, "1991\u20132020 \u00b7 \u0440\u0435\u0430\u043d\u0430\u043b\u0438\u0437 ERA5"

    const-string v3, "1991\u20132020 \u5e74 \u00b7 ERA5 \u518d\u5206\u6790"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v9, 0x41500000    # 13.0f

    const v10, -0xa68b85

    invoke-virtual {v7, v1, v9, v10}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 160
    iget-object v1, v7, Lcom/baikal/offline/WeatherActivity;->climateData:Lorg/json/JSONObject;

    const/high16 v11, 0x41600000    # 14.0f

    if-nez v1, :cond_0

    const-string v1, "\u2014"

    invoke-virtual {v7, v1, v11, v10}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 161
    :cond_0
    iget-object v1, v7, Lcom/baikal/offline/WeatherActivity;->climateData:Lorg/json/JSONObject;

    const-string v2, "months"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    if-nez v12, :cond_1

    return-void

    .line 162
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v12, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 163
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const-string v4, "Jan mean"

    const-string v5, "\u042f\u043d\u0432. \u0441\u0440\u0435\u0434."

    const-string v6, "1 \u6708\u5e73\u5747"

    invoke-virtual {v7, v6, v4, v5}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v13, "mean"

    invoke-virtual {v7, v2, v13}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v5

    const-string v14, "\u00b0C"

    const/4 v15, 0x1

    invoke-virtual {v7, v5, v6, v14, v15}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v3, v4, v5}, Lcom/baikal/offline/WeatherActivity;->metric(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Mean low"

    const-string v5, "\u0421\u0440. \u043c\u0438\u043d."

    const-string v6, "\u5e73\u5747\u6700\u4f4e"

    invoke-virtual {v7, v6, v4, v5}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "low"

    invoke-virtual {v7, v2, v6}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v9

    invoke-virtual {v7, v9, v10, v14, v15}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v3, v4, v5}, Lcom/baikal/offline/WeatherActivity;->metric(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Mean high"

    const-string v5, "\u0421\u0440. \u043c\u0430\u043a\u0441."

    const-string v9, "\u5e73\u5747\u6700\u9ad8"

    invoke-virtual {v7, v9, v4, v5}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v9, "high"

    invoke-virtual {v7, v2, v9}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v1

    invoke-virtual {v7, v1, v2, v14, v15}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v3, v4, v1}, Lcom/baikal/offline/WeatherActivity;->metric(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xc

    invoke-virtual {v7, v0, v3, v1}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 164
    const-string v1, "Strongly continental climate: long cold, relatively dry winters and warm, wetter summers. Lake shore and Olkhon wind, visibility and ice differ from the city."

    const-string v2, "\u0420\u0435\u0437\u043a\u043e \u043a\u043e\u043d\u0442\u0438\u043d\u0435\u043d\u0442\u0430\u043b\u044c\u043d\u044b\u0439 \u043a\u043b\u0438\u043c\u0430\u0442: \u0434\u043e\u043b\u0433\u0430\u044f \u0445\u043e\u043b\u043e\u0434\u043d\u0430\u044f \u0438 \u043c\u0430\u043b\u043e\u0441\u043d\u0435\u0436\u043d\u0430\u044f \u0437\u0438\u043c\u0430, \u0442\u0451\u043f\u043b\u043e\u0435 \u0438 \u0432\u043b\u0430\u0436\u043d\u043e\u0435 \u043b\u0435\u0442\u043e. \u0412\u0435\u0442\u0435\u0440, \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u044c \u0438 \u043b\u0451\u0434 \u043d\u0430 \u0431\u0435\u0440\u0435\u0433\u0443 \u0438 \u041e\u043b\u044c\u0445\u043e\u043d\u0435 \u043e\u0442\u043b\u0438\u0447\u0430\u044e\u0442\u0441\u044f \u043e\u0442 \u0433\u043e\u0440\u043e\u0434\u0430."

    const-string v3, "\u5178\u578b\u7684\u5f3a\u5927\u9646\u6027\u6c14\u5019\uff1a\u51ac\u5b63\u6f2b\u957f\u5bd2\u51b7\u3001\u964d\u6c34\u8f83\u5c11\uff0c\u590f\u5b63\u6e29\u6696\u4e14\u964d\u6c34\u96c6\u4e2d\u3002\u6e56\u5cb8\u548c\u5965\u5229\u6d2a\u5c9b\u7684\u98ce\u3001\u80fd\u89c1\u5ea6\u3001\u51b0\u51b5\u53ef\u80fd\u4e0e\u4f0a\u5c14\u5e93\u8328\u514b\u5e02\u5185\u5dee\u5f02\u663e\u8457\u3002"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1, v11, v8}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/16 v10, 0xa

    invoke-virtual {v7, v0, v1, v10}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 165
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v10}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Annual mean temperatures"

    const-string v2, "\u0413\u043e\u0434\u043e\u0432\u043e\u0439 \u0445\u043e\u0434 \u0442\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u044b"

    const-string v3, "\u5168\u5e74\u6c14\u6e29\u53d8\u5316"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v14, 0x41900000    # 18.0f

    invoke-virtual {v7, v1, v14, v8}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Lcom/baikal/offline/WeatherActivity$Chart;

    invoke-direct {v1, v7, v12}, Lcom/baikal/offline/WeatherActivity$Chart;-><init>(Lcom/baikal/offline/WeatherActivity;Lorg/json/JSONArray;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x433e0000    # 190.0f

    invoke-virtual {v7, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v10}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v4

    const-string v0, "Monthly averages"

    const-string v1, "\u0421\u0440\u0435\u0434\u043d\u0438\u0435 \u043f\u043e \u043c\u0435\u0441\u044f\u0446\u0430\u043c"

    const-string v2, "\u9010\u6708\u5e73\u5747"

    invoke-virtual {v7, v2, v0, v1}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0, v14, v8}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "Month \u00b7 mean low / mean / mean high \u00b0C \u00b7 precipitation mm\nPrecipitation is rain + snow water equivalent, not snow depth."

    const-string v1, "\u041c\u0435\u0441\u044f\u0446 \u00b7 \u0441\u0440. \u043c\u0438\u043d. / \u0441\u0440\u0435\u0434. / \u0441\u0440. \u043c\u0430\u043a\u0441. \u00b0C \u00b7 \u043e\u0441\u0430\u0434\u043a\u0438 \u043c\u043c\n\u041e\u0441\u0430\u0434\u043a\u0438 \u2014 \u0432\u043e\u0434\u043d\u044b\u0439 \u044d\u043a\u0432\u0438\u0432\u0430\u043b\u0435\u043d\u0442 \u0434\u043e\u0436\u0434\u044f \u0438 \u0441\u043d\u0435\u0433\u0430."

    const-string v2, "\u6708 \u00b7 \u5e73\u5747\u6700\u4f4e / \u5e73\u5747 / \u5e73\u5747\u6700\u9ad8 \u00b0C \u00b7 \u964d\u6c34 mm\n\u964d\u6c34\u662f\u96e8\u96ea\u603b\u6c34\u5f53\u91cf\uff0c\u975e\u79ef\u96ea\u6df1\u5ea6\u3002"

    invoke-virtual {v7, v2, v0, v1}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x41400000    # 12.0f

    const v1, -0xa68b85

    invoke-virtual {v7, v0, v3, v1}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v7, v4, v0, v1}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 167
    const/4 v5, 0x0

    :goto_0
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lt v5, v0, :cond_2

    .line 170
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v10}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "January travel notes"

    const-string v2, "\u041f\u043e\u0435\u0437\u0434\u043a\u0430 \u0432 \u044f\u043d\u0432\u0430\u0440\u0435"

    const-string v4, "1 \u6708\u65c5\u884c\u63d0\u793a"

    invoke-virtual {v7, v4, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1, v14, v8}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Normals are not extreme lows. Check the latest apparent temperature, gusts and snow before departure. Dress for wind and cold; verify roads, ferries and ice crossings separately."

    const-string v2, "\u0421\u0440\u0435\u0434\u043d\u0438\u0435 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u044f \u043d\u0435 \u043e\u0442\u0440\u0430\u0436\u0430\u044e\u0442 \u044d\u043a\u0441\u0442\u0440\u0435\u043c\u0430\u043b\u044c\u043d\u044b\u0435 \u043c\u043e\u0440\u043e\u0437\u044b. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0432\u0435\u0442\u0435\u0440, \u043e\u0449\u0443\u0449\u0430\u0435\u043c\u0443\u044e \u0442\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0443 \u0438 \u0441\u043d\u0435\u0433 \u043f\u0435\u0440\u0435\u0434 \u043f\u043e\u0435\u0437\u0434\u043a\u043e\u0439; \u0434\u043e\u0440\u043e\u0433\u0438, \u043f\u0430\u0440\u043e\u043c\u044b \u0438 \u043b\u0451\u0434 \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u0439\u0442\u0435 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e."

    const-string v4, "\u5e38\u5e74\u5e73\u5747\u4e0d\u4ee3\u8868\u6781\u7aef\u6700\u4f4e\u6e29\u3002\u51fa\u53d1\u524d\u5e94\u67e5\u770b\u6700\u65b0\u4f53\u611f\u3001\u9635\u98ce\u548c\u964d\u96ea\u9884\u62a5\u3002\u51ac\u5b63\u8bf7\u7a7f\u9632\u98ce\u4fdd\u6696\u8863\u7269\uff1b\u9053\u8def\u3001\u8f6e\u6e21\u548c\u51b0\u9762\u901a\u884c\u72b6\u51b5\u9700\u5355\u72ec\u786e\u8ba4\u3002"

    invoke-virtual {v7, v4, v1, v2}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1, v11, v8}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 171
    iget-object v0, v7, Lcom/baikal/offline/WeatherActivity;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v10}, Lcom/baikal/offline/WeatherActivity;->panel(Landroid/widget/LinearLayout;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Data: ECMWF ERA5 via Open-Meteo Historical Weather API. Monthly averages from daily 1991\u20132020 records (grid estimates, not official station normals). Built in for offline use."

    const-string v4, "\u0414\u0430\u043d\u043d\u044b\u0435: ECMWF ERA5 \u0447\u0435\u0440\u0435\u0437 Open-Meteo Historical Weather API. \u0421\u0440\u0435\u0434\u043d\u0438\u0435 \u0437\u0430 1991\u20132020 \u0438\u0437 \u0441\u0443\u0442\u043e\u0447\u043d\u044b\u0445 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0439; \u044d\u0442\u043e \u0441\u0435\u0442\u043e\u0447\u043d\u044b\u0435 \u043e\u0446\u0435\u043d\u043a\u0438, \u043d\u0435 \u043d\u043e\u0440\u043c\u044b \u0441\u0442\u0430\u043d\u0446\u0438\u0438. \u0414\u043e\u0441\u0442\u0443\u043f\u043d\u044b \u043e\u0444\u043b\u0430\u0439\u043d."

    const-string v5, "\u6570\u636e\uff1aOpen-Meteo \u5386\u53f2\u5929\u6c14 API \u63d0\u4f9b ECMWF ERA5\uff0c1991\u20132020 \u5e74\u9010\u65e5\u503c\u8ba1\u7b97\u7684\u6bcf\u6708\u5e73\u5747\uff08\u8fd1\u4f3c\u7f51\u683c\u503c\uff0c\u975e\u6c14\u8c61\u7ad9\u5b98\u65b9\u5e38\u5e74\u503c\uff09\u3002\u6c14\u5019\u6570\u636e\u5df2\u5185\u7f6e\uff0c\u53ef\u79bb\u7ebf\u67e5\u770b\u3002"

    invoke-virtual {v7, v5, v1, v4}, Lcom/baikal/offline/WeatherActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v4, -0xa68b85

    invoke-virtual {v7, v1, v3, v4}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Open-Meteo Historical Weather API"

    const-string v3, "https://open-meteo.com/en/docs/historical-weather-api"

    invoke-virtual {v7, v1, v3}, Lcom/baikal/offline/WeatherActivity;->link(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/WeatherActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 172
    return-void

    .line 167
    :cond_2
    const v16, -0xa68b85

    invoke-virtual {v12, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_3

    move-object v10, v4

    move/from16 v18, v5

    move-object v11, v6

    const/high16 v14, 0x41500000    # 13.0f

    goto/16 :goto_1

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v7, v0}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    const/high16 v10, 0x41100000    # 9.0f

    invoke-virtual {v7, v10}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v11

    invoke-virtual {v7, v0}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v0

    invoke-virtual {v7, v10}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v10

    invoke-virtual {v1, v3, v11, v0, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-nez v5, :cond_4

    const v0, -0x1e0e10

    const/16 v3, 0x8

    invoke-virtual {v7, v0, v3}, Lcom/baikal/offline/WeatherActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    add-int/lit8 v3, v5, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v10, "%02d"

    invoke-static {v0, v10, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v7, v0, v3, v8}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v10

    const/4 v11, 0x0

    const/16 v17, 0x2

    const/16 v3, 0x20

    const/16 v18, -0x2

    move-object/from16 v0, p0

    move-object/from16 v19, v1

    move-object v14, v2

    move-object v2, v10

    const/high16 v10, 0x41400000    # 12.0f

    move-object v10, v4

    move/from16 v4, v18

    move/from16 v18, v5

    move v5, v11

    move-object v11, v6

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14, v11}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v1

    const-string v3, "\u00b0"

    invoke-virtual {v7, v1, v2, v3, v15}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "  /  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v7, v14, v13}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v4

    invoke-virtual {v7, v4, v5, v3, v15}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v7, v14, v9}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v1

    invoke-virtual {v7, v1, v2, v3, v15}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v7, v0, v1, v8}, Lcom/baikal/offline/WeatherActivity;->txt(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x4

    const/4 v3, 0x0

    const/4 v4, -0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 169
    const-string v0, "precip"

    invoke-virtual {v7, v14, v0}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v0

    const-string v2, " mm"

    invoke-virtual {v7, v0, v1, v2, v15}, Lcom/baikal/offline/WeatherActivity;->val(DLjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const v1, -0xff8b88

    const/high16 v14, 0x41500000    # 13.0f

    invoke-virtual {v7, v0, v14, v1}, Lcom/baikal/offline/WeatherActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, -0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    :goto_1
    add-int/lit8 v5, v18, 0x1

    move-object v4, v10

    move-object v6, v11

    const/high16 v3, 0x41400000    # 12.0f

    const/16 v10, 0xa

    const/high16 v11, 0x41600000    # 14.0f

    const/high16 v14, 0x41900000    # 18.0f

    goto/16 :goto_0
.end method

.method row()Landroid/widget/LinearLayout;
    .locals 2

    .line 38
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method selectPlace(IZ)V
    .locals 6

    .line 70
    iput p1, p0, Lcom/baikal/offline/WeatherActivity;->place:I

    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity;->cache:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "place"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget v0, p0, Lcom/baikal/offline/WeatherActivity;->request:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/baikal/offline/WeatherActivity;->request:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/baikal/offline/WeatherActivity;->loading:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/baikal/offline/WeatherActivity;->error:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/baikal/offline/WeatherActivity;->data:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/baikal/offline/WeatherActivity;->cache:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "time_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-interface {v2, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/baikal/offline/WeatherActivity;->cachedAt:J

    .line 71
    iget-object v2, p0, Lcom/baikal/offline/WeatherActivity;->cache:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "data_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/baikal/offline/WeatherActivity;->data:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 72
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/baikal/offline/WeatherActivity;->render()V

    if-eqz p2, :cond_1

    invoke-virtual {p0, v0}, Lcom/baikal/offline/WeatherActivity;->fetch(Z)V

    .line 73
    :cond_1
    return-void
.end method

.method stamp(J)Ljava/lang/String;
    .locals 3

    .line 74
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v1, "Asia/Irkutsk"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method str(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 99
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_0
    const-string p2, ""

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1, p3, p2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    return-object p2
.end method

.method t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 33
    iget v0, p0, Lcom/baikal/offline/WeatherActivity;->lang:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/baikal/offline/WeatherActivity;->lang:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    move-object p1, p2

    goto :goto_0

    :cond_1
    move-object p1, p3

    :goto_0
    return-object p1
.end method

.method txt(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 36
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method val(DLjava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 95
    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1, p2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    if-nez p4, :cond_1

    const-string p4, "%.0f%s"

    goto :goto_0

    :cond_1
    const-string p4, "%.1f%s"

    :goto_0
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p4, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_1
    const-string p1, "\u2014"

    return-object p1
.end method
