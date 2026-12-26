.class final Lcom/baikal/offline/WeatherActivity$Chart;
.super Landroid/view/View;
.source "WeatherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/baikal/offline/WeatherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Chart"
.end annotation


# instance fields
.field brush:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/baikal/offline/WeatherActivity;

.field values:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Lcom/baikal/offline/WeatherActivity;Lorg/json/JSONArray;)V
    .locals 1

    .line 174
    iput-object p1, p0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    iput-object p2, p0, Lcom/baikal/offline/WeatherActivity$Chart;->values:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    .line 175
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    const/high16 v2, 0x41e80000    # 29.0f

    invoke-virtual {v1, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    int-to-float v10, v1

    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    int-to-float v11, v1

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity$Chart;->getHeight()I

    move-result v1

    iget-object v3, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    const/high16 v4, 0x41b80000    # 23.0f

    invoke-virtual {v3, v4}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v12, v1

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/WeatherActivity$Chart;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v10

    iget-object v3, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual {v3, v4}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sub-float v7, v1, v3

    sub-float v13, v12, v11

    const/high16 v14, 0x41f00000    # 30.0f

    mul-float v1, v13, v14

    const/high16 v15, 0x42700000    # 60.0f

    div-float/2addr v1, v15

    add-float v8, v11, v1

    .line 176
    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    iget-object v3, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    invoke-virtual {v3, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 177
    const/16 v1, -0x1e

    move v6, v1

    :goto_0
    const/16 v1, 0x1e

    if-le v6, v1, :cond_3

    .line 178
    const/high16 v1, 0x41400000    # 12.0f

    div-float v16, v7, v1

    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 179
    const/4 v1, 0x0

    move v7, v1

    :goto_1
    const/16 v1, 0xc

    if-lt v7, v1, :cond_0

    .line 180
    return-void

    .line 179
    :cond_0
    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->values:Lorg/json/JSONArray;

    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1

    move/from16 v19, v7

    move/from16 v17, v8

    const v14, -0xa68b85

    goto/16 :goto_3

    :cond_1
    iget-object v2, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    const-string v3, "mean"

    invoke-virtual {v2, v1, v3}, Lcom/baikal/offline/WeatherActivity;->n(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    int-to-float v2, v7

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    mul-float v2, v2, v16

    add-float v6, v10, v2

    sub-float v2, v14, v1

    mul-float/2addr v2, v13

    div-float/2addr v2, v15

    add-float/2addr v2, v11

    iget-object v3, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    const/4 v4, 0x0

    cmpg-float v1, v1, v4

    if-gez v1, :cond_2

    const v1, -0xa75b43

    goto :goto_2

    :cond_2
    const v1, -0x25669f

    :goto_2
    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3e99999a    # 0.3f

    mul-float v1, v1, v16

    sub-float v3, v6, v1

    invoke-static {v8, v2}, Ljava/lang/Math;->min(FF)F

    move-result v4

    add-float v17, v6, v1

    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v18

    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {v1, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    iget-object v5, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    invoke-virtual {v5, v2}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    int-to-float v5, v2

    iget-object v2, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    move/from16 v19, v1

    move-object/from16 v1, p1

    move-object/from16 v20, v2

    move v2, v3

    move v3, v4

    move/from16 v4, v17

    move/from16 v17, v5

    const v14, -0xa68b85

    move/from16 v5, v18

    move v15, v6

    move/from16 v6, v19

    move/from16 v19, v7

    move/from16 v7, v17

    move/from16 v17, v8

    move-object/from16 v8, v20

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v7, v19, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v12

    iget-object v3, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v15, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_3
    add-int/lit8 v7, v19, 0x1

    move/from16 v8, v17

    const/high16 v14, 0x41f00000    # 30.0f

    const/high16 v15, 0x42700000    # 60.0f

    goto/16 :goto_1

    .line 177
    :cond_3
    move/from16 v17, v8

    const v14, -0xa68b85

    rsub-int/lit8 v1, v6, 0x1e

    int-to-float v1, v1

    mul-float/2addr v1, v13

    const/high16 v8, 0x42700000    # 60.0f

    div-float/2addr v1, v8

    add-float v15, v11, v1

    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    const v2, -0x20181d

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    add-float v4, v10, v7

    iget-object v5, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v10

    move v3, v15

    move-object/from16 v16, v5

    move v5, v15

    move v8, v6

    move-object/from16 v6, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v2, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v10, v2

    iget-object v4, v0, Lcom/baikal/offline/WeatherActivity$Chart;->this$0:Lcom/baikal/offline/WeatherActivity;

    invoke-virtual {v4, v3}, Lcom/baikal/offline/WeatherActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v15, v3

    iget-object v3, v0, Lcom/baikal/offline/WeatherActivity$Chart;->brush:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v2, v15, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v8, 0xf

    move/from16 v8, v17

    const/high16 v14, 0x41f00000    # 30.0f

    const/high16 v15, 0x42700000    # 60.0f

    goto/16 :goto_0
.end method
