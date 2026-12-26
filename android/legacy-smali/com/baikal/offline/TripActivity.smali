.class public final Lcom/baikal/offline/TripActivity;
.super Lcom/baikal/offline/TravelUi;
.source "TripActivity.java"


# static fields
.field static final RESULT_MAP:I = 0x1f


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lcom/baikal/offline/TravelUi;-><init>()V

    return-void
.end method


# virtual methods
.method airline(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 13

    .line 17
    move-object v7, p0

    move-object v8, p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u4e2d\u56fd\u56fd\u822a "

    const-string v2, "Air China "

    invoke-virtual {p0, v1, v2, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v1, p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41880000    # 17.0f

    const v9, -0xe7c4b9

    invoke-virtual {p0, v0, v1, v9}, Lcom/baikal/offline/TripActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    .line 18
    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/high16 v11, 0x41e00000    # 28.0f

    move-object/from16 v0, p3

    invoke-virtual {p0, v0, v11, v9}, Lcom/baikal/offline/TripActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, p5

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TripActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x4

    const/4 v3, 0x0

    const/4 v4, -0x2

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 19
    const-string v0, "\u2708"

    const/high16 v1, 0x41a80000    # 21.0f

    const v12, -0xff8b88

    invoke-virtual {p0, v0, v1, v12}, Lcom/baikal/offline/TripActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/16 v0, 0x11

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v5, 0x0

    const/16 v3, 0x27

    const/16 v4, 0x2c

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 20
    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    move-object/from16 v0, p4

    invoke-virtual {p0, v0, v11, v9}, Lcom/baikal/offline/TripActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, p6

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TripActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x2

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/4 v0, 0x7

    invoke-virtual {p0, p1, v10, v0}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 21
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Local times (both UTC+8) \u00b7 "

    const-string v3, "\u041c\u0435\u0441\u0442\u043d\u043e\u0435 \u0432\u0440\u0435\u043c\u044f (UTC+8) \u00b7 "

    const-string v4, "\u5f53\u5730\u65f6\u95f4\uff08\u5747 UTC+8\uff09 \u00b7 "

    invoke-virtual {p0, v4, v2, v3}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v2, p7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/baikal/offline/TripActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 22
    if-eqz p8, :cond_0

    const-string v1, "Booking screenshot shows a schedule-change notice. Confirm with Air China before travel."

    const-string v2, "\u0412 \u0431\u0440\u043e\u043d\u0438 \u0435\u0441\u0442\u044c \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0435 \u043e\u0431 \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u0438 \u0440\u0435\u0439\u0441\u0430. \u0423\u0442\u043e\u0447\u043d\u0438\u0442\u0435 \u0443 Air China."

    const-string v3, "\u539f\u8ba2\u5355\u622a\u56fe\u6709\u822a\u73ed\u8c03\u6574\u901a\u77e5\uff0c\u8bf7\u51fa\u53d1\u524d\u786e\u8ba4\u6700\u65b0\u822a\u73ed\u3002"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x52aed2

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/TripActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {p0, p1, v1, v2}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 23
    :cond_0
    const-string v1, "Airport map"

    const-string v2, "\u041a\u0430\u0440\u0442\u0430 \u0430\u044d\u0440\u043e\u043f\u043e\u0440\u0442\u0430"

    const-string v3, "\u673a\u573a\u5730\u56fe"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda1;-><init>(Lcom/baikal/offline/TripActivity;)V

    const v3, -0x1e1115

    invoke-virtual {p0, v1, v3, v12, v2}, Lcom/baikal/offline/TripActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, p1, v1, v0}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 24
    return-void
.end method

.method caption(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 14
    const/high16 v0, 0x41500000    # 13.0f

    const v1, -0xa68b85

    invoke-virtual {p0, p1, v0, v1}, Lcom/baikal/offline/TripActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method day(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 15
    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v7

    const/high16 v0, 0x41800000    # 16.0f

    const v1, -0xff8b88

    invoke-virtual {p0, p1, v0, v1}, Lcom/baikal/offline/TripActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/16 p1, 0x11

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    const p1, -0x1e1115

    const/16 v0, 0x9

    invoke-virtual {p0, p1, v0}, Lcom/baikal/offline/TripActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x0

    const/16 v6, 0xa

    const/16 v3, 0x44

    const/16 v4, 0x26

    move-object v0, p0

    move-object v1, v7

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    invoke-virtual {p0, p2, p3, p4}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/high16 p2, 0x41880000    # 17.0f

    const p3, -0xe7c4b9

    invoke-virtual {p0, p1, p2, p3}, Lcom/baikal/offline/TripActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    iget-object p1, p0, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    const/16 p2, 0xf

    invoke-virtual {p0, p1, v7, p2}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void
.end method

.method destination(II)V
    .locals 2

    .line 12
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "trip_pin"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "trip_from"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 p1, -0x1

    invoke-virtual {p0, p1, v0}, Lcom/baikal/offline/TripActivity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->finish()V

    return-void
.end method

.method dial(Lcom/baikal/offline/TripData$Pin;)V
    .locals 4

    .line 33
    iget-object v0, p1, Lcom/baikal/offline/TripData$Pin;->phone:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.DIAL"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "tel:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/baikal/offline/TripData$Pin;->phone:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TripActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object p1, p1, Lcom/baikal/offline/TripData$Pin;->phone:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/baikal/offline/TripActivity;->copy(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method hotel(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 26
    sget-object v0, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v0, v0, p2

    iget v1, p0, Lcom/baikal/offline/TripActivity;->lang:I

    invoke-virtual {v0, v1}, Lcom/baikal/offline/TripData$Pin;->label(I)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41980000    # 19.0f

    const v3, -0xe7c4b9

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/TripActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, p3}, Lcom/baikal/offline/TripActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p3

    const/4 v1, 0x4

    invoke-virtual {p0, p1, p3, v1}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const/high16 p3, 0x41500000    # 13.0f

    const v1, -0xa68b85

    invoke-virtual {p0, p4, p3, v1}, Lcom/baikal/offline/TripActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p3

    const/4 p4, 0x2

    invoke-virtual {p0, p1, p3, p4}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 27
    iget-object p3, v0, Lcom/baikal/offline/TripData$Pin;->address:Ljava/lang/String;

    const/high16 p4, 0x41600000    # 14.0f

    invoke-virtual {p0, p3, p4, v3}, Lcom/baikal/offline/TripActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p3

    const/4 p4, 0x7

    invoke-virtual {p0, p1, p3, p4}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 28
    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->row()Landroid/widget/LinearLayout;

    move-result-object p3

    const-string p4, "Map pin"

    const-string v1, "\u041d\u0430 \u043a\u0430\u0440\u0442\u0435"

    const-string v2, "\u5730\u56fe\u5b9a\u4f4d"

    invoke-virtual {p0, v2, p4, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    new-instance v1, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p2}, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda7;-><init>(Lcom/baikal/offline/TripActivity;I)V

    const v8, -0xff8b88

    const/4 v2, -0x1

    invoke-virtual {p0, p4, v8, v2, v1}, Lcom/baikal/offline/TripActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x5

    const/4 v4, 0x0

    const/16 v5, 0x29

    move-object v1, p0

    move-object v2, p3

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 29
    const-string p4, "Show taxi"

    const-string v1, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u0442\u0430\u043a\u0441\u0438"

    const-string v2, "\u7ed9\u53f8\u673a\u770b"

    invoke-virtual {p0, v2, p4, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    new-instance v1, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p2}, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda8;-><init>(Lcom/baikal/offline/TripActivity;I)V

    const p2, -0x1e1115

    invoke-virtual {p0, p4, p2, v8, v1}, Lcom/baikal/offline/TripActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    move-object v1, p0

    move-object v2, p3

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 30
    const-string p4, "Phone"

    const-string v1, "\u0422\u0435\u043b\u0435\u0444\u043e\u043d"

    const-string v2, "\u7535\u8bdd"

    invoke-virtual {p0, v2, p4, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    new-instance v1, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, v0}, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda9;-><init>(Lcom/baikal/offline/TripActivity;Lcom/baikal/offline/TripData$Pin;)V

    invoke-virtual {p0, p4, p2, v8, v1}, Lcom/baikal/offline/TripActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const v6, 0x3f4ccccd    # 0.8f

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p3

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/16 p2, 0x9

    invoke-virtual {p0, p1, p3, p2}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 31
    return-void
.end method

.method synthetic lambda$0$com-baikal-offline-TripActivity()V
    .locals 2

    .line 23
    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/TripActivity;->destination(II)V

    return-void
.end method

.method synthetic lambda$1$com-baikal-offline-TripActivity(I)V
    .locals 1

    .line 28
    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lcom/baikal/offline/TripActivity;->destination(II)V

    return-void
.end method

.method synthetic lambda$2$com-baikal-offline-TripActivity(I)V
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/baikal/offline/TripActivity;->taxi(I)V

    return-void
.end method

.method synthetic lambda$3$com-baikal-offline-TripActivity(Lcom/baikal/offline/TripData$Pin;)V
    .locals 0

    .line 30
    invoke-virtual {p0, p1}, Lcom/baikal/offline/TripActivity;->dial(Lcom/baikal/offline/TripData$Pin;)V

    return-void
.end method

.method synthetic lambda$4$com-baikal-offline-TripActivity(II)V
    .locals 0

    .line 35
    invoke-virtual {p0, p1, p2}, Lcom/baikal/offline/TripActivity;->destination(II)V

    return-void
.end method

.method synthetic lambda$5$com-baikal-offline-TripActivity()V
    .locals 0

    .line 41
    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->overview()V

    return-void
.end method

.method synthetic lambda$6$com-baikal-offline-TripActivity()V
    .locals 5

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-object v1, v1, Lcom/baikal/offline/TripData$Pin;->ru:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v2, v3, v2

    iget-object v2, v2, Lcom/baikal/offline/TripData$Pin;->address:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    iget-object v3, v3, Lcom/baikal/offline/TripData$Pin;->ru:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v3, v3, v4

    iget-object v3, v3, Lcom/baikal/offline/TripData$Pin;->address:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/baikal/offline/TripData$Pin;->ru:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v1, v1, v3

    iget-object v1, v1, Lcom/baikal/offline/TripData$Pin;->address:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Offline addresses"

    const-string v2, "\u0410\u0434\u0440\u0435\u0441\u0430 \u043e\u0444\u043b\u0430\u0439\u043d"

    const-string v3, "\u79bb\u7ebf\u5730\u5740\u5361"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/TripActivity;->full(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$7$com-baikal-offline-TripActivity()V
    .locals 2

    .line 50
    const/4 v0, 0x4

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/TripActivity;->destination(II)V

    return-void
.end method

.method synthetic lambda$8$com-baikal-offline-TripActivity()V
    .locals 2

    .line 50
    const/4 v0, 0x3

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/TripActivity;->destination(II)V

    return-void
.end method

.method synthetic lambda$9$com-baikal-offline-TripActivity()V
    .locals 2

    .line 58
    const/4 v0, 0x5

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/TripActivity;->destination(II)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 11
    invoke-super {p0, p1}, Lcom/baikal/offline/TravelUi;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "lang"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/baikal/offline/TripActivity;->lang:I

    const-string p1, "MY TRIP"

    const-string v0, "\u041c\u041e\u042f \u041f\u041e\u0415\u0417\u0414\u041a\u0410"

    const-string v1, "\u6211\u7684\u884c\u7a0b"

    invoke-virtual {p0, v1, p1, v0}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Booked itinerary \u00b7 Jan 19\u201324, 2027"

    const-string v1, "\u041f\u043e\u0435\u0437\u0434\u043a\u0430 \u00b7 19\u201324 \u044f\u043d\u0432\u0430\u0440\u044f 2027"

    const-string v2, "\u5df2\u9884\u8ba2\u884c\u7a0b \u00b7 2027 \u5e74 1 \u6708 19\u201324 \u65e5"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/baikal/offline/TripActivity;->layout(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->show()V

    return-void
.end method

.method overview()V
    .locals 3

    .line 13
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "trip_overview"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/baikal/offline/TripActivity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->finish()V

    return-void
.end method

.method route(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 35
    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {p0}, Lcom/baikal/offline/TripActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/high16 v0, 0x41700000    # 15.0f

    const v1, -0xe7c4b9

    invoke-virtual {p0, p4, v0, v1}, Lcom/baikal/offline/TripActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p4

    invoke-virtual {v2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, p5}, Lcom/baikal/offline/TripActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p4

    invoke-virtual {v2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x6

    const/4 v3, 0x0

    const/4 v4, -0x2

    move-object v0, p0

    move-object v1, v7

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const-string p4, "Route"

    const-string p5, "\u041c\u0430\u0440\u0448\u0440\u0443\u0442"

    const-string v0, "\u67e5\u770b\u9a7e\u8f66\u8def\u7ebf"

    invoke-virtual {p0, v0, p4, p5}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    new-instance p5, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda0;

    invoke-direct {p5, p0, p3, p2}, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda0;-><init>(Lcom/baikal/offline/TripActivity;II)V

    const p2, -0x1e1115

    const p3, -0xff8b88

    invoke-virtual {p0, p4, p2, p3, p5}, Lcom/baikal/offline/TripActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, -0x2

    const/16 v4, 0x2a

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/16 p2, 0x9

    invoke-virtual {p0, p1, v7, p2}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 36
    return-void
.end method

.method show()V
    .locals 24

    .line 38
    move-object/from16 v9, p0

    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 39
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v7

    const/16 v0, 0x10

    const v10, -0xe7c4b9

    invoke-virtual {v9, v10, v0}, Lcom/baikal/offline/TripActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "BAIKAL IN WINTER"

    const-string v1, "\u0417\u0418\u041c\u041d\u0418\u0419 \u0411\u0410\u0419\u041a\u0410\u041b"

    const-string v2, "\u51b0\u5c01\u8d1d\u52a0\u5c14\u6e56"

    invoke-virtual {v9, v2, v0, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41c80000    # 25.0f

    const/4 v2, -0x1

    invoke-virtual {v9, v0, v1, v2}, Lcom/baikal/offline/TripActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 40
    const-string v0, "6 days \u00b7 5 nights \u00b7 Irkutsk / Listvyanka"

    const-string v1, "6 \u0434\u043d\u0435\u0439 \u00b7 5 \u043d\u043e\u0447\u0435\u0439 \u00b7 \u0418\u0440\u043a\u0443\u0442\u0441\u043a / \u041b\u0438\u0441\u0442\u0432\u044f\u043d\u043a\u0430"

    const-string v2, "6 \u5929 \u00b7 5 \u665a \u00b7 \u4f0a\u5c14\u5e93\u8328\u514b / \u5229\u65af\u7279\u7ef4\u626c\u5361"

    invoke-virtual {v9, v2, v0, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41500000    # 13.0f

    const v2, -0x3d2321

    invoke-virtual {v9, v0, v1, v2}, Lcom/baikal/offline/TripActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v11, 0x4

    invoke-virtual {v9, v7, v0, v11}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 41
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/TripActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v8

    const-string v0, "Trip map"

    const-string v1, "\u041a\u0430\u0440\u0442\u0430 \u043f\u043e\u0435\u0437\u0434\u043a\u0438"

    const-string v2, "\u884c\u7a0b\u5730\u56fe\u603b\u89c8"

    invoke-virtual {v9, v2, v0, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, v9}, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda2;-><init>(Lcom/baikal/offline/TripActivity;)V

    const v12, -0x231116

    const v13, -0xff8b88

    invoke-virtual {v9, v0, v12, v13, v1}, Lcom/baikal/offline/TripActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x6

    const/4 v3, 0x0

    const/16 v4, 0x2b

    move-object/from16 v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const-string v0, "All addresses"

    const-string v1, "\u0412\u0441\u0435 \u0430\u0434\u0440\u0435\u0441\u0430"

    const-string v2, "\u5168\u90e8\u4fc4\u8bed\u5730\u5740"

    invoke-virtual {v9, v2, v0, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, v9}, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda3;-><init>(Lcom/baikal/offline/TripActivity;)V

    invoke-virtual {v9, v0, v12, v13, v1}, Lcom/baikal/offline/TripActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/16 v12, 0xc

    invoke-virtual {v9, v7, v8, v12}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 42
    const-string v0, "Arrive in Irkutsk"

    const-string v1, "\u041f\u0440\u0438\u0431\u044b\u0442\u0438\u0435 \u0432 \u0418\u0440\u043a\u0443\u0442\u0441\u043a"

    const-string v2, "01/19"

    const-string v3, "\u62b5\u8fbe\u4f0a\u5c14\u5e93\u8328\u514b"

    invoke-virtual {v9, v2, v3, v0, v1}, Lcom/baikal/offline/TripActivity;->day(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v14, "\u5317\u4eac\u9996\u90fd T3"

    const-string v15, "Beijing PEK T3"

    const-string v8, "\u041f\u0435\u043a\u0438\u043d PEK T3"

    invoke-virtual {v9, v14, v15, v8}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "\u4f0a\u5c14\u5e93\u8328\u514b IKT"

    const-string v6, "Irkutsk IKT"

    const-string v4, "\u0418\u0440\u043a\u0443\u0442\u0441\u043a IKT"

    invoke-virtual {v9, v7, v6, v4}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v17, "3 h"

    const/16 v18, 0x1

    const-string v2, "CA869"

    const-string v3, "13:00"

    const-string v19, "16:00"

    move-object/from16 v0, p0

    move-object v12, v4

    move-object/from16 v4, v19

    move-object v11, v6

    move-object/from16 v6, v16

    move-object v10, v7

    move-object/from16 v7, v17

    move-object/from16 v20, v8

    move/from16 v8, v18

    invoke-virtual/range {v0 .. v8}, Lcom/baikal/offline/TripActivity;->airline(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 44
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Jan 19\u201320 \u00b7 1 night"

    const-string v2, "19\u201320 \u044f\u043d\u0432. \u00b7 1 \u043d\u043e\u0447\u044c"

    const-string v3, "1 \u6708 19 \u65e5\u5165\u4f4f \u00b7 20 \u65e5\u9000\u623f \u00b7 1 \u665a"

    invoke-virtual {v9, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Economy room \u00b7 1 room"

    const-string v3, "\u042d\u043a\u043e\u043d\u043e\u043c \u00b7 1 \u043d\u043e\u043c\u0435\u0440"

    const-string v4, "\u7ecf\u6d4e\u623f \u00b7 1 \u95f4"

    invoke-virtual {v9, v4, v2, v3}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x1

    invoke-virtual {v9, v0, v7, v1, v2}, Lcom/baikal/offline/TripActivity;->hotel(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V

    .line 45
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v0, "Airport \u2192 Montana"

    const-string v2, "\u0410\u044d\u0440\u043e\u043f\u043e\u0440\u0442 \u2192 Montana"

    const-string v3, "\u673a\u573a \u2192 Montana"

    invoke-virtual {v9, v3, v0, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "~5.8 km \u00b7 offline estimate"

    const-string v2, "~5,8 \u043a\u043c \u00b7 \u043e\u0446\u0435\u043d\u043a\u0430"

    const-string v3, "\u7ea6 5.8 km \u00b7 \u79bb\u7ebf\u4f30\u7b97"

    invoke-virtual {v9, v3, v0, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/baikal/offline/TripActivity;->route(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    .line 46
    const-string v0, "Head to Listvyanka"

    const-string v1, "\u0412 \u041b\u0438\u0441\u0442\u0432\u044f\u043d\u043a\u0443"

    const-string v2, "01/20"

    const-string v3, "\u524d\u5f80\u5229\u65af\u7279\u7ef4\u626c\u5361"

    invoke-virtual {v9, v2, v3, v0, v1}, Lcom/baikal/offline/TripActivity;->day(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Jan 20\u201321 \u00b7 1 night"

    const-string v2, "20\u201321 \u044f\u043d\u0432. \u00b7 1 \u043d\u043e\u0447\u044c"

    const-string v3, "1 \u6708 20 \u65e5\u5165\u4f4f \u00b7 21 \u65e5\u9000\u623f \u00b7 1 \u665a"

    invoke-virtual {v9, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Standard double, road view \u00b7 1 room"

    const-string v3, "\u0421\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u044b\u0439 \u0434\u0432\u0443\u0445\u043c\u0435\u0441\u0442\u043d\u044b\u0439 \u043d\u043e\u043c\u0435\u0440, \u0432\u0438\u0434 \u043d\u0430 \u0434\u043e\u0440\u043e\u0433\u0443"

    const-string v4, "\u53ef\u4fef\u77b0\u9053\u8def\u7684\u6807\u51c6\u53cc\u4eba\u623f \u00b7 1 \u95f4"

    invoke-virtual {v9, v4, v2, v3}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v9, v0, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->hotel(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V

    .line 48
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v8

    const-string v0, "Montana \u2192 Legenda"

    const-string v1, "Montana \u2192 \u041b\u0435\u0433\u0435\u043d\u0434\u0430"

    const-string v2, "Montana \u2192 \u4f20\u8bf4\u9152\u5e97"

    invoke-virtual {v9, v2, v0, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "\u7ea6 65 km \u00b7 \u79bb\u7ebf\u4f30\u7b97"

    const-string v5, "~65 km \u00b7 offline estimate"

    const-string v3, "~65 \u043a\u043c \u00b7 \u043e\u0446\u0435\u043d\u043a\u0430"

    invoke-virtual {v9, v6, v5, v3}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const/4 v2, 0x1

    const/16 v18, 0x2

    move-object/from16 v0, p0

    move-object v1, v8

    move-object v7, v3

    move/from16 v3, v18

    move-object/from16 v21, v5

    move-object/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/baikal/offline/TripActivity;->route(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    .line 49
    const-string v0, "Optional: hotel suggests minibuses from Central Market or bus station; confirm departures, fare and stop on the day."

    const-string v1, "\u041e\u0442\u0435\u043b\u044c \u0443\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u043c\u0430\u0440\u0448\u0440\u0443\u0442\u043a\u0438 \u043e\u0442 \u0426\u0435\u043d\u0442\u0440\u0430\u043b\u044c\u043d\u043e\u0433\u043e \u0440\u044b\u043d\u043a\u0430 \u0438\u043b\u0438 \u0430\u0432\u0442\u043e\u0432\u043e\u043a\u0437\u0430\u043b\u0430; \u0443\u0442\u043e\u0447\u043d\u0438\u0442\u0435 \u0440\u0435\u0439\u0441, \u0446\u0435\u043d\u0443 \u0438 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443."

    const-string v2, "\u53ef\u9009\uff1a\u9152\u5e97\u5b98\u7f51\u63d0\u793a\u4ece\u4f0a\u5c14\u5e93\u8328\u514b\u4e2d\u5fc3\u5e02\u573a\u6216\u6c7d\u8f66\u603b\u7ad9\u4e58\u8f66\uff1b\u5b9e\u9645\u73ed\u6b21\u3001\u8f66\u8d39\u4e0e\u505c\u9760\u70b9\u8bf7\u5f53\u5929\u786e\u8ba4\u3002"

    invoke-virtual {v9, v2, v0, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {v9, v8, v0, v1}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 50
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/TripActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const-string v0, "Central market"

    const-string v1, "\u0426\u0435\u043d\u0442\u0440. \u0440\u044b\u043d\u043e\u043a"

    const-string v2, "\u4e2d\u5fc3\u5e02\u573a"

    invoke-virtual {v9, v2, v0, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, v9}, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda4;-><init>(Lcom/baikal/offline/TripActivity;)V

    const v4, -0x1e1115

    invoke-virtual {v9, v0, v4, v13, v1}, Lcom/baikal/offline/TripActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v17, 0x3f800000    # 1.0f

    const/16 v18, 0x6

    const/4 v3, 0x0

    const/16 v22, 0x28

    move-object/from16 v0, p0

    move-object v1, v5

    move/from16 v4, v22

    move-object/from16 v22, v5

    move/from16 v5, v17

    move-object/from16 v23, v6

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const-string v0, "Bus station"

    const-string v1, "\u0410\u0432\u0442\u043e\u0432\u043e\u043a\u0437\u0430\u043b"

    const-string v2, "\u6c7d\u8f66\u603b\u7ad9"

    invoke-virtual {v9, v2, v0, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, v9}, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda5;-><init>(Lcom/baikal/offline/TripActivity;)V

    const v6, -0x1e1115

    invoke-virtual {v9, v0, v6, v13, v1}, Lcom/baikal/offline/TripActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/16 v17, 0x0

    const/16 v4, 0x28

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/TripActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/4 v0, 0x6

    invoke-virtual {v9, v8, v1, v0}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 51
    const-string v0, "Return to Irkutsk"

    const-string v1, "\u0412\u043e\u0437\u0432\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u0432 \u0418\u0440\u043a\u0443\u0442\u0441\u043a"

    const-string v2, "01/21"

    const-string v3, "\u8fd4\u56de\u4f0a\u5c14\u5e93\u8328\u514b"

    invoke-virtual {v9, v2, v3, v0, v1}, Lcom/baikal/offline/TripActivity;->day(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v0, "Legenda \u2192 Montana"

    const-string v2, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430 \u2192 Montana"

    const-string v3, "\u4f20\u8bf4\u9152\u5e97 \u2192 Montana"

    invoke-virtual {v9, v3, v0, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v2, v21

    move-object/from16 v0, v23

    invoke-virtual {v9, v0, v2, v7}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x2

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/baikal/offline/TripActivity;->route(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    .line 53
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Jan 21\u201324 \u00b7 3 nights"

    const-string v2, "21\u201324 \u044f\u043d\u0432. \u00b7 3 \u043d\u043e\u0447\u0438"

    const-string v3, "1 \u6708 21 \u65e5\u5165\u4f4f \u00b7 24 \u65e5\u9000\u623f \u00b7 3 \u665a"

    invoke-virtual {v9, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Bed in 6-bed dorm \u00b7 1 booking"

    const-string v3, "\u041c\u0435\u0441\u0442\u043e \u0432 6-\u043c\u0435\u0441\u0442\u043d\u043e\u043c \u043e\u0431\u0449\u0435\u0436\u0438\u0442\u0438\u0438"

    const-string v4, "6 \u5e8a\u4e0a\u4e0b\u94fa\u5bbf\u820d\u5e8a\u4f4d \u00b7 1 \u95f4"

    invoke-virtual {v9, v4, v2, v3}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v9, v0, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->hotel(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string v0, "Open days"

    const-string v1, "\u0421\u0432\u043e\u0431\u043e\u0434\u043d\u044b\u0435 \u0434\u043d\u0438"

    const-string v2, "01/22\u201323"

    const-string v3, "\u81ea\u7531\u5b89\u6392"

    invoke-virtual {v9, v2, v3, v0, v1}, Lcom/baikal/offline/TripActivity;->day(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "No additional plans supplied; not marked as booked."

    const-string v2, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0445 \u043f\u043b\u0430\u043d\u043e\u0432 \u043d\u0435\u0442; \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043e\u0442\u043c\u0435\u0447\u0435\u043d\u043e \u043a\u0430\u043a \u0437\u0430\u0431\u0440\u043e\u043d\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u043e\u0435."

    const-string v3, "\u76ee\u524d\u6ca1\u6709\u6dfb\u52a0\u8fd9\u4e24\u5929\u7684\u5b89\u6392\uff0c\u4e0d\u64c5\u81ea\u6807\u4e3a\u5df2\u9884\u8ba2\u3002"

    invoke-virtual {v9, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Lcom/baikal/offline/TripActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 55
    const-string v0, "Return flight"

    const-string v1, "\u041e\u0431\u0440\u0430\u0442\u043d\u044b\u0439 \u0440\u0435\u0439\u0441"

    const-string v2, "01/24"

    const-string v3, "\u8fd4\u7a0b"

    invoke-virtual {v9, v2, v3, v0, v1}, Lcom/baikal/offline/TripActivity;->day(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v0, "Montana \u2192 Airport"

    const-string v2, "Montana \u2192 \u0410\u044d\u0440\u043e\u043f\u043e\u0440\u0442"

    const-string v3, "Montana \u2192 \u673a\u573a"

    invoke-virtual {v9, v3, v0, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "~6 km \u00b7 arrive early"

    const-string v2, "~6 \u043a\u043c \u00b7 \u043f\u0440\u0438\u0435\u0437\u0436\u0430\u0439\u0442\u0435 \u0437\u0430\u0440\u0430\u043d\u0435\u0435"

    const-string v3, "\u7ea6 6 km \u00b7 \u63d0\u524d\u5230\u673a\u573a"

    invoke-virtual {v9, v3, v0, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/baikal/offline/TripActivity;->route(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    .line 57
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v9, v10, v11, v12}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v20

    invoke-virtual {v9, v14, v15, v0}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "2 h 55 min"

    const/4 v8, 0x0

    const-string v2, "CA610"

    const-string v3, "19:05"

    const-string v4, "22:00"

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/baikal/offline/TripActivity;->airline(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 58
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Lcom/baikal/offline/TripActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Optional sightseeing \u00b7 not booked"

    const-string v2, "\u041f\u043e \u0436\u0435\u043b\u0430\u043d\u0438\u044e \u00b7 \u043d\u0435 \u0437\u0430\u0431\u0440\u043e\u043d\u0438\u0440\u043e\u0432\u0430\u043d\u043e"

    const-string v3, "\u53ef\u9009\u6e38\u89c8 \u00b7 \u672a\u9884\u7ea6"

    invoke-virtual {v9, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41880000    # 17.0f

    const v3, -0xe7c4b9

    invoke-virtual {v9, v1, v2, v3}, Lcom/baikal/offline/TripActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Baikal Museum is about 0.6 km southeast of Legenda as the crow flies; check opening hours."

    const-string v2, "\u0411\u0430\u0439\u043a\u0430\u043b\u044c\u0441\u043a\u0438\u0439 \u043c\u0443\u0437\u0435\u0439 \u043f\u0440\u0438\u043c\u0435\u0440\u043d\u043e \u0432 0,6 \u043a\u043c \u043a \u044e\u0433\u043e-\u0432\u043e\u0441\u0442\u043e\u043a\u0443 \u043e\u0442 \u043e\u0442\u0435\u043b\u044f \u043f\u043e \u043f\u0440\u044f\u043c\u043e\u0439; \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0447\u0430\u0441\u044b \u0440\u0430\u0431\u043e\u0442\u044b."

    const-string v3, "\u8d1d\u52a0\u5c14\u6e56\u535a\u7269\u9986\u5728\u4f20\u8bf4\u9152\u5e97\u4e1c\u5357\u7ea6 0.6 \u516c\u91cc\u76f4\u7ebf\u8ddd\u79bb\uff0c\u5f00\u653e\u65f6\u95f4\u51fa\u53d1\u524d\u6838\u5b9e\u3002"

    invoke-virtual {v9, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Lcom/baikal/offline/TripActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v9, v0, v1, v2}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const-string v1, "Museum map"

    const-string v2, "\u041a\u0430\u0440\u0442\u0430 \u043c\u0443\u0437\u0435\u044f"

    const-string v3, "\u535a\u7269\u9986\u5730\u56fe"

    invoke-virtual {v9, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, v9}, Lcom/baikal/offline/TripActivity$$ExternalSyntheticLambda6;-><init>(Lcom/baikal/offline/TripActivity;)V

    const v3, -0x1e1115

    invoke-virtual {v9, v1, v3, v13, v2}, Lcom/baikal/offline/TripActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v9, v0, v1, v2}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 59
    iget-object v0, v9, Lcom/baikal/offline/TripActivity;->body:Landroid/widget/LinearLayout;

    const-string v1, "Flights, stays and room types are from your itinerary screenshot. Addresses verified with lodging and airport sites and OSM. No traveler name or booking number stored. Routes are offline estimates, not live traffic."

    const-string v2, "\u0420\u0435\u0439\u0441\u044b, \u0434\u0430\u0442\u044b \u0438 \u043d\u043e\u043c\u0435\u0440\u0430 \u2014 \u0438\u0437 \u0432\u0430\u0448\u0435\u0433\u043e \u0441\u043a\u0440\u0438\u043d\u0448\u043e\u0442\u0430; \u0430\u0434\u0440\u0435\u0441\u0430 \u0441\u0432\u0435\u0440\u0435\u043d\u044b \u0441 \u0441\u0430\u0439\u0442\u0430\u043c\u0438 \u0438 OSM. \u0418\u043c\u044f \u0438 \u043d\u043e\u043c\u0435\u0440 \u0431\u0440\u043e\u043d\u0438 \u043d\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u044b. \u041c\u0430\u0440\u0448\u0440\u0443\u0442\u044b \u043f\u0440\u0438\u0431\u043b\u0438\u0437\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0435."

    const-string v3, "\u822a\u73ed\u3001\u4f4f\u5bbf\u65e5\u671f\u548c\u623f\u578b\u6765\u81ea\u4f60\u7684\u884c\u7a0b\u622a\u56fe\uff1b\u5730\u5740\u6765\u81ea\u4e24\u5bb6\u4f4f\u5bbf\u53ca\u673a\u573a\u5b98\u7f51\uff0c\u5750\u6807\u4e0e OpenStreetMap \u6838\u5bf9\u3002\u6ca1\u6709\u4fdd\u5b58\u4e58\u5ba2\u59d3\u540d\u6216\u8ba2\u7968\u7f16\u53f7\u3002\u8def\u7ebf\u4ec5\u4e3a\u79bb\u7ebf\u4f30\u7b97\uff0c\u4e0d\u662f\u5b9e\u65f6\u4ea4\u901a\u3002"

    invoke-virtual {v9, v3, v1, v2}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Lcom/baikal/offline/TripActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {v9, v0, v1, v2}, Lcom/baikal/offline/TripActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 60
    return-void
.end method

.method taxi(I)V
    .locals 3

    .line 32
    sget-object v0, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object p1, v0, p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430, \u043e\u0442\u0432\u0435\u0437\u0438\u0442\u0435 \u043c\u0435\u043d\u044f \u0441\u044e\u0434\u0430:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/baikal/offline/TripData$Pin;->ru:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/baikal/offline/TripData$Pin;->address:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Please take me here"

    const-string v1, "\u041e\u0442\u0432\u0435\u0437\u0438\u0442\u0435 \u043c\u0435\u043d\u044f \u0441\u044e\u0434\u0430"

    const-string v2, "\u8bf7\u5e26\u6211\u53bb\u8fd9\u91cc"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/TripActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/baikal/offline/TripActivity;->full(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
