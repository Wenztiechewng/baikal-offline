.class public Lcom/baikal/offline/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/baikal/offline/MainActivity$Feature;,
        Lcom/baikal/offline/MainActivity$Layer;,
        Lcom/baikal/offline/MainActivity$MapView;,
        Lcom/baikal/offline/MainActivity$Poi;
    }
.end annotation


# static fields
.field static final INK:I

.field static final MAXX:F = 282200.1f

.field static final MAXY:F = 194600.0f

.field static final MINX:F = -23799.896f

.field static final MINY:F = -38919.832f

.field static final PAPER:I = -0x5060b

.field static final TEAL:I

.field static final X:F = 68000.0f

.field static final Y:F = 111200.0f


# instance fields
.field chooseStart:Z

.field db:Landroid/database/sqlite/SQLiteDatabase;

.field fix:Landroid/location/Location;

.field footer:Landroid/widget/LinearLayout;

.field frame:Landroid/widget/FrameLayout;

.field handler:Landroid/os/Handler;

.field header:Landroid/widget/LinearLayout;

.field info:Landroid/widget/TextView;

.field lang:I

.field language:Landroid/widget/TextView;

.field lm:Landroid/location/LocationManager;

.field locating:Z

.field map:Lcom/baikal/offline/MainActivity$MapView;

.field notice:Ljava/lang/String;

.field places:Landroid/widget/LinearLayout;

.field pref:Landroid/content/SharedPreferences;

.field ready:Z

.field root:Landroid/widget/LinearLayout;

.field route:[F

.field router:Lcom/baikal/offline/Router;

.field final routes:Ljava/util/concurrent/ExecutorService;

.field selected:Lcom/baikal/offline/MainActivity$Poi;

.field startX:F

.field startY:F

.field status:Landroid/widget/TextView;

.field title:Landroid/widget/TextView;

.field version:I

.field final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 22
    const/16 v0, 0x3b

    const/16 v1, 0x47

    const/16 v2, 0x18

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/baikal/offline/MainActivity;->INK:I

    const/16 v0, 0x74

    const/16 v1, 0x78

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/baikal/offline/MainActivity;->TEAL:I

    .line 24
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 25
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->routes:Ljava/util/concurrent/ExecutorService;

    .line 26
    const/4 v0, 0x0

    iput v0, p0, Lcom/baikal/offline/MainActivity;->lang:I

    .line 28
    const/high16 v1, 0x7fc00000    # Float.NaN

    iput v1, p0, Lcom/baikal/offline/MainActivity;->startX:F

    iput v1, p0, Lcom/baikal/offline/MainActivity;->startY:F

    iput-boolean v0, p0, Lcom/baikal/offline/MainActivity;->chooseStart:Z

    iput-boolean v0, p0, Lcom/baikal/offline/MainActivity;->ready:Z

    iput-boolean v0, p0, Lcom/baikal/offline/MainActivity;->locating:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    .line 29
    iput v0, p0, Lcom/baikal/offline/MainActivity;->version:I

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->handler:Landroid/os/Handler;

    .line 21
    return-void
.end method

.method static synthetic lambda$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 48
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$4(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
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

.method static lat(F)D
    .locals 2

    .line 35
    const v0, 0x47d93000    # 111200.0f

    div-float/2addr p0, v0

    const/high16 v0, 0x42500000    # 52.0f

    add-float/2addr p0, v0

    float-to-double v0, p0

    return-wide v0
.end method

.method static lon(F)D
    .locals 2

    .line 34
    const v0, 0x4784d000    # 68000.0f

    div-float/2addr p0, v0

    const/high16 v0, 0x42d00000    # 104.0f

    add-float/2addr p0, v0

    float-to-double v0, p0

    return-wide v0
.end method

.method static mx(D)F
    .locals 2

    .line 32
    const-wide/high16 v0, 0x405a000000000000L    # 104.0

    sub-double/2addr p0, v0

    const-wide v0, 0x40f09a0000000000L    # 68000.0

    mul-double/2addr p0, v0

    double-to-float p0, p0

    return p0
.end method

.method static my(D)F
    .locals 2

    .line 33
    const-wide/high16 v0, 0x404a000000000000L    # 52.0

    sub-double/2addr p0, v0

    const-wide v0, 0x40fb260000000000L    # 111200.0

    mul-double/2addr p0, v0

    double-to-float p0, p0

    return p0
.end method


# virtual methods
.method about()V
    .locals 4

    .line 170
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "About offline map"

    const-string v2, "\u041e \u043a\u0430\u0440\u0442\u0435"

    const-string v3, "\u5173\u4e8e\u79bb\u7ebf\u5730\u56fe"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 171
    nop

    .line 172
    nop

    .line 170
    const-string v1, "\u8986\u76d6\u4f0a\u5c14\u5e93\u8328\u514b\u3001\u5229\u65af\u7279\u7ef4\u626c\u5361\u3001\u5965\u5229\u6d2a\u5c9b\u53ca\u5176\u95f4\u533a\u57df\u3002\u5168\u90e8\u5730\u56fe\u3001\u641c\u7d22\u3001\u8def\u7ebf\u8ba1\u7b97\u5728\u624b\u673a\u672c\u5730\u8fd0\u884c\uff0c\u5929\u6c14\u9875\u9762\u9700\u8054\u7f51\uff0c\u5730\u56fe\u4e0d\u4f9d\u8d56\u7f51\u7edc\u3002\n\n\u5730\u56fe\u6570\u636e\uff1a\u00a9 OpenStreetMap contributors\uff0cGeofabrik\uff0c2026-12-24 \u6570\u636e\uff1bODbL 1.0\uff08openstreetmap.org/copyright\uff09\u3002\u82f1\u6587\u6ca1\u6709\u539f\u751f\u8bd1\u540d\u65f6\u4e3a\u8f6c\u5199\uff1b\u4e2d\u6587\u7f3a\u5931\u65f6\u663e\u793a\u539f\u540d\u3002\n\n\u51ac\u5b63\u5b89\u5168\uff1a\u8def\u7ebf\u4ec5\u4e3a\u9053\u8def\u6570\u636e\u4f30\u7b97\uff0c\u4e0d\u4ee3\u8868\u9053\u8def\u5f00\u653e\u3001\u4ea4\u901a\u89c4\u5219\u6216\u5b9e\u65f6\u72b6\u51b5\u3002\u8bf7\u52ff\u6cbf\u51b0\u9762\u884c\u9a76\uff1b\u5965\u5229\u6d2a\u5c9b\u6362\u4e58\u53ca\u9053\u8def\u5f00\u653e\u9700\u5411\u5f53\u5730\u786e\u8ba4\u3002\u7d27\u6025\u7535\u8bdd 112\u3002"

    const-string v2, "Covers Irkutsk, Listvyanka, Olkhon and the surrounding corridor. Map, search and routing run on device; weather alone uses internet.\n\nData \u00a9 OpenStreetMap contributors, Geofabrik extract, 2026-12-24; ODbL 1.0 (openstreetmap.org/copyright). English may be transliterated; missing Chinese names fall back to original.\n\nWinter: routes are estimates, not open-road or traffic guarantees. No ice crossing or ferry routing. Confirm actual road and island transfer conditions locally. Emergency: 112."

    const-string v3, "\u0418\u0440\u043a\u0443\u0442\u0441\u043a, \u041b\u0438\u0441\u0442\u0432\u044f\u043d\u043a\u0430, \u041e\u043b\u044c\u0445\u043e\u043d \u0438 \u043e\u043a\u0440\u0435\u0441\u0442\u043d\u043e\u0441\u0442\u0438. \u041a\u0430\u0440\u0442\u0430, \u043f\u043e\u0438\u0441\u043a, \u043c\u0430\u0440\u0448\u0440\u0443\u0442 \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442 \u043e\u0444\u043b\u0430\u0439\u043d; \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u043d\u0443\u0436\u0435\u043d \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u043f\u043e\u0433\u043e\u0434\u044b.\n\n\u00a9 OpenStreetMap contributors; Geofabrik, 24.12.2026; ODbL 1.0 (openstreetmap.org/copyright).\n\n\u0417\u0438\u043c\u043e\u0439 \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u0439\u0442\u0435 \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0434\u043e\u0440\u043e\u0433 \u0438 \u043f\u0435\u0440\u0435\u043f\u0440\u0430\u0432. \u041c\u0430\u0440\u0448\u0440\u0443\u0442 \u043f\u0440\u0438\u0431\u043b\u0438\u0437\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0439, \u043d\u0435 \u0443\u0447\u0438\u0442\u044b\u0432\u0430\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0442\u0438\u044f. \u041b\u0435\u0434\u043e\u0432\u044b\u0435 \u043f\u0435\u0440\u0435\u043f\u0440\u0430\u0432\u044b \u0438 \u043f\u0430\u0440\u043e\u043c\u044b \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u044b. \u042d\u043a\u0441\u0442\u0440\u0435\u043d\u043d\u044b\u0439 \u043d\u043e\u043c\u0435\u0440 112."

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 172
    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method bg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 46
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p2

    invoke-virtual {p0, p1}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 4

    .line 48
    sget v0, Lcom/baikal/offline/MainActivity;->INK:I

    if-eq p2, v0, :cond_1

    sget v0, Lcom/baikal/offline/MainActivity;->TEAL:I

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    sget v0, Lcom/baikal/offline/MainActivity;->INK:I

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, -0x1

    :goto_1
    const/16 v1, 0xe

    invoke-virtual {p0, p1, v1, v0}, Lcom/baikal/offline/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

    invoke-virtual {p0, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v0

    invoke-virtual {p0, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v0, 0xc

    invoke-virtual {p0, p2, v0}, Lcom/baikal/offline/MainActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {p2, p3}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda21;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method calculate(I)V
    .locals 9

    invoke-static/range {p0 .. p1}, Lcom/baikal/offline/Enhance;->setMode(Lcom/baikal/offline/MainActivity;I)V


    .line 163
    iget-object v4, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    if-nez v4, :cond_0

    return-void

    :cond_0
    iget v2, p0, Lcom/baikal/offline/MainActivity;->startX:F

    iget v3, p0, Lcom/baikal/offline/MainActivity;->startY:F

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->route:[F

    const-string v0, "Calculating offline route\u2026"

    const-string v1, "\u0420\u0430\u0441\u0447\u0451\u0442 \u043c\u0430\u0440\u0448\u0440\u0443\u0442\u0430\u2026"

    const-string v5, "\u8ba1\u7b97\u79bb\u7ebf\u8def\u7ebf\u4e2d\u2026"

    invoke-virtual {p0, v5, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {v0}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    .line 164
    iget v0, p0, Lcom/baikal/offline/MainActivity;->version:I

    add-int/lit8 v6, v0, 0x1

    iput v6, p0, Lcom/baikal/offline/MainActivity;->version:I

    iget-object v7, p0, Lcom/baikal/offline/MainActivity;->routes:Ljava/util/concurrent/ExecutorService;

    new-instance v8, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda0;

    move-object v0, v8

    move-object v1, p0

    move v5, p1

    invoke-direct/range {v0 .. v6}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/baikal/offline/MainActivity;FFLcom/baikal/offline/MainActivity$Poi;II)V

    invoke-interface {v7, v8}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 169
    return-void
.end method

.method category(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 100
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :goto_0
    goto/16 :goto_2

    :sswitch_0
    const-string v0, "transport"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 101
    :cond_0
    const-string p1, "Transport"

    const-string v0, "\u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442"

    const-string v1, "\u4ea4\u901a"

    :goto_1
    invoke-virtual {p0, v1, p1, v0}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 100
    :sswitch_1
    const-string v0, "sight"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 101
    :cond_1
    const-string p1, "Sight"

    const-string v0, "\u041c\u0435\u0441\u0442\u043e \u0438\u043d\u0442\u0435\u0440\u0435\u0441\u0430"

    const-string v1, "\u666f\u70b9"

    goto :goto_1

    .line 100
    :sswitch_2
    const-string v0, "place"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 101
    :cond_2
    const-string p1, "Place"

    const-string v0, "\u041c\u0435\u0441\u0442\u043e"

    const-string v1, "\u5730\u70b9"

    goto :goto_1

    .line 100
    :sswitch_3
    const-string v0, "money"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    .line 101
    :cond_3
    const-string p1, "Bank/ATM"

    const-string v0, "\u0411\u0430\u043d\u043a/\u0431\u0430\u043d\u043a\u043e\u043c\u0430\u0442"

    const-string v1, "\u94f6\u884c/ATM"

    goto :goto_1

    .line 100
    :sswitch_4
    const-string v0, "stay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 101
    :cond_4
    const-string p1, "Stay"

    const-string v0, "\u0416\u0438\u043b\u044c\u0451"

    const-string v1, "\u4f4f\u5bbf"

    goto :goto_1

    .line 100
    :sswitch_5
    const-string v0, "shop"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    .line 101
    :cond_5
    const-string p1, "Shop"

    const-string v0, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d"

    const-string v1, "\u5546\u5e97"

    goto :goto_1

    .line 100
    :sswitch_6
    const-string v0, "road"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    .line 101
    :cond_6
    const-string p1, "Road"

    const-string v0, "\u0414\u043e\u0440\u043e\u0433\u0430"

    const-string v1, "\u9053\u8def"

    goto :goto_1

    .line 100
    :sswitch_7
    const-string v0, "fuel"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_0

    .line 101
    :cond_7
    const-string p1, "Fuel"

    const-string v0, "\u0410\u0417\u0421"

    const-string v1, "\u52a0\u6cb9\u7ad9"

    goto :goto_1

    .line 100
    :sswitch_8
    const-string v0, "food"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto/16 :goto_0

    .line 101
    :cond_8
    const-string p1, "Food"

    const-string v0, "\u0415\u0434\u0430"

    const-string v1, "\u9910\u996e"

    goto/16 :goto_1

    .line 100
    :sswitch_9
    const-string v0, "toilet"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto/16 :goto_0

    .line 101
    :cond_9
    const-string p1, "Toilet"

    const-string v0, "\u0422\u0443\u0430\u043b\u0435\u0442"

    const-string v1, "\u536b\u751f\u95f4"

    goto/16 :goto_1

    .line 100
    :sswitch_a
    const-string v0, "police"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto/16 :goto_0

    .line 101
    :cond_a
    const-string p1, "Police"

    const-string v0, "\u041f\u043e\u043b\u0438\u0446\u0438\u044f"

    const-string v1, "\u8b66\u5bdf"

    goto/16 :goto_1

    .line 100
    :sswitch_b
    const-string v0, "health"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto/16 :goto_0

    .line 101
    :cond_b
    const-string p1, "Health/Pharmacy"

    const-string v0, "\u041c\u0435\u0434\u0438\u0446\u0438\u043d\u0430/\u0430\u043f\u0442\u0435\u043a\u0430"

    const-string v1, "\u533b\u7597/\u836f\u5e97"

    goto/16 :goto_1

    :goto_2
    const-string p1, "Map pin"

    const-string v0, "\u041c\u0435\u0442\u043a\u0430"

    const-string v1, "\u5730\u56fe\u6807\u8bb0"

    goto/16 :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x48cafda4 -> :sswitch_b
        -0x3a925ae2 -> :sswitch_a
        -0x33c049f3 -> :sswitch_9
        0x300c5e -> :sswitch_8
        0x3021b6 -> :sswitch_7
        0x357f20 -> :sswitch_6
        0x35daf6 -> :sswitch_5
        0x360659 -> :sswitch_4
        0x63420c0 -> :sswitch_3
        0x65cd907 -> :sswitch_2
        0x685d99d -> :sswitch_1
        0x3ec2f729 -> :sswitch_0
    .end sparse-switch
.end method

.method centerFix()V
    .locals 5

    .line 148
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/baikal/offline/MainActivity;->mx(D)F

    move-result v0

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    invoke-virtual {v1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/baikal/offline/MainActivity;->my(D)F

    move-result v1

    const v2, -0x39461035

    cmpg-float v2, v0, v2

    if-ltz v2, :cond_2

    const v2, 0x4889cb03    # 282200.1f

    cmpl-float v2, v0, v2

    if-gtz v2, :cond_2

    const v2, -0x38e7f82b

    cmpg-float v2, v1, v2

    if-ltz v2, :cond_2

    const v2, 0x483e0a00    # 194600.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget v3, v3, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v2, v0, v1, v3}, Lcom/baikal/offline/MainActivity$MapView;->move(FFF)V

    return-void

    :cond_2
    :goto_0
    const-string v0, "Location outside map coverage"

    const-string v1, "\u0412\u043d\u0435 \u043f\u043e\u043a\u0440\u044b\u0442\u0438\u044f \u043a\u0430\u0440\u0442\u044b"

    const-string v2, "\u5f53\u524d\u4f4d\u7f6e\u4e0d\u5728\u79bb\u7ebf\u5730\u56fe\u533a\u57df\u5185"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method changeLang()V
    .locals 4

    .line 82
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u8bed\u8a00 / Language / \u042f\u0437\u044b\u043a"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "English"

    const-string v2, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    const-string v3, "\u7b80\u4f53\u4e2d\u6587"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method coord(FF)Ljava/lang/String;
    .locals 3

    .line 36
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p2}, Lcom/baikal/offline/MainActivity;->lat(F)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p1}, Lcom/baikal/offline/MainActivity;->lon(F)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.5f, %.5f"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method createUi()V
    .locals 14

    .line 52
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->root:Landroid/widget/LinearLayout;

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->root:Landroid/widget/LinearLayout;

    const v8, -0x5060b

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 53
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->root:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 54
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->header:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->header:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p0, v1}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    const/high16 v9, 0x41000000    # 8.0f

    invoke-virtual {p0, v9}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual {p0, v4}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->header:Landroid/widget/LinearLayout;

    sget v1, Lcom/baikal/offline/MainActivity;->INK:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 55
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v11, ""

    const/16 v0, 0x16

    const/4 v12, -0x1

    invoke-virtual {p0, v11, v0, v12}, Lcom/baikal/offline/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->title:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->title:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->title:Landroid/widget/TextView;

    new-instance v1, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v2, p0, Lcom/baikal/offline/MainActivity;->title:Landroid/widget/TextView;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x5

    const/4 v3, 0x0

    const/16 v4, 0x26

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    iget v0, p0, Lcom/baikal/offline/MainActivity;->lang:I

    if-nez v0, :cond_0

    const-string v0, "\u4e2d\u6587 \u25be"

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/baikal/offline/MainActivity;->lang:I

    if-ne v0, v7, :cond_1

    const-string v0, "EN \u25be"

    goto :goto_0

    :cond_1
    const-string v0, "\u0420\u0423 \u25be"

    :goto_0
    new-instance v1, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/baikal/offline/MainActivity;)V

    const v2, -0x170d11

    invoke-virtual {p0, v0, v2, v1}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->language:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/baikal/offline/MainActivity;->language:Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, -0x2

    const/16 v4, 0x26

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    const/16 v0, 0xc

    const v1, -0x462425

    invoke-virtual {p0, v11, v0, v1}, Lcom/baikal/offline/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->status:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->header:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->header:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 57
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    const/high16 v13, 0x41200000    # 10.0f

    invoke-virtual {p0, v13}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v0

    invoke-virtual {p0, v9}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    invoke-virtual {p0, v13}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {p0, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {v10, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 58
    const-string v0, "Search places"

    const-string v1, "\u041f\u043e\u0438\u0441\u043a"

    const-string v2, "\u641c\u7d22\u5730\u70b9"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/baikal/offline/MainActivity;->TEAL:I

    new-instance v2, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {p0, v0, v1, v2}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const v5, 0x3f933333    # 1.15f

    const/4 v6, 0x6

    const/4 v3, 0x0

    const/16 v4, 0x2b

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 59
    const-string v0, "Weather"

    const-string v1, "\u041f\u043e\u0433\u043e\u0434\u0430"

    const-string v2, "\u5929\u6c14"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/baikal/offline/MainActivity;)V

    const v9, -0x1f1012

    invoke-virtual {p0, v0, v9, v1}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const v5, 0x3f59999a    # 0.85f

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 60
    const-string v0, "Saved"

    const-string v1, "\u0418\u0437\u0431\u0440\u0430\u043d\u043d\u043e\u0435"

    const-string v2, "\u6536\u85cf"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {p0, v0, v9, v1}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const v5, 0x3f266666    # 0.65f

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 61
    const-string v0, "Tools"

    const-string v1, "\u0421\u0435\u0440\u0432\u0438\u0441"

    const-string v2, "\u5de5\u5177"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {p0, v0, v9, v1}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, -0x2

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 62
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 63
    new-instance v9, Landroid/widget/HorizontalScrollView;

    invoke-direct {v9, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->places:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->places:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v13}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    invoke-virtual {p0, v13}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-virtual {p0, v13}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v10, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 64
    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->places:Landroid/widget/LinearLayout;

    const-string v0, "\u2726 My trip"

    const-string v2, "\u2726 \u041f\u043e\u0435\u0437\u0434\u043a\u0430"

    const-string v3, "\u2726 \u6211\u7684\u884c\u7a0b"

    invoke-virtual {p0, v3, v0, v2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget v2, Lcom/baikal/offline/MainActivity;->TEAL:I

    new-instance v3, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {p0, v0, v2, v3}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v6, 0x5

    const/4 v3, -0x2

    const/16 v4, 0x24

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 65
    const-string v0, "Irkutsk"

    const-string v1, "\u0418\u0440\u043a\u0443\u0442\u0441\u043a"

    const-string v2, "\u4f0a\u5c14\u5e93\u8328\u514b"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x404a23d70a3d70a4L    # 52.28

    const/high16 v6, 0x41100000    # 9.0f

    const-wide v2, 0x405a11eb851eb852L    # 104.28

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->jump(Ljava/lang/String;DDF)V

    .line 66
    const-string v0, "Listvyanka"

    const-string v1, "\u041b\u0438\u0441\u0442\u0432\u044f\u043d\u043a\u0430"

    const-string v2, "\u5229\u65af\u7279\u7ef4\u626c\u5361"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x4049eccccccccccdL    # 51.85

    const/high16 v6, 0x41000000    # 8.0f

    const-wide v2, 0x405a37ae147ae148L    # 104.87

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->jump(Ljava/lang/String;DDF)V

    .line 67
    const-string v0, "Olkhon"

    const-string v1, "\u041e\u043b\u044c\u0445\u043e\u043d"

    const-string v2, "\u5965\u5229\u6d2a\u5c9b"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x404a933333333333L    # 53.15

    const/high16 v6, 0x42960000    # 75.0f

    const-wide v2, 0x405ad66666666666L    # 107.35

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->jump(Ljava/lang/String;DDF)V

    .line 68
    const-string v0, "Khuzhir"

    const-string v1, "\u0425\u0443\u0436\u0438\u0440"

    const-string v2, "\u80e1\u65e5\u5c14"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x404a9851eb851eb8L    # 53.19

    const/high16 v6, 0x40e00000    # 7.0f

    const-wide v2, 0x405ad5c28f5c28f6L    # 107.34

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->jump(Ljava/lang/String;DDF)V

    .line 69
    const-string v0, "Overview"

    const-string v1, "\u041e\u0431\u0437\u043e\u0440"

    const-string v2, "\u5168\u89c8"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x404a59999999999aL    # 52.7

    const/high16 v6, 0x43fa0000    # 500.0f

    const-wide v2, 0x405a766666666666L    # 105.85

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->jump(Ljava/lang/String;DDF)V

    .line 70
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->places:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->frame:Landroid/widget/FrameLayout;

    new-instance v0, Lcom/baikal/offline/MainActivity$MapView;

    invoke-direct {v0, p0}, Lcom/baikal/offline/MainActivity$MapView;-><init>(Lcom/baikal/offline/MainActivity;)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->frame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 73
    const-string v1, "\u2212"

    const-string v2, "\u25ce"

    const-string v3, "+"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    move v2, v10

    :goto_1
    const/high16 v3, 0x40e00000    # 7.0f

    const/4 v4, 0x3

    if-lt v2, v4, :cond_2

    .line 74
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x35

    const/4 v4, -0x2

    invoke-direct {v1, v4, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iget-object v4, p0, Lcom/baikal/offline/MainActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->frame:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v12, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    invoke-virtual {p0, v13}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    invoke-virtual {p0, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v0, 0xd

    sget v1, Lcom/baikal/offline/MainActivity;->INK:I

    invoke-virtual {p0, v11, v0, v1}, Lcom/baikal/offline/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->info:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->info:Landroid/widget/TextView;

    new-instance v1, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->info:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 77
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->statusText()V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    .line 78
    invoke-static/range {p0 .. p0}, Lcom/baikal/offline/Enhance;->attachMain(Lcom/baikal/offline/MainActivity;)V

    return-void

    .line 73
    :cond_2
    aget-object v4, v1, v2

    new-instance v5, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v5, p0, v4}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/baikal/offline/MainActivity;Ljava/lang/String;)V

    const v6, -0x60406

    invoke-virtual {p0, v4, v6, v5}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42500000    # 52.0f

    invoke-virtual {p0, v6}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v6

    const/high16 v9, 0x42400000    # 48.0f

    invoke-virtual {p0, v9}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v9

    invoke-direct {v5, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x40400000    # 3.0f

    invoke-virtual {p0, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setElevation(F)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1
.end method

.method dp(F)I
    .locals 1

    .line 31
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method jump(Ljava/lang/String;DDF)V
    .locals 9

    .line 81
    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->places:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;

    move-object v2, v0

    move-object v3, p0

    move-wide v4, p2

    move-wide v6, p4

    move v8, p6

    invoke-direct/range {v2 .. v8}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/baikal/offline/MainActivity;DDF)V

    const p2, -0x1a1317

    invoke-virtual {p0, p1, p2, v0}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x5

    const/4 v3, -0x2

    const/16 v4, 0x24

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    return-void
.end method

.method key(Lcom/baikal/offline/MainActivity$Poi;)Ljava/lang/String;
    .locals 3

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mark_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p1, Lcom/baikal/offline/MainActivity$Poi;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p1, Lcom/baikal/offline/MainActivity$Poi;->x:F

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Lcom/baikal/offline/MainActivity$Poi;->y:F

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$0$com-baikal-offline-MainActivity()V
    .locals 8

    .line 38
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "map-v1.sqlite"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_8

    .line 39
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "map-v1.sqlite.part"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "map.sqlite"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    new-instance v4, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/high16 v5, 0x20000

    :try_start_3
    new-array v5, v5, [B

    :goto_0
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v7, -0x1

    if-ne v6, v7, :cond_2

    :try_start_4
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v3, :cond_0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 40
    :cond_0
    :try_start_6
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Map copy failed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 39
    :cond_2
    const/4 v7, 0x0

    :try_start_7
    invoke-virtual {v4, v5, v7, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_8
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :catchall_1
    move-exception v0

    if-nez v2, :cond_3

    move-object v2, v0

    goto :goto_1

    :cond_3
    if-eq v2, v0, :cond_4

    :try_start_9
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_5
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz v2, :cond_7

    if-eq v2, v0, :cond_6

    :try_start_a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    move-object v0, v2

    :cond_7
    throw v0

    .line 42
    :cond_8
    :goto_2
    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x11

    invoke-static {v0, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 43
    new-instance v0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    .line 44
    goto :goto_3

    :catch_0
    move-exception v0

    new-instance v1, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/baikal/offline/MainActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, v1}, Lcom/baikal/offline/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_3
    return-void
.end method

.method synthetic lambda$1$com-baikal-offline-MainActivity()V
    .locals 1

    .line 43
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/baikal/offline/MainActivity;->ready:Z

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->statusText()V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {v0}, Lcom/baikal/offline/MainActivity$MapView;->requestData()V

    return-void
.end method

.method synthetic lambda$10$com-baikal-offline-MainActivity()V
    .locals 3

    .line 61
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/baikal/offline/ToolsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "lang"

    iget v2, p0, Lcom/baikal/offline/MainActivity;->lang:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/16 v1, 0x1f

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method synthetic lambda$11$com-baikal-offline-MainActivity()V
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->openTrip()V

    return-void
.end method

.method synthetic lambda$12$com-baikal-offline-MainActivity(Ljava/lang/String;)V
    .locals 5

    .line 73
    const-string v0, "\u25ce"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->locate()V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget v1, v1, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    iget-object v2, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget v2, v2, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget v3, v3, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    const-string v4, "+"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const p1, 0x3f0ccccd    # 0.55f

    goto :goto_0

    :cond_1
    const p1, 0x3fe66666    # 1.8f

    :goto_0
    mul-float/2addr v3, p1

    invoke-virtual {v0, v1, v2, v3}, Lcom/baikal/offline/MainActivity$MapView;->move(FFF)V

    :goto_1
    return-void
.end method

.method synthetic lambda$13$com-baikal-offline-MainActivity(Landroid/view/View;)Z
    .locals 4

    .line 76
    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const-string p1, "clipboard"

    invoke-virtual {p0, p1}, Lcom/baikal/offline/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    invoke-virtual {p0, v2}, Lcom/baikal/offline/MainActivity;->poiName(Lcom/baikal/offline/MainActivity$Poi;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget v2, v2, Lcom/baikal/offline/MainActivity$Poi;->x:F

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget v3, v3, Lcom/baikal/offline/MainActivity$Poi;->y:F

    invoke-virtual {p0, v2, v3}, Lcom/baikal/offline/MainActivity;->coord(FF)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Location"

    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string p1, "Copied location and coordinates"

    const-string v1, "\u041c\u0435\u0441\u0442\u043e \u0438 \u043a\u043e\u043e\u0440\u0434\u0438\u043d\u0430\u0442\u044b \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u044b"

    const-string v2, "\u5df2\u590d\u5236\u5730\u70b9\u4e0e\u5750\u6807"

    invoke-virtual {p0, v2, p1, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$14$com-baikal-offline-MainActivity(DDF)V
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-static {p1, p2}, Lcom/baikal/offline/MainActivity;->mx(D)F

    move-result p1

    invoke-static {p3, p4}, Lcom/baikal/offline/MainActivity;->my(D)F

    move-result p2

    invoke-virtual {v0, p1, p2, p5}, Lcom/baikal/offline/MainActivity$MapView;->move(FFF)V

    return-void
.end method

.method synthetic lambda$15$com-baikal-offline-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 83
    iget p1, p0, Lcom/baikal/offline/MainActivity;->lang:I

    if-ne p2, p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget p1, p1, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget v0, v0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget v1, v1, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    iput p2, p0, Lcom/baikal/offline/MainActivity;->lang:I

    iget-object p2, p0, Lcom/baikal/offline/MainActivity;->pref:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v2, "lang"

    iget v3, p0, Lcom/baikal/offline/MainActivity;->lang:I

    invoke-interface {p2, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->createUi()V

    iget-object p2, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p2, p1, v0, v1}, Lcom/baikal/offline/MainActivity$MapView;->move(FFF)V

    .line 84
    return-void
.end method

.method synthetic lambda$16$com-baikal-offline-MainActivity()V
    .locals 1

    .line 89
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/baikal/offline/MainActivity;->chooseStart:Z

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    return-void
.end method

.method synthetic lambda$17$com-baikal-offline-MainActivity()V
    .locals 1

    .line 92
    iget v0, p0, Lcom/baikal/offline/MainActivity;->version:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/baikal/offline/MainActivity;->version:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->route:[F

    const-string v0, ""

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {v0}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    return-void
.end method

.method synthetic lambda$18$com-baikal-offline-MainActivity()V
    .locals 0

    .line 95
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->routeMenu()V

    return-void
.end method

.method synthetic lambda$19$com-baikal-offline-MainActivity()V
    .locals 0

    .line 96
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->toggleSaved()V

    return-void
.end method

.method synthetic lambda$2$com-baikal-offline-MainActivity(Ljava/lang/Exception;)V
    .locals 3

    .line 44
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Map error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$20$com-baikal-offline-MainActivity()V
    .locals 1

    .line 97
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {v0}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    return-void
.end method

.method synthetic lambda$21$com-baikal-offline-MainActivity(I)V
    .locals 4

    .line 98
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Please take me here"

    const-string v2, "\u041e\u0442\u0432\u0435\u0437\u0438\u0442\u0435 \u043c\u0435\u043d\u044f \u0441\u044e\u0434\u0430"

    const-string v3, "\u8bf7\u5e26\u6211\u53bb\u8fd9\u4e2a\u5730\u5740"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430, \u043e\u0442\u0432\u0435\u0437\u0438\u0442\u0435 \u043c\u0435\u043d\u044f \u0441\u044e\u0434\u0430:\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v2, v2, p1

    iget-object v2, v2, Lcom/baikal/offline/TripData$Pin;->ru:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object p1, v2, p1

    iget-object p1, p1, Lcom/baikal/offline/TripData$Pin;->address:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "OK"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$22$com-baikal-offline-MainActivity([ILandroid/widget/EditText;[Ljava/lang/String;Landroid/widget/Spinner;ZLandroid/app/AlertDialog;Landroid/widget/ListView;Landroid/widget/TextView;)V
    .locals 15

    .line 122
    move-object v12, p0

    const/4 v0, 0x0

    aget v1, p1, v0

    add-int/lit8 v7, v1, 0x1

    aput v7, p1, v0

    invoke-virtual/range {p2 .. p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p4 .. p4}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    if-gez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual/range {p4 .. p4}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    :goto_0
    aget-object v4, p3, v0

    .line 123
    iget-object v0, v12, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget v5, v0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    iget-object v0, v12, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget v6, v0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    iget-object v13, v12, Lcom/baikal/offline/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v14, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda4;

    move-object v0, v14

    move-object v1, p0

    move/from16 v2, p5

    move-object/from16 v8, p1

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    invoke-direct/range {v0 .. v11}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/baikal/offline/MainActivity;ZLjava/lang/String;Ljava/lang/String;FFI[ILandroid/app/AlertDialog;Landroid/widget/ListView;Landroid/widget/TextView;)V

    invoke-interface {v13, v14}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 134
    return-void
.end method

.method synthetic lambda$23$com-baikal-offline-MainActivity(ZLjava/lang/String;Ljava/lang/String;FFI[ILandroid/app/AlertDialog;Landroid/widget/ListView;Landroid/widget/TextView;)V
    .locals 14

    .line 123
    move-object v11, p0

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move/from16 v7, p4

    move/from16 v8, p5

    const-string v2, "%"

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 124
    const/4 v3, 0x3

    const/4 v4, 0x0

    const-string v5, " "

    if-eqz p1, :cond_6

    :goto_0
    if-lt v4, v3, :cond_3

    :try_start_0
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->savedList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_6

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/baikal/offline/MainActivity$Poi;

    iget-wide v3, v2, Lcom/baikal/offline/MainActivity$Poi;->id:J

    const-wide/16 v9, -0x3e8

    cmp-long v3, v3, v9

    if-lez v3, :cond_0

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    iget-object v4, v2, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/baikal/offline/MainActivity$Poi;->en:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/baikal/offline/MainActivity$Poi;->zh:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/baikal/offline/MainActivity$Poi;->cat:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lcom/baikal/offline/MainActivity;->category(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    :cond_2
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    sget-object v1, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v1, v1, v4

    invoke-virtual {v1}, Lcom/baikal/offline/TripData$Pin;->poi()Lcom/baikal/offline/MainActivity$Poi;

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v9, v1, Lcom/baikal/offline/MainActivity$Poi;->en:Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v9, v1, Lcom/baikal/offline/MainActivity$Poi;->zh:Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v9, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v9, v9, v4

    iget-object v9, v9, Lcom/baikal/offline/TripData$Pin;->address:Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 125
    :cond_6
    move v9, v4

    :goto_2
    if-lt v9, v3, :cond_e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "\\"

    const-string v9, "\\\\"

    invoke-virtual {v0, v5, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "\\%"

    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "_"

    const-string v9, "\\_"

    invoke-virtual {v0, v5, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 126
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SELECT id,x,y,cat,ru,en,zh,rank FROM poi WHERE search LIKE ? ESCAPE \'\\\'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v3, ""

    goto :goto_3

    :cond_7
    const-string v3, " AND cat=?"

    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ORDER BY ((x-?)*(x-?)+(y-?)*(y-?)) LIMIT 100"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 127
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    const/4 v1, 0x0

    :try_start_1
    iget-object v0, v11, Lcom/baikal/offline/MainActivity;->db:Landroid/database/sqlite/SQLiteDatabase;

    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_9
    :goto_4
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_a

    if-eqz v2, :cond_12

    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto/16 :goto_6

    :cond_a
    :try_start_4
    invoke-virtual {p0, v2}, Lcom/baikal/offline/MainActivity;->readPoi(Landroid/database/Cursor;)Lcom/baikal/offline/MainActivity$Poi;

    move-result-object v0

    iget-wide v3, v0, Lcom/baikal/offline/MainActivity$Poi;->id:J

    const-wide/16 v9, 0x856

    cmp-long v3, v3, v9

    if-eqz v3, :cond_9

    iget-wide v3, v0, Lcom/baikal/offline/MainActivity$Poi;->id:J

    const-wide/16 v9, 0x3c42

    cmp-long v3, v3, v9

    if-eqz v3, :cond_9

    iget-wide v3, v0, Lcom/baikal/offline/MainActivity$Poi;->id:J

    const-wide/16 v9, 0x2f8b

    cmp-long v3, v3, v9

    if-eqz v3, :cond_9

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_b

    :try_start_5
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_b
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    if-eqz v1, :cond_c

    if-eq v1, v0, :cond_d

    :try_start_6
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_5

    :cond_c
    move-object v1, v0

    :cond_d
    :goto_5
    throw v1

    .line 125
    :cond_e
    sget-object v10, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v10, v10, v9

    invoke-virtual {v10}, Lcom/baikal/offline/TripData$Pin;->poi()Lcom/baikal/offline/MainActivity$Poi;

    move-result-object v10

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_f

    iget-object v12, v10, Lcom/baikal/offline/MainActivity$Poi;->cat:Ljava/lang/String;

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_11

    :cond_f
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_10

    new-instance v12, Ljava/lang/StringBuilder;

    iget-object v13, v10, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v13, v10, Lcom/baikal/offline/MainActivity$Poi;->en:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v13, v10, Lcom/baikal/offline/MainActivity$Poi;->zh:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    sget-object v13, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v13, v13, v9

    iget-object v13, v13, Lcom/baikal/offline/TripData$Pin;->address:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_11

    :cond_10
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :cond_11
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_2

    .line 130
    :catch_0
    move-exception v0

    const-string v1, "Baikal"

    const-string v2, "Search"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 131
    :cond_12
    :goto_6
    new-instance v0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda23;

    move-object v1, v0

    move-object v2, p0

    move/from16 v3, p6

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    move/from16 v7, p4

    move/from16 v8, p5

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v1 .. v10}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda23;-><init>(Lcom/baikal/offline/MainActivity;I[ILandroid/app/AlertDialog;Ljava/util/ArrayList;FFLandroid/widget/ListView;Landroid/widget/TextView;)V

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 133
    return-void
.end method

.method synthetic lambda$24$com-baikal-offline-MainActivity(I[ILandroid/app/AlertDialog;Ljava/util/ArrayList;FFLandroid/widget/ListView;Landroid/widget/TextView;)V
    .locals 5

    .line 131
    const/4 v0, 0x0

    aget p2, p2, v0

    if-ne p1, p2, :cond_3

    invoke-virtual {p3}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    .line 132
    new-instance p2, Landroid/widget/ArrayAdapter;

    const p5, 0x1090003

    invoke-direct {p2, p0, p5, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {p7, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {p4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "No results; try a category or spelling"

    const-string p2, "\u041d\u0435\u0442 \u0440\u0435\u0437\u0443\u043b\u044c\u0442\u0430\u0442\u043e\u0432; \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u0435 \u0437\u0430\u043f\u0440\u043e\u0441"

    const-string p5, "\u672a\u627e\u5230\uff1b\u8bd5\u8bd5\u7c7b\u522b\u6216\u5176\u4ed6\u62fc\u5199"

    goto :goto_1

    :cond_1
    const-string p1, "Nearest first \u00b7 up to 100"

    const-string p2, "\u041f\u043e \u0440\u0430\u0441\u0441\u0442\u043e\u044f\u043d\u0438\u044e \u00b7 \u0434\u043e 100"

    const-string p5, "\u6309\u8ddd\u79bb\u6392\u5e8f \u00b7 \u6700\u591a 100 \u9879"

    :goto_1
    invoke-virtual {p0, p5, p1, p2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p8, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance p1, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {p1, p0, p3, p4}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/baikal/offline/MainActivity;Landroid/app/AlertDialog;Ljava/util/ArrayList;)V

    invoke-virtual {p7, p1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 133
    return-void

    .line 131
    :cond_2
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/baikal/offline/MainActivity$Poi;

    iget v1, v0, Lcom/baikal/offline/MainActivity$Poi;->x:F

    sub-float/2addr v1, p5

    float-to-double v1, v1

    iget v3, v0, Lcom/baikal/offline/MainActivity$Poi;->y:F

    sub-float/2addr v3, p6

    float-to-double v3, v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr v1, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->poiName(Lcom/baikal/offline/MainActivity$Poi;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Lcom/baikal/offline/MainActivity$Poi;->cat:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->category(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f km"

    invoke-static {v3, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method synthetic lambda$25$com-baikal-offline-MainActivity(Landroid/app/AlertDialog;Ljava/util/ArrayList;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 132
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    invoke-virtual {p2, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/baikal/offline/MainActivity$Poi;

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/baikal/offline/MainActivity;->showPoi(Lcom/baikal/offline/MainActivity$Poi;Z)V

    return-void
.end method

.method synthetic lambda$26$com-baikal-offline-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 142
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.LOCATION_SOURCE_SETTINGS"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/baikal/offline/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$27$com-baikal-offline-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 156
    const/4 p1, 0x2

    const/4 v0, 0x1

    if-ne p2, p1, :cond_0

    iget p1, p0, Lcom/baikal/offline/MainActivity;->version:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/baikal/offline/MainActivity;->version:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->route:[F

    const-string p1, ""

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    return-void

    .line 157
    :cond_0
    if-nez p2, :cond_2

    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->locate()V

    const-string p1, "Try again after GPS fix"

    const-string p2, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043f\u043e\u0441\u043b\u0435 GPS"

    const-string v0, "\u5b9a\u4f4d\u540e\u518d\u6b21\u9009\u62e9\u8def\u7ebf"

    invoke-virtual {p0, v0, p1, p2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide p1

    invoke-static {p1, p2}, Lcom/baikal/offline/MainActivity;->mx(D)F

    move-result p1

    iput p1, p0, Lcom/baikal/offline/MainActivity;->startX:F

    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide p1

    invoke-static {p1, p2}, Lcom/baikal/offline/MainActivity;->my(D)F

    move-result p1

    iput p1, p0, Lcom/baikal/offline/MainActivity;->startY:F

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->modeMenu()V

    goto :goto_0

    .line 158
    :cond_2
    iput-boolean v0, p0, Lcom/baikal/offline/MainActivity;->chooseStart:Z

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    .line 159
    :goto_0
    return-void
.end method

.method synthetic lambda$28$com-baikal-offline-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 161
    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p0, p2}, Lcom/baikal/offline/MainActivity;->calculate(I)V

    return-void
.end method

.method synthetic lambda$29$com-baikal-offline-MainActivity(FFLcom/baikal/offline/MainActivity$Poi;II)V
    .locals 6

    .line 164
    :try_start_0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->router:Lcom/baikal/offline/Router;

    if-nez v0, :cond_0

    new-instance v0, Lcom/baikal/offline/Router;

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "graph.bin"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/baikal/offline/Router;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->router:Lcom/baikal/offline/Router;

    :cond_0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->router:Lcom/baikal/offline/Router;

    iget v3, p3, Lcom/baikal/offline/MainActivity$Poi;->x:F

    iget v4, p3, Lcom/baikal/offline/MainActivity$Poi;->y:F

    move v1, p1

    move v2, p2

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/baikal/offline/Router;->plan(FFFFI)Lcom/baikal/offline/Router$Result;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "Baikal"

    const-string p3, "Route"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 165
    :goto_0
    new-instance p2, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {p2, p0, p5, p1}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/baikal/offline/MainActivity;ILcom/baikal/offline/Router$Result;)V

    invoke-virtual {p0, p2}, Lcom/baikal/offline/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 168
    return-void
.end method

.method synthetic lambda$30$com-baikal-offline-MainActivity(ILcom/baikal/offline/Router$Result;)V
    .locals 2

    .line 165
    iget v0, p0, Lcom/baikal/offline/MainActivity;->version:I

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    const-string p1, "No land route. Ferries and ice roads excluded."

    const-string p2, "\u041d\u0435\u0442 \u0441\u0443\u0445\u043e\u043f\u0443\u0442\u043d\u043e\u0433\u043e \u043c\u0430\u0440\u0448\u0440\u0443\u0442\u0430. \u041b\u0451\u0434 \u0438 \u043f\u0430\u0440\u043e\u043c\u044b \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u044b."

    const-string v0, "\u65e0\u53ef\u7528\u9646\u8def\uff1a\u8f6e\u6e21\u4e0e\u51b0\u8def\u4e0d\u53c2\u4e0e\u89c4\u5212\u3002\u8bd5\u8bd5\u540c\u5cb8\u5730\u70b9\u3002"

    invoke-virtual {p0, v0, p1, p2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    return-void

    .line 166
    :cond_1
    iget-object p1, p2, Lcom/baikal/offline/Router$Result;->points:[F

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->route:[F

    new-instance p1, Ljava/lang/StringBuilder;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, p2, Lcom/baikal/offline/Router$Result;->km:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget p2, p2, Lcom/baikal/offline/Router$Result;->minutes:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v1, p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v1, "%.1f km \u00b7 %d min"

    invoke-static {v0, v1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, " (estimate, not live navigation)"

    const-string v0, " (\u043e\u0446\u0435\u043d\u043a\u0430, \u0431\u0435\u0437 \u043d\u0430\u0432\u0438\u0433\u0430\u0446\u0438\u0438)"

    const-string v1, "\uff08\u4f30\u7b97\uff0c\u975e\u5b9e\u65f6\u5bfc\u822a\uff09"

    invoke-virtual {p0, v1, p2, v0}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget-object p2, p0, Lcom/baikal/offline/MainActivity;->route:[F

    invoke-virtual {p1, p2}, Lcom/baikal/offline/MainActivity$MapView;->fit([F)V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    .line 167
    return-void
.end method

.method synthetic lambda$5$com-baikal-offline-MainActivity(Landroid/view/View;)Z
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->about()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$6$com-baikal-offline-MainActivity()V
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->changeLang()V

    return-void
.end method

.method synthetic lambda$7$com-baikal-offline-MainActivity()V
    .locals 1

    .line 58
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->search(Z)V

    return-void
.end method

.method synthetic lambda$8$com-baikal-offline-MainActivity()V
    .locals 3

    .line 59
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/baikal/offline/WeatherActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "lang"

    iget v2, p0, Lcom/baikal/offline/MainActivity;->lang:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$9$com-baikal-offline-MainActivity()V
    .locals 1

    .line 60
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->search(Z)V

    return-void
.end method

.method locate()V
    .locals 7

    .line 140
    const-string v0, "gps"

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {p0, v1}, Lcom/baikal/offline/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {p0, v2}, Lcom/baikal/offline/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 142
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->lm:Landroid/location/LocationManager;

    invoke-virtual {v1, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u8bf7\u5728\u7cfb\u7edf\u8bbe\u7f6e\u6253\u5f00\u5b9a\u4f4d\u670d\u52a1\u3002"

    const-string v2, "Enable location services in Settings."

    const-string v3, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0433\u0435\u043e\u043b\u043e\u043a\u0430\u0446\u0438\u044e \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445."

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u8bbe\u7f6e"

    const-string v2, "Settings"

    const-string v3, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u53d6\u6d88"

    const-string v2, "Cancel"

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 143
    :cond_1
    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->lm:Landroid/location/LocationManager;

    const-string v2, "gps"

    const-wide/16 v3, 0x3e8

    const/high16 v5, 0x40000000    # 2.0f

    move-object v6, p0

    invoke-virtual/range {v1 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/baikal/offline/MainActivity;->locating:Z

    .line 144
    iget-object v2, p0, Lcom/baikal/offline/MainActivity;->lm:Landroid/location/LocationManager;

    invoke-virtual {v2, v0}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0}, Landroid/location/Location;->getTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x493e0

    cmp-long v2, v2, v4

    if-gez v2, :cond_2

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    .line 145
    :cond_2
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->centerFix()V

    goto :goto_0

    :cond_3
    const-string v0, "\u7b49\u5f85\u536b\u661f\u5b9a\u4f4d\uff0c\u8bf7\u5230\u5ba4\u5916"

    const-string v2, "Waiting for satellites; go outdoors"

    const-string v3, "\u041e\u0436\u0438\u0434\u0430\u043d\u0438\u0435 GPS; \u0432\u044b\u0439\u0434\u0438\u0442\u0435 \u043d\u0430 \u0443\u043b\u0438\u0446\u0443"

    invoke-virtual {p0, v0, v2, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 146
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v0, "Cannot get location"

    const-string v1, "GPS \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    const-string v2, "\u65e0\u6cd5\u83b7\u5f97\u5b9a\u4f4d"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 147
    :goto_0
    return-void
.end method

.method modeMenu()V
    .locals 5

    .line 161
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Choose mode"

    const-string v2, "\u0421\u043f\u043e\u0441\u043e\u0431 \u043f\u0435\u0440\u0435\u0434\u0432\u0438\u0436\u0435\u043d\u0438\u044f"

    const-string v3, "\u9009\u62e9\u51fa\u884c\u65b9\u5f0f"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Walking"

    const-string v2, "\u041f\u0435\u0448\u043a\u043e\u043c"

    const-string v3, "\u6b65\u884c"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Driving"

    const-string v3, "\u041d\u0430 \u043c\u0430\u0448\u0438\u043d\u0435"

    const-string v4, "\u9a7e\u8f66"

    invoke-virtual {p0, v4, v2, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method name(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 104
    iget v0, p0, Lcom/baikal/offline/MainActivity;->lang:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget p3, p0, Lcom/baikal/offline/MainActivity;->lang:I

    const/4 v0, 0x1

    if-ne p3, v0, :cond_1

    move-object p3, p2

    goto :goto_0

    :cond_1
    move-object p3, p1

    :goto_0
    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move-object p1, p3

    :cond_3
    :goto_1
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_4

    goto :goto_2

    :cond_4
    move-object p2, p1

    :cond_5
    :goto_2
    if-nez p2, :cond_6

    const-string p2, ""

    :cond_6
    return-object p2
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 8

    .line 80
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x1f

    if-ne p1, v0, :cond_3

    const/4 p1, -0x1

    if-ne p2, p1, :cond_3

    if-nez p3, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string p2, "trip_overview"

    const/4 v0, 0x0

    invoke-virtual {p3, p2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz p2, :cond_1

    iget p1, p0, Lcom/baikal/offline/MainActivity;->version:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/baikal/offline/MainActivity;->version:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->route:[F

    const-string p1, "Trip pins \u00b7 tap teal markers for routes"

    const-string p2, "\u041c\u0435\u0442\u043a\u0438 \u043f\u043e\u0435\u0437\u0434\u043a\u0438 \u00b7 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u0434\u043b\u044f \u043c\u0430\u0440\u0448\u0440\u0443\u0442\u0430"

    const-string p3, "\u884c\u7a0b\u6807\u8bb0 \u00b7 \u70b9\u9009\u84dd\u7eff\u8272\u6807\u8bb0\u67e5\u770b\u5730\u5740\u548c\u89c4\u5212\u8def\u7ebf"

    invoke-virtual {p0, p3, p1, p2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    sget-object p2, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object p2, p2, v0

    invoke-virtual {p2}, Lcom/baikal/offline/TripData$Pin;->x()F

    move-result p2

    sget-object p3, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object p3, p3, v0

    invoke-virtual {p3}, Lcom/baikal/offline/TripData$Pin;->y()F

    move-result p3

    sget-object v3, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lcom/baikal/offline/TripData$Pin;->x()F

    move-result v3

    sget-object v4, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Lcom/baikal/offline/TripData$Pin;->y()F

    move-result v4

    sget-object v5, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v5, v5, v1

    invoke-virtual {v5}, Lcom/baikal/offline/TripData$Pin;->x()F

    move-result v5

    sget-object v6, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v6, v6, v1

    invoke-virtual {v6}, Lcom/baikal/offline/TripData$Pin;->y()F

    move-result v6

    const/4 v7, 0x6

    new-array v7, v7, [F

    aput p2, v7, v0

    aput p3, v7, v2

    aput v3, v7, v1

    const/4 p2, 0x3

    aput v4, v7, p2

    const/4 p2, 0x4

    aput v5, v7, p2

    const/4 p2, 0x5

    aput v6, v7, p2

    invoke-virtual {p1, v7}, Lcom/baikal/offline/MainActivity$MapView;->fit([F)V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    return-void

    :cond_1
    const-string p2, "trip_pin"

    invoke-virtual {p3, p2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    const-string v0, "trip_from"

    invoke-virtual {p3, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-ltz p2, :cond_3

    sget-object p3, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    array-length p3, p3

    if-lt p2, p3, :cond_2

    goto :goto_0

    :cond_2
    sget-object p3, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object p2, p3, p2

    invoke-virtual {p2}, Lcom/baikal/offline/TripData$Pin;->poi()Lcom/baikal/offline/MainActivity$Poi;

    move-result-object p2

    invoke-virtual {p0, p2, v2}, Lcom/baikal/offline/MainActivity;->showPoi(Lcom/baikal/offline/MainActivity$Poi;Z)V

    if-ltz p1, :cond_3

    sget-object p2, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    array-length p2, p2

    if-ge p1, p2, :cond_3

    sget-object p2, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object p2, p2, p1

    invoke-virtual {p2}, Lcom/baikal/offline/TripData$Pin;->x()F

    move-result p2

    iput p2, p0, Lcom/baikal/offline/MainActivity;->startX:F

    sget-object p2, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object p1, p2, p1

    invoke-virtual {p1}, Lcom/baikal/offline/TripData$Pin;->y()F

    move-result p1

    iput p1, p0, Lcom/baikal/offline/MainActivity;->startY:F

    invoke-virtual {p0, v1}, Lcom/baikal/offline/MainActivity;->calculate(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 37
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "settings"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/baikal/offline/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->pref:Landroid/content/SharedPreferences;

    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->pref:Landroid/content/SharedPreferences;

    const-string v1, "lang"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/baikal/offline/MainActivity;->lang:I

    const-string p1, "location"

    invoke-virtual {p0, p1}, Lcom/baikal/offline/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->lm:Landroid/location/LocationManager;

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->createUi()V

    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 45
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 152
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    :try_start_0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->lm:Landroid/location/LocationManager;

    invoke-virtual {v0, p0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->routes:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->statusText()V

    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    if-eqz v0, :cond_1

    iget-boolean p1, p0, Lcom/baikal/offline/MainActivity;->locating:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->centerFix()V

    :cond_1
    invoke-static/range {p0 .. p0}, Lcom/baikal/offline/Enhance;->onFix(Lcom/baikal/offline/MainActivity;)V

    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 0

    .line 151
    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    .line 151
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 149
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0xa

    if-ne p1, p2, :cond_1

    const-string p1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {p0, p1}, Lcom/baikal/offline/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {p0, p1}, Lcom/baikal/offline/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->locate()V

    :cond_1
    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    .line 151
    return-void
.end method

.method openTrip()V
    .locals 3

    .line 79
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/baikal/offline/PlanActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "lang"

    iget v2, p0, Lcom/baikal/offline/MainActivity;->lang:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/16 v1, 0x1f

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method poiName(Lcom/baikal/offline/MainActivity$Poi;)Ljava/lang/String;
    .locals 3

    .line 105
    iget-object v0, p1, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    iget-object v1, p1, Lcom/baikal/offline/MainActivity$Poi;->en:Ljava/lang/String;

    iget-object v2, p1, Lcom/baikal/offline/MainActivity$Poi;->zh:Ljava/lang/String;

    invoke-virtual {p0, v0, v1, v2}, Lcom/baikal/offline/MainActivity;->name(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p1, p1, Lcom/baikal/offline/MainActivity$Poi;->cat:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/baikal/offline/MainActivity;->category(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p1, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, ""

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method readPoi(Landroid/database/Cursor;)Lcom/baikal/offline/MainActivity$Poi;
    .locals 11

    .line 106
    new-instance v10, Lcom/baikal/offline/MainActivity$Poi;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v3

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    const/4 v0, 0x3

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v0, 0x4

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v0, 0x5

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v0, 0x6

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v0, 0x7

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Lcom/baikal/offline/MainActivity$Poi;-><init>(JFFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v10
.end method

.method routeMenu()V
    .locals 5

    .line 154
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "From GPS location"

    const-string v1, "\u041e\u0442 GPS"

    const-string v2, "\u4ece GPS \u4f4d\u7f6e\u5f00\u59cb"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Pick start on map"

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u043d\u0430\u0447\u0430\u043b\u043e"

    const-string v3, "\u5728\u5730\u56fe\u4e0a\u9009\u8d77\u70b9"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Clear route"

    const-string v3, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c \u043c\u0430\u0440\u0448\u0440\u0443\u0442"

    const-string v4, "\u6e05\u9664\u73b0\u6709\u8def\u7ebf"

    invoke-virtual {p0, v4, v2, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 155
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Offline routing"

    const-string v3, "\u041e\u0444\u043b\u0430\u0439\u043d-\u043c\u0430\u0440\u0448\u0440\u0443\u0442"

    const-string v4, "\u79bb\u7ebf\u8def\u7ebf\u89c4\u5212"

    invoke-virtual {p0, v4, v2, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 159
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 160
    return-void
.end method

.method row()Landroid/widget/LinearLayout;
    .locals 2

    .line 50
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V
    .locals 1

    .line 49
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    if-gez p3, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result p3

    :goto_0
    if-gez p4, :cond_1

    goto :goto_1

    :cond_1
    int-to-float p4, p4

    invoke-virtual {p0, p4}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result p4

    :goto_1
    invoke-direct {v0, p3, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    int-to-float p3, p6

    invoke-virtual {p0, p3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method saved(Lcom/baikal/offline/MainActivity$Poi;)Z
    .locals 4

    .line 108
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->pref:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mark_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p1, Lcom/baikal/offline/MainActivity$Poi;->id:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p1, Lcom/baikal/offline/MainActivity$Poi;->x:F

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p1, p1, Lcom/baikal/offline/MainActivity$Poi;->y:F

    float-to-int p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method savedList()Ljava/util/ArrayList;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/baikal/offline/MainActivity$Poi;",
            ">;"
        }
    .end annotation

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->pref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v0

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "mark_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/baikal/offline/MainActivity$Poi;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v5

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v7

    double-to-float v7, v7

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v8

    double-to-float v8, v8

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v4, 0x6

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v12

    const/4 v4, 0x7

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v13

    move-object v4, v2

    invoke-direct/range {v4 .. v13}, Lcom/baikal/offline/MainActivity$Poi;-><init>(JFFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method search(Z)V
    .locals 25

    .line 113
    move-object/from16 v10, p0

    iget-boolean v0, v10, Lcom/baikal/offline/MainActivity;->ready:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    const-string v0, "Map loading"

    const-string v2, "\u041a\u0430\u0440\u0442\u0430 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442\u0441\u044f"

    const-string v3, "\u5730\u56fe\u6b63\u5728\u52a0\u8f7d"

    invoke-virtual {v10, v3, v0, v2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 114
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v10, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual {v10, v5}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v6

    invoke-virtual {v10, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {v10, v5}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 115
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, v10}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v11, v3}, Landroid/widget/EditText;->setTextSize(F)V

    const-string v3, "Name, street, Russian or English"

    const-string v4, "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0438\u043b\u0438 \u0443\u043b\u0438\u0446\u0430"

    const-string v5, "\u5730\u70b9\u540d\u3001\u8857\u9053\u3001\u4fc4\u6587\u6216\u82f1\u6587"

    invoke-virtual {v10, v5, v3, v4}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    const-string v23, "road"

    const-string v24, "police"

    const-string v12, ""

    const-string v13, "place"

    const-string v14, "sight"

    const-string v15, "food"

    const-string v16, "stay"

    const-string v17, "shop"

    const-string v18, "health"

    const-string v19, "transport"

    const-string v20, "fuel"

    const-string v21, "money"

    const-string v22, "toilet"

    filled-new-array/range {v12 .. v24}, [Ljava/lang/String;

    move-result-object v4

    .line 117
    new-instance v12, Landroid/widget/Spinner;

    invoke-direct {v12, v10}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    const/16 v3, 0xd

    new-array v5, v3, [Ljava/lang/String;

    const-string v6, "All categories"

    const-string v7, "\u0412\u0441\u0435 \u043a\u0430\u0442\u0435\u0433\u043e\u0440\u0438\u0438"

    const-string v8, "\u6240\u6709\u5206\u7c7b"

    invoke-virtual {v10, v8, v6, v7}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    move v1, v2

    :goto_0
    if-lt v1, v3, :cond_3

    new-instance v1, Landroid/widget/ArrayAdapter;

    const v3, 0x1090009

    invoke-direct {v1, v10, v3, v5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v12, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    if-nez p1, :cond_1

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 118
    :cond_1
    new-instance v8, Landroid/widget/ListView;

    invoke-direct {v8, v10}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43b40000    # 360.0f

    invoke-virtual {v10, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    const/4 v5, -0x1

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    const/16 v1, 0xc

    sget v3, Lcom/baikal/offline/MainActivity;->INK:I

    const-string v5, ""

    invoke-virtual {v10, v5, v1, v3}, Lcom/baikal/offline/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v10}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_2

    const-string v3, "Saved places"

    const-string v5, "\u0418\u0437\u0431\u0440\u0430\u043d\u043d\u043e\u0435"

    const-string v6, "\u6211\u7684\u6536\u85cf"

    goto :goto_1

    :cond_2
    const-string v3, "Offline search"

    const-string v5, "\u041e\u0444\u043b\u0430\u0439\u043d-\u043f\u043e\u0438\u0441\u043a"

    const-string v6, "\u79bb\u7ebf\u641c\u7d22"

    :goto_1
    invoke-virtual {v10, v6, v3, v5}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Back"

    const-string v3, "\u041d\u0430\u0437\u0430\u0434"

    const-string v5, "\u8fd4\u56de"

    invoke-virtual {v10, v5, v1, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v13

    .line 121
    new-array v2, v2, [I

    new-instance v14, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda3;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object v3, v11

    move-object v5, v12

    move/from16 v6, p1

    move-object v7, v13

    invoke-direct/range {v0 .. v9}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/baikal/offline/MainActivity;[ILandroid/widget/EditText;[Ljava/lang/String;Landroid/widget/Spinner;ZLandroid/app/AlertDialog;Landroid/widget/ListView;Landroid/widget/TextView;)V

    .line 135
    new-instance v0, Lcom/baikal/offline/MainActivity$1;

    invoke-direct {v0, v10, v14}, Lcom/baikal/offline/MainActivity$1;-><init>(Lcom/baikal/offline/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v11, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 136
    new-instance v0, Lcom/baikal/offline/MainActivity$2;

    invoke-direct {v0, v10, v14}, Lcom/baikal/offline/MainActivity$2;-><init>(Lcom/baikal/offline/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v12, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 137
    invoke-virtual {v13}, Landroid/app/AlertDialog;->show()V

    invoke-virtual {v13}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    invoke-interface {v14}, Ljava/lang/Runnable;->run()V

    .line 138
    return-void

    .line 117
    :cond_3
    aget-object v6, v4, v1

    invoke-virtual {v10, v6}, Lcom/baikal/offline/MainActivity;->category(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0
.end method

.method showPoi(Lcom/baikal/offline/MainActivity$Poi;Z)V
    .locals 3

    .line 107
    iget v0, p0, Lcom/baikal/offline/MainActivity;->version:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/baikal/offline/MainActivity;->version:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->route:[F

    iput-object p1, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    const-string v0, ""

    iput-object v0, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget v0, p1, Lcom/baikal/offline/MainActivity$Poi;->x:F

    iget p1, p1, Lcom/baikal/offline/MainActivity$Poi;->y:F

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    iget v1, v1, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {p2, v0, p1, v1}, Lcom/baikal/offline/MainActivity$MapView;->move(FFF)V

    :cond_0
    iget-object p1, p0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    return-void
.end method

.method statusText()V
    .locals 6

    .line 85
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->status:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->title:Landroid/widget/TextView;

    const-string v1, "BAIKAL \u00b7 OFFLINE"

    const-string v2, "\u0411\u0410\u0419\u041a\u0410\u041b \u00b7 \u041e\u0424\u041b\u0410\u0419\u041d"

    const-string v3, "\u8d1d\u52a0\u5c14\u6e56 \u00b7 \u79bb\u7ebf\u5730\u56fe"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    if-eqz v0, :cond_1

    const-string v0, "GPS fix"

    const-string v1, "GPS \u043d\u0430\u0439\u0434\u0435\u043d"

    const-string v2, "GPS \u5df2\u5b9a\u4f4d"

    goto :goto_0

    :cond_1
    const-string v0, "GPS no fix"

    const-string v1, "GPS \u043d\u0435\u0442 \u0441\u0438\u0433\u043d\u0430\u043b\u0430"

    const-string v2, "GPS \u672a\u5b9a\u4f4d"

    :goto_0
    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->status:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/baikal/offline/MainActivity;->ready:Z

    if-eqz v3, :cond_2

    const-string v3, "Offline map ready"

    const-string v4, "\u041a\u0430\u0440\u0442\u0430 \u0433\u043e\u0442\u043e\u0432\u0430"

    const-string v5, "\u79bb\u7ebf\u5730\u56fe\u5df2\u5c31\u7eea"

    goto :goto_1

    :cond_2
    const-string v3, "Loading offline map\u2026"

    const-string v4, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043a\u0430\u0440\u0442\u044b\u2026"

    const-string v5, "\u6b63\u5728\u8f7d\u5165\u79bb\u7ebf\u5730\u56fe\u2026"

    :goto_1
    invoke-virtual {p0, v5, v3, v4}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "  \u00b7  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 30
    iget v0, p0, Lcom/baikal/offline/MainActivity;->lang:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/baikal/offline/MainActivity;->lang:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    move-object p1, p2

    goto :goto_0

    :cond_1
    move-object p1, p3

    :goto_0
    return-object p1
.end method

.method text(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 47
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method toggleSaved()V
    .locals 5

    .line 110
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity;->key(Lcom/baikal/offline/MainActivity$Poi;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    invoke-virtual {p0, v1}, Lcom/baikal/offline/MainActivity;->saved(Lcom/baikal/offline/MainActivity$Poi;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->pref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    :cond_1
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget-wide v2, v2, Lcom/baikal/offline/MainActivity$Poi;->id:J

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONArray;->put(J)Lorg/json/JSONArray;

    move-result-object v2

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget v3, v3, Lcom/baikal/offline/MainActivity$Poi;->x:F

    float-to-double v3, v3

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    move-result-object v2

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget v3, v3, Lcom/baikal/offline/MainActivity$Poi;->y:F

    float-to-double v3, v3

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    move-result-object v2

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget-object v3, v3, Lcom/baikal/offline/MainActivity$Poi;->cat:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v2

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget-object v3, v3, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v2

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget-object v3, v3, Lcom/baikal/offline/MainActivity$Poi;->en:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v2

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget-object v3, v3, Lcom/baikal/offline/MainActivity$Poi;->zh:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v2

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget v3, v3, Lcom/baikal/offline/MainActivity$Poi;->rank:I

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/baikal/offline/MainActivity;->pref:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    return-void
.end method

.method updateFooter()V
    .locals 12

    .line 87
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->info:Landroid/widget/TextView;

    if-nez v0, :cond_0

    invoke-static/range {p0 .. p0}, Lcom/baikal/offline/Enhance;->onFooter(Lcom/baikal/offline/MainActivity;)V

    return-void

    .line 88
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_d

    .line 89
    iget-boolean v0, p0, Lcom/baikal/offline/MainActivity;->chooseStart:Z

    const v2, -0x1e1518

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->info:Landroid/widget/TextView;

    const-string v1, "Tap the map to choose your start"

    const-string v3, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043d\u0430\u0447\u0430\u043b\u043e \u043d\u0430 \u043a\u0430\u0440\u0442\u0435"

    const-string v4, "\u5728\u5730\u56fe\u4e0a\u70b9\u9009\u8def\u7ebf\u8d77\u70b9"

    invoke-virtual {p0, v4, v1, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Cancel"

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v4, "\u53d6\u6d88"

    invoke-virtual {p0, v4, v1, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v3, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda25;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x25

    move-object v3, p0

    move-object v4, v0

    invoke-virtual/range {v3 .. v9}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static/range {p0 .. p0}, Lcom/baikal/offline/Enhance;->onFooter(Lcom/baikal/offline/MainActivity;)V

    return-void

    .line 90
    :cond_1
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    if-nez v0, :cond_4

    .line 91
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->info:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "Tap the map to inspect \u00b7 No internet needed"

    const-string v3, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u043a\u0430\u0440\u0442\u0443 \u00b7 \u0411\u0435\u0437 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430"

    const-string v4, "\u70b9\u9009\u5730\u56fe\u67e5\u770b\u5730\u70b9 \u00b7 \u65e0\u9700\u8054\u7f51"

    invoke-virtual {p0, v4, v1, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->route:[F

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Clear route"

    const-string v3, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c"

    const-string v4, "\u6e05\u9664\u8def\u7ebf"

    invoke-virtual {p0, v4, v1, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v3, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda26;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x25

    move-object v3, p0

    move-object v4, v0

    invoke-virtual/range {v3 .. v9}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_3
    invoke-static/range {p0 .. p0}, Lcom/baikal/offline/Enhance;->onFooter(Lcom/baikal/offline/MainActivity;)V

    return-void

    .line 94
    :cond_4
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget-wide v2, v0, Lcom/baikal/offline/MainActivity$Poi;->id:J

    const-wide/16 v4, -0x3e8

    sub-long/2addr v4, v2

    long-to-int v0, v4

    if-ltz v0, :cond_5

    sget-object v2, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    array-length v2, v2

    if-ge v0, v2, :cond_5

    move v2, v1

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    :goto_2
    iget v3, p0, Lcom/baikal/offline/MainActivity;->lang:I

    if-nez v3, :cond_7

    :cond_6
    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget-object v1, v1, Lcom/baikal/offline/MainActivity$Poi;->en:Ljava/lang/String;

    goto :goto_3

    :cond_7
    iget v3, p0, Lcom/baikal/offline/MainActivity;->lang:I

    if-ne v3, v1, :cond_6

    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget-object v1, v1, Lcom/baikal/offline/MainActivity$Poi;->zh:Ljava/lang/String;

    :goto_3
    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    invoke-virtual {p0, v3}, Lcom/baikal/offline/MainActivity;->poiName(Lcom/baikal/offline/MainActivity$Poi;)Ljava/lang/String;

    move-result-object v3

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_8

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " \u00b7 "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_8
    iget-object v1, p0, Lcom/baikal/offline/MainActivity;->info:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ""

    if-eqz v2, :cond_9

    new-instance v6, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v7, v7, v0

    iget-object v7, v7, Lcom/baikal/offline/TripData$Pin;->address:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    :cond_9
    move-object v6, v5

    :goto_4
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget v6, v6, Lcom/baikal/offline/MainActivity$Poi;->x:F

    iget-object v7, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget v7, v7, Lcom/baikal/offline/MainActivity$Poi;->y:F

    invoke-virtual {p0, v6, v7}, Lcom/baikal/offline/MainActivity;->coord(FF)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_a

    goto :goto_5

    :cond_a
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->notice:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v3, "Route"

    const-string v4, "\u041c\u0430\u0440\u0448\u0440\u0443\u0442"

    const-string v5, "\u8def\u7ebf"

    invoke-virtual {p0, v5, v3, v4}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/baikal/offline/MainActivity;->TEAL:I

    new-instance v5, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v5, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda27;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {p0, v3, v4, v5}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v6

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x6

    const/4 v7, 0x0

    const/16 v8, 0x26

    move-object v4, p0

    move-object v5, v1

    invoke-virtual/range {v4 .. v10}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 96
    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    invoke-virtual {p0, v3}, Lcom/baikal/offline/MainActivity;->saved(Lcom/baikal/offline/MainActivity$Poi;)Z

    move-result v3

    if-eqz v3, :cond_b

    const-string v3, "Saved \u2605"

    const-string v4, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u2605"

    const-string v5, "\u5df2\u6536\u85cf \u2605"

    goto :goto_6

    :cond_b
    const-string v3, "Save \u2606"

    const-string v4, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u2606"

    const-string v5, "\u6536\u85cf \u2606"

    :goto_6
    invoke-virtual {p0, v5, v3, v4}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v4, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/baikal/offline/MainActivity;)V

    const v11, -0x1d1215

    invoke-virtual {p0, v3, v11, v4}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v6

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x6

    const/4 v7, 0x0

    const/16 v8, 0x26

    move-object v4, p0

    move-object v5, v1

    invoke-virtual/range {v4 .. v10}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 97
    const-string v3, "Close"

    const-string v4, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const-string v5, "\u5173\u95ed"

    invoke-virtual {p0, v5, v3, v4}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v4, p0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda29;-><init>(Lcom/baikal/offline/MainActivity;)V

    invoke-virtual {p0, v3, v11, v4}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v6

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, -0x2

    move-object v4, p0

    move-object v5, v1

    invoke-virtual/range {v4 .. v10}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 98
    iget-object v3, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v2, :cond_c

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "Show taxi address"

    const-string v3, "\u0410\u0434\u0440\u0435\u0441 \u0434\u043b\u044f \u0442\u0430\u043a\u0441\u0438"

    const-string v4, "\u4fc4\u8bed\u5730\u5740\u7ed9\u53f8\u673a"

    invoke-virtual {p0, v4, v2, v3}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v3, p0, v0}, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/baikal/offline/MainActivity;I)V

    invoke-virtual {p0, v2, v11, v3}, Lcom/baikal/offline/MainActivity;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v6

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x24

    move-object v4, p0

    move-object v5, v1

    invoke-virtual/range {v4 .. v10}, Lcom/baikal/offline/MainActivity;->rowAdd(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    :cond_c
    invoke-static/range {p0 .. p0}, Lcom/baikal/offline/Enhance;->onFooter(Lcom/baikal/offline/MainActivity;)V

    return-void

    .line 88
    :cond_d
    iget-object v0, p0, Lcom/baikal/offline/MainActivity;->footer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    goto/16 :goto_0
.end method

.method protected onResume()V
    .locals 0
    invoke-super {p0}, Landroid/app/Activity;->onResume()V
    invoke-static {p0}, Lcom/baikal/offline/Enhance;->onResume(Lcom/baikal/offline/MainActivity;)V
    return-void
.end method

.method protected onPause()V
    .locals 0
    invoke-static {p0}, Lcom/baikal/offline/Enhance;->onPause(Lcom/baikal/offline/MainActivity;)V
    invoke-super {p0}, Landroid/app/Activity;->onPause()V
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V
    invoke-virtual {p0, p1}, Lcom/baikal/offline/MainActivity;->setIntent(Landroid/content/Intent;)V
    invoke-static {p0, p1}, Lcom/baikal/offline/Enhance;->handle(Lcom/baikal/offline/MainActivity;Landroid/content/Intent;)V
    return-void
.end method
