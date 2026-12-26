.class Lcom/baikal/offline/MainActivity$MapView;
.super Landroid/view/View;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/baikal/offline/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MapView"
.end annotation


# instance fields
.field private baseCache:Lcom/baikal/offline/BaseMapCache;

.field colors:[I

.field cx:F

.field cy:F

.field downX:F

.field downY:F

.field layer:Lcom/baikal/offline/MainActivity$Layer;

.field moved:Z

.field mpp:F

.field paint:Landroid/graphics/Paint;

.field pinch:Landroid/view/ScaleGestureDetector;

.field final reload:Ljava/lang/Runnable;

.field scaling:Z

.field volatile seq:I

.field tap:Landroid/view/GestureDetector;

.field final synthetic this$0:Lcom/baikal/offline/MainActivity;


# direct methods
.method constructor <init>(Lcom/baikal/offline/MainActivity;)V
    .locals 2

    .line 177
    iput-object p1, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 176
    const-wide v0, 0x405a11eb851eb852L    # 104.28

    invoke-static {v0, v1}, Lcom/baikal/offline/MainActivity;->mx(D)F

    move-result v0

    iput v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    const-wide v0, 0x404a23d70a3d70a4L    # 52.28

    invoke-static {v0, v1}, Lcom/baikal/offline/MainActivity;->my(D)F

    move-result v0

    iput v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    const/high16 v0, 0x41200000    # 10.0f

    iput v0, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    new-instance v0, Lcom/baikal/offline/MainActivity$Layer;

    invoke-direct {v0}, Lcom/baikal/offline/MainActivity$Layer;-><init>()V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->layer:Lcom/baikal/offline/MainActivity$Layer;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    iput v0, p0, Lcom/baikal/offline/MainActivity$MapView;->seq:I

    iput-boolean v0, p0, Lcom/baikal/offline/MainActivity$MapView;->moved:Z

    iput-boolean v0, p0, Lcom/baikal/offline/MainActivity$MapView;->scaling:Z

    .line 189
    new-instance v0, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda0;-><init>(Lcom/baikal/offline/MainActivity$MapView;)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->reload:Ljava/lang/Runnable;

    .line 216
    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->colors:[I

    .line 177
    const v0, -0xd0e18

    invoke-virtual {p0, v0}, Lcom/baikal/offline/MainActivity$MapView;->setBackgroundColor(I)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/MainActivity$MapView;->setLayerType(ILandroid/graphics/Paint;)V

    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/baikal/offline/MainActivity$MapView$1;

    invoke-direct {v1, p0}, Lcom/baikal/offline/MainActivity$MapView$1;-><init>(Lcom/baikal/offline/MainActivity$MapView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 178
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/baikal/offline/MainActivity$MapView$2;

    invoke-direct {v1, p0}, Lcom/baikal/offline/MainActivity$MapView$2;-><init>(Lcom/baikal/offline/MainActivity$MapView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->tap:Landroid/view/GestureDetector;

    .line 179
    return-void

    nop

    :array_0
    .array-data 4
        -0x53261b
        -0x362042
        -0x261736
        -0x161825
        -0x2b3846
        -0x714235
        -0x858480
        -0x50607a
        -0x10208
        -0x1760
        -0x2e91
        -0xb559f
        -0x977866
    .end array-data
.end method


# virtual methods
.method clamp(F)F
    .locals 1

    .line 180
    const v0, 0x44bb8000    # 1500.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v0, 0x3f400000    # 0.75f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method drawLabel(Landroid/graphics/Canvas;Ljava/lang/String;FFIILjava/util/ArrayList;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/lang/String;",
            "FFII",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/RectF;",
            ">;)V"
        }
    .end annotation

    .line 251
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p7}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x104

    if-le v0, v1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x26

    if-le v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    const/16 v2, 0x25

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "\u2026"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_1
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    int-to-float p5, p5

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    sub-float v2, p3, v0

    iget-object v3, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v3, v4}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    sub-float p5, p4, p5

    iget-object v3, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v3, v5}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr p5, v3

    add-float/2addr v0, p3

    iget-object v3, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v3, v4}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v0, v3

    iget-object v3, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-virtual {v3, v4}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, p4

    invoke-direct {v1, v2, p5, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :cond_2
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p5, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object p7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p5, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    iget-object p7, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v0, 0x40200000    # 2.5f

    invoke-virtual {p7, v0}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result p7

    int-to-float p7, p7

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p5, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    const p7, -0x505050c

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object p5, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object p7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p5, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_3
    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RectF;

    invoke-static {v0, v1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_4
    :goto_0
    return-void
.end method

.method fill(Landroid/graphics/Canvas;ILandroid/graphics/RectF;F)V
    .locals 2

    .line 219
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p4, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method fit([F)V
    .locals 7

    .line 187
    array-length v0, p1

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x1

    aget v2, p1, v2

    move v3, v2

    move v4, v3

    move v2, v1

    :goto_0
    array-length v5, p1

    if-lt v0, v5, :cond_1

    add-float p1, v1, v2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    add-float v5, v3, v4

    div-float/2addr v5, v0

    sub-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, v1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v2, v0

    sub-float/2addr v4, v3

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v1

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v4, v0

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p0, p1, v5, v0}, Lcom/baikal/offline/MainActivity$MapView;->move(FFF)V

    return-void

    :cond_1
    aget v5, p1, v0

    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    aget v5, p1, v0

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-int/lit8 v5, v0, 0x1

    aget v6, p1, v5

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    aget v5, p1, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-int/lit8 v0, v0, 0x2

    goto :goto_0
.end method

.method synthetic lambda$0$com-baikal-offline-MainActivity$MapView()V
    .locals 0

    .line 189
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->requestData()V

    return-void
.end method

.method synthetic lambda$1$com-baikal-offline-MainActivity$MapView(IFFFFF[Ljava/lang/String;)V
    .locals 8

    .line 195
    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->seq:I

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/baikal/offline/MainActivity$Layer;

    invoke-direct {v0}, Lcom/baikal/offline/MainActivity$Layer;-><init>()V

    iput p2, v0, Lcom/baikal/offline/MainActivity$Layer;->x0:F

    iput p3, v0, Lcom/baikal/offline/MainActivity$Layer;->x1:F

    iput p4, v0, Lcom/baikal/offline/MainActivity$Layer;->y0:F

    iput p5, v0, Lcom/baikal/offline/MainActivity$Layer;->y1:F

    iput p6, v0, Lcom/baikal/offline/MainActivity$Layer;->mpp:F

    .line 196
    const/4 p2, 0x4

    const/4 p3, 0x0

    :try_start_0
    iget-object p4, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object p4, p4, Lcom/baikal/offline/MainActivity;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string p5, "SELECT g.kind,g.ru,g.en,g.zh,g.data FROM bounds b JOIN geom g ON g.id=b.id WHERE b.x1>=? AND b.x0<=? AND b.y1>=? AND b.y0<=? AND g.scale>=? ORDER BY CASE g.kind WHEN 3 THEN -4 WHEN 1 THEN -3 WHEN 2 THEN -2 WHEN 0 THEN -1 ELSE g.kind END LIMIT 85000"

    invoke-virtual {p4, p5, p7}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 197
    :goto_0
    :try_start_1
    invoke-interface {p4}, Landroid/database/Cursor;->moveToNext()Z

    move-result p5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p5, :cond_1

    .line 198
    if-eqz p4, :cond_7

    :try_start_2
    invoke-interface {p4}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 197
    :cond_1
    :try_start_3
    iget p5, p0, Lcom/baikal/offline/MainActivity$MapView;->seq:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eq p1, p5, :cond_3

    .line 198
    if-eqz p4, :cond_2

    :try_start_4
    invoke-interface {p4}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 197
    :cond_2
    return-void

    :cond_3
    :try_start_5
    iget-object p5, v0, Lcom/baikal/offline/MainActivity$Layer;->f:Ljava/util/ArrayList;

    new-instance v7, Lcom/baikal/offline/MainActivity$Feature;

    const/4 v1, 0x0

    invoke-interface {p4, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    const/4 v1, 0x1

    invoke-interface {p4, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v1, 0x2

    invoke-interface {p4, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v1, 0x3

    invoke-interface {p4, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p4, p2}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v6

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/baikal/offline/MainActivity$Feature;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {p5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0

    .line 198
    :catchall_0
    move-exception p5

    if-eqz p4, :cond_4

    :try_start_6
    invoke-interface {p4}, Landroid/database/Cursor;->close()V

    :cond_4
    throw p5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception p4

    goto :goto_1

    :catchall_2
    move-exception p4

    move-object p5, p3

    :goto_1
    if-eqz p5, :cond_6

    if-eq p5, p4, :cond_5

    :try_start_7
    invoke-virtual {p5, p4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    move-object p4, p5

    :cond_6
    throw p4
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    :catch_0
    move-exception p4

    invoke-virtual {p4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p5

    iput-object p5, v0, Lcom/baikal/offline/MainActivity$Layer;->error:Ljava/lang/String;

    const-string p5, "Baikal"

    const-string v1, "Map"

    invoke-static {p5, v1, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 199
    :cond_7
    :goto_2
    const/high16 p4, 0x43160000    # 150.0f

    cmpl-float p4, p6, p4

    if-lez p4, :cond_8

    const-string p4, " AND p.cat=\'place\' AND p.rank>=5"

    goto :goto_3

    :cond_8
    const/high16 p4, 0x42480000    # 50.0f

    cmpl-float p4, p6, p4

    if-lez p4, :cond_9

    const-string p4, " AND p.cat=\'place\' AND p.rank>=3"

    goto :goto_3

    :cond_9
    const/high16 p4, 0x41900000    # 18.0f

    cmpl-float p4, p6, p4

    if-lez p4, :cond_a

    const-string p4, " AND p.cat IN (\'place\',\'transport\',\'sight\')"

    goto :goto_3

    :cond_a
    const-string p4, " AND p.cat!=\'road\'"

    .line 200
    :goto_3
    :try_start_8
    iget-object p5, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object p5, p5, Lcom/baikal/offline/MainActivity;->db:Landroid/database/sqlite/SQLiteDatabase;

    new-instance p6, Ljava/lang/StringBuilder;

    const-string v1, "SELECT p.id,p.x,p.y,p.cat,p.ru,p.en,p.zh,p.rank FROM pbound b JOIN poi p ON p.id=b.id WHERE b.x1>=? AND b.x0<=? AND b.y1>=? AND b.y0<=?"

    invoke-direct {p6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p6, " ORDER BY rank DESC LIMIT 1500"

    invoke-virtual {p4, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p7, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    invoke-virtual {p5, p4, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :goto_4
    :try_start_9
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result p4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    if-nez p4, :cond_b

    if-eqz p2, :cond_f

    :try_start_a
    invoke-interface {p2}, Landroid/database/Cursor;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_5

    :cond_b
    :try_start_b
    iget-object p4, v0, Lcom/baikal/offline/MainActivity$Layer;->p:Ljava/util/ArrayList;

    iget-object p5, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {p5, p2}, Lcom/baikal/offline/MainActivity;->readPoi(Landroid/database/Cursor;)Lcom/baikal/offline/MainActivity$Poi;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p3

    if-eqz p2, :cond_c

    :try_start_c
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    :cond_c
    throw p3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :catchall_4
    move-exception p2

    if-eqz p3, :cond_e

    if-eq p3, p2, :cond_d

    :try_start_d
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d
    move-object p2, p3

    :cond_e
    throw p2
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_1

    :catch_1
    move-exception p2

    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/baikal/offline/MainActivity$Layer;->error:Ljava/lang/String;

    .line 201
    :cond_f
    :goto_5
    iget-object p2, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    new-instance p3, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0, p1, v0}, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda1;-><init>(Lcom/baikal/offline/MainActivity$MapView;ILcom/baikal/offline/MainActivity$Layer;)V

    invoke-virtual {p2, p3}, Lcom/baikal/offline/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 202
    return-void
.end method

.method synthetic lambda$2$com-baikal-offline-MainActivity$MapView(ILcom/baikal/offline/MainActivity$Layer;)V
    .locals 1

    .line 201
    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->seq:I

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object p1, p1, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    if-ne p1, p0, :cond_0

    iput-object p2, p0, Lcom/baikal/offline/MainActivity$MapView;->layer:Lcom/baikal/offline/MainActivity$Layer;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/baikal/offline/Enhance;->applyPoiFilter(Lcom/baikal/offline/MainActivity$MapView;Z)V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    :cond_0
    return-void
.end method

.method limit()V
    .locals 2

    .line 185
    const v0, 0x4889cb03    # 282200.1f

    iget v1, p0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, -0x39461035

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    const v0, 0x483e0a00    # 194600.0f

    iget v1, p0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, -0x38e7f82b

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    return-void
.end method

.method move(FFF)V
    .locals 0

    .line 186
    iput p1, p0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    iput p2, p0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    invoke-virtual {p0, p3}, Lcom/baikal/offline/MainActivity$MapView;->clamp(F)F

    move-result p1

    iput p1, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->limit()V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->schedule()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    .line 221
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const v0, -0xe0f1b

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    # Keep route, GPS, POIs and labels outside the cached vector layer.
    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->baseCache:Lcom/baikal/offline/BaseMapCache;
    if-nez v0, :cache_ready
    new-instance v0, Lcom/baikal/offline/BaseMapCache;
    invoke-direct {v0}, Lcom/baikal/offline/BaseMapCache;-><init>()V
    iput-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->baseCache:Lcom/baikal/offline/BaseMapCache;

    :cache_ready
    move-object v1, v9
    move-object v2, v8
    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->layer:Lcom/baikal/offline/MainActivity$Layer;
    iget v4, v8, Lcom/baikal/offline/MainActivity$MapView;->cx:F
    iget v5, v8, Lcom/baikal/offline/MainActivity$MapView;->cy:F
    iget v6, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F
    iget-boolean v7, v8, Lcom/baikal/offline/MainActivity$MapView;->scaling:Z
    invoke-virtual/range {v0 .. v7}, Lcom/baikal/offline/BaseMapCache;->begin(Landroid/graphics/Canvas;Landroid/view/View;Ljava/lang/Object;FFFZ)Landroid/graphics/Canvas;
    move-result-object v9
    if-eqz v9, :live_overlays
    const/high16 v10, 0x40000000

    .line 223
    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->layer:Lcom/baikal/offline/MainActivity$Layer;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity$Layer;->f:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/16 v12, 0xb

    const/4 v1, 0x4

    const/16 v13, 0x8

    const/4 v14, 0x0

    const/4 v15, 0x1

    if-nez v0, :cond_1e

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->baseCache:Lcom/baikal/offline/BaseMapCache;
    move-object/from16 v1, p1
    invoke-virtual {v0, v9, v1}, Lcom/baikal/offline/BaseMapCache;->finish(Landroid/graphics/Canvas;Landroid/graphics/Canvas;)V

    :live_overlays
    move-object/from16 v9, p1
    .line 222
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v0, v10

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v10

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v0, 0x3f800000    # 1.0f

    iget v1, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    div-float/2addr v0, v1

    const/high16 v1, -0x40800000    # -1.0f

    iget v2, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    div-float/2addr v1, v2

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    iget v0, v8, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    neg-float v0, v0

    iget v1, v8, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    neg-float v1, v1

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    const/16 v12, 0xb
    const/4 v1, 0x4
    const/16 v13, 0x8
    const/4 v14, 0x0
    const/4 v15, 0x1

    .line 227
    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->route:[F

    const/high16 v7, 0x40b00000    # 5.5f

    const/high16 v6, 0x41100000    # 9.0f

    const/16 v16, 0x2

    if-eqz v0, :cond_1

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->route:[F

    array-length v0, v0

    if-lt v0, v1, :cond_1

    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->route:[F

    aget v0, v0, v14

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v1, v1, Lcom/baikal/offline/MainActivity;->route:[F

    aget v1, v1, v15

    invoke-virtual {v5, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    move/from16 v0, v16

    :goto_1
    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v1, v1, Lcom/baikal/offline/MainActivity;->route:[F

    array-length v1, v1

    if-lt v0, v1, :cond_0

    iget v0, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float v4, v0, v6

    const/16 v17, 0x0

    const/4 v3, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v5

    move-object/from16 v18, v5

    move/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Lcom/baikal/offline/MainActivity$MapView;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;IFZ)V

    iget v0, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float v4, v0, v7

    const/4 v5, 0x0

    const v3, -0xf17c5b

    move-object/from16 v0, p0

    move-object/from16 v2, v18

    invoke-virtual/range {v0 .. v5}, Lcom/baikal/offline/MainActivity$MapView;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;IFZ)V

    goto :goto_2

    :cond_0
    move-object/from16 v18, v5

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v1, v1, Lcom/baikal/offline/MainActivity;->route:[F

    aget v1, v1, v0

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v2, v2, Lcom/baikal/offline/MainActivity;->route:[F

    add-int/lit8 v3, v0, 0x1

    aget v2, v2, v3

    move-object/from16 v3, v18

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, 0x2

    move-object v5, v3

    goto :goto_1

    .line 228
    :cond_1
    :goto_2
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 229
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v1, v4}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    const-string v1, "sans-serif"

    invoke-static {v1, v14}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 231
    move v3, v14

    :goto_3
    const/4 v2, 0x3

    const/4 v0, 0x0

    if-lt v3, v2, :cond_1b

    .line 233
    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->layer:Lcom/baikal/offline/MainActivity$Layer;

    iget-object v3, v3, Lcom/baikal/offline/MainActivity$Layer;->p:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_4
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v10, -0x1

    const/high16 v11, 0x41200000    # 10.0f

    if-nez v3, :cond_13

    .line 237
    iget v3, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    const/high16 v7, 0x41d80000    # 27.0f

    cmpg-float v3, v3, v7

    if-gez v3, :cond_5

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->layer:Lcom/baikal/offline/MainActivity$Layer;

    iget-object v3, v3, Lcom/baikal/offline/MainActivity$Layer;->f:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_5
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2

    move v13, v2

    move v15, v4

    move v12, v6

    goto/16 :goto_7

    :cond_2
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/baikal/offline/MainActivity$Feature;

    iget v7, v3, Lcom/baikal/offline/MainActivity$Feature;->kind:I

    if-lt v7, v13, :cond_4

    iget v7, v3, Lcom/baikal/offline/MainActivity$Feature;->kind:I

    if-gt v7, v12, :cond_4

    iget v7, v3, Lcom/baikal/offline/MainActivity$Feature;->labelX:F

    invoke-virtual {v8, v7}, Lcom/baikal/offline/MainActivity$MapView;->sx(F)F

    move-result v7

    iget v1, v3, Lcom/baikal/offline/MainActivity$Feature;->labelY:F

    invoke-virtual {v8, v1}, Lcom/baikal/offline/MainActivity$MapView;->sy(F)F

    move-result v18

    cmpg-float v1, v7, v0

    if-ltz v1, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, v7, v1

    if-gtz v1, :cond_4

    cmpg-float v1, v18, v0

    if-ltz v1, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, v18, v1

    if-lez v1, :cond_3

    goto :goto_5

    :cond_3
    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v3, Lcom/baikal/offline/MainActivity$Feature;->ru:Ljava/lang/String;

    iget-object v2, v3, Lcom/baikal/offline/MainActivity$Feature;->en:Ljava/lang/String;

    iget-object v3, v3, Lcom/baikal/offline/MainActivity$Feature;->zh:Ljava/lang/String;

    invoke-virtual {v1, v0, v2, v3}, Lcom/baikal/offline/MainActivity;->name(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v0, v11}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v21

    const v22, -0x9aa4b5

    const/4 v3, 0x0

    move-object/from16 v0, p0

    const/high16 v12, 0x41400000    # 12.0f

    move-object/from16 v1, p1

    const/4 v13, 0x3

    move v3, v7

    move v7, v4

    move/from16 v4, v18

    move-object/from16 v20, v5

    move/from16 v5, v21

    move v12, v6

    move/from16 v6, v22

    move v15, v7

    move-object/from16 v7, v20

    invoke-virtual/range {v0 .. v7}, Lcom/baikal/offline/MainActivity$MapView;->drawLabel(Landroid/graphics/Canvas;Ljava/lang/String;FFIILjava/util/ArrayList;)V

    move v6, v12

    move v2, v13

    move v4, v15

    move-object/from16 v5, v20

    goto :goto_6

    :cond_4
    move v13, v2

    move v15, v4

    move-object/from16 v20, v5

    move v12, v6

    :goto_6
    const/4 v0, 0x0

    const/16 v12, 0xb

    const/16 v13, 0x8

    const/4 v15, 0x1

    goto :goto_5

    :cond_5
    move v13, v2

    move v15, v4

    move v12, v6

    .line 238
    :goto_7
    move v0, v14

    :goto_8
    if-lt v0, v13, :cond_f

    .line 239
    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    if-eqz v0, :cond_6

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/baikal/offline/MainActivity;->mx(D)F

    move-result v0

    invoke-virtual {v8, v0}, Lcom/baikal/offline/MainActivity$MapView;->sx(F)F

    move-result v0

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v1, v1, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    invoke-virtual {v1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/baikal/offline/MainActivity;->my(D)F

    move-result v1

    invoke-virtual {v8, v1}, Lcom/baikal/offline/MainActivity$MapView;->sy(F)F

    move-result v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    const v3, 0x303288ff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v2, v11}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v3, v3, Lcom/baikal/offline/MainActivity;->fix:Landroid/location/Location;

    invoke-virtual {v3}, Landroid/location/Location;->getAccuracy()F

    move-result v3

    iget v4, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v2, v12}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    const v3, -0xd7831f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v3, 0x40d00000    # 6.5f

    invoke-virtual {v2, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 240
    :cond_6
    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    const/high16 v6, 0x41000000    # 8.0f

    if-eqz v0, :cond_7

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget v0, v0, Lcom/baikal/offline/MainActivity$Poi;->x:F

    invoke-virtual {v8, v0}, Lcom/baikal/offline/MainActivity$MapView;->sx(F)F

    move-result v0

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v1, v1, Lcom/baikal/offline/MainActivity;->selected:Lcom/baikal/offline/MainActivity$Poi;

    iget v1, v1, Lcom/baikal/offline/MainActivity$Poi;->y:F

    invoke-virtual {v8, v1}, Lcom/baikal/offline/MainActivity$MapView;->sy(F)F

    move-result v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v2, v15}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    const v3, -0x23a8c3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v2, v6}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 241
    :cond_7
    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->route:[F

    const/high16 v7, 0x40e00000    # 7.0f

    if-eqz v0, :cond_8

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->route:[F

    array-length v0, v0

    if-lez v0, :cond_8

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->route:[F

    aget v0, v0, v14

    invoke-virtual {v8, v0}, Lcom/baikal/offline/MainActivity$MapView;->sx(F)F

    move-result v0

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v1, v1, Lcom/baikal/offline/MainActivity;->route:[F

    const/16 v22, 0x1

    aget v1, v1, v22

    invoke-virtual {v8, v1}, Lcom/baikal/offline/MainActivity$MapView;->sy(F)F

    move-result v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    const v3, -0xff8080

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v2, v7}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_9

    :cond_8
    const/16 v22, 0x1

    .line 243
    :goto_9
    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v1, 0x42aa0000    # 85.0f

    invoke-virtual {v0, v1}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    iget v1, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    div-double/2addr v0, v2

    const-wide/high16 v4, 0x4014000000000000L    # 5.0

    cmpl-double v4, v0, v4

    if-ltz v4, :cond_9

    const/4 v15, 0x5

    goto :goto_a

    :cond_9
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    cmpl-double v0, v0, v4

    if-ltz v0, :cond_a

    move/from16 v15, v16

    goto :goto_a

    :cond_a
    move/from16 v15, v22

    :goto_a
    int-to-double v0, v15

    mul-double/2addr v2, v0

    double-to-float v10, v2

    iget v0, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    div-float v0, v10, v0

    .line 244
    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v12, v1

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v3, 0x42100000    # 36.0f

    invoke-virtual {v2, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v13, v1

    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v2, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v12, v2

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v4, 0x41a80000    # 21.0f

    invoke-virtual {v3, v4}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v13, v3

    iget-object v4, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v5, 0x42480000    # 50.0f

    invoke-virtual {v4, v5}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-float/2addr v4, v12

    iget-object v5, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-virtual {v5, v14}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v5, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v5, v14}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v13

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v2, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const v15, -0x1105060b

    invoke-virtual {v8, v9, v15, v1, v2}, Lcom/baikal/offline/MainActivity$MapView;->fill(Landroid/graphics/Canvas;ILandroid/graphics/RectF;F)V

    .line 245
    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget v2, Lcom/baikal/offline/MainActivity;->INK:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {v2, v5}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    add-float v16, v12, v0

    iget-object v5, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v12

    move v2, v13

    move/from16 v3, v16

    move v4, v13

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v0, v14}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    sub-float v2, v13, v0

    iget-object v5, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v3, v12

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v0, v14}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    sub-float v2, v13, v0

    iget-object v5, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v16

    move/from16 v3, v16

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 246
    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v1, v11}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v0, 0x447a0000    # 1000.0f

    cmpl-float v0, v10, v0

    if-ltz v0, :cond_b

    new-instance v0, Ljava/lang/StringBuilder;

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v10, v1

    invoke-static {v10}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " km"

    goto :goto_b

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    float-to-int v1, v10

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " m"

    :goto_b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v1, v7}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v13, v1

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v12, v13, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 247
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v2, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v8, v9, v15, v0, v4}, Lcom/baikal/offline/MainActivity$MapView;->fill(Landroid/graphics/Canvas;ILandroid/graphics/RectF;F)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget v1, Lcom/baikal/offline/MainActivity;->INK:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v1, v11}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v0, v7}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v2, v7}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    const-string v3, "\u00a9 OpenStreetMap contributors \u2022 ODbL"

    invoke-virtual {v9, v3, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 248
    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-boolean v0, v0, Lcom/baikal/offline/MainActivity;->ready:Z

    if-eqz v0, :cond_c

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->layer:Lcom/baikal/offline/MainActivity$Layer;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity$Layer;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    :cond_c
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v1, v6}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v2, v6}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v3

    iget-object v4, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v5, 0x42900000    # 72.0f

    invoke-virtual {v4, v5}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v5, 0x42500000    # 52.0f

    invoke-virtual {v4, v5}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v1, v7}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const v2, -0x505060b

    invoke-virtual {v8, v9, v2, v0, v1}, Lcom/baikal/offline/MainActivity$MapView;->fill(Landroid/graphics/Canvas;ILandroid/graphics/RectF;F)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget v1, Lcom/baikal/offline/MainActivity;->INK:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-boolean v0, v0, Lcom/baikal/offline/MainActivity;->ready:Z

    if-nez v0, :cond_d

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const-string v1, "Loading map\u2026"

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    const-string v3, "\u52a0\u8f7d\u79bb\u7ebf\u5730\u56fe\u2026"

    goto :goto_c

    :cond_d
    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const-string v1, "Map read error"

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043a\u0430\u0440\u0442\u044b"

    const-string v3, "\u5730\u56fe\u8bfb\u53d6\u5f02\u5e38"

    :goto_c
    invoke-virtual {v0, v3, v1, v2}, Lcom/baikal/offline/MainActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v3, 0x42080000    # 34.0f

    invoke-virtual {v2, v3}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 249
    :cond_e
    invoke-static/range {p0 .. p1}, Lcom/baikal/offline/Enhance;->draw(Lcom/baikal/offline/MainActivity$MapView;Landroid/graphics/Canvas;)V

    return-void

    .line 238
    :cond_f
    const/4 v4, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    const/16 v22, 0x1

    sget-object v1, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/baikal/offline/TripData$Pin;->x()F

    move-result v2

    invoke-virtual {v8, v2}, Lcom/baikal/offline/MainActivity$MapView;->sx(F)F

    move-result v2

    invoke-virtual {v1}, Lcom/baikal/offline/TripData$Pin;->y()F

    move-result v1

    invoke-virtual {v8, v1}, Lcom/baikal/offline/MainActivity$MapView;->sy(F)F

    move-result v1

    cmpg-float v3, v2, v4

    if-ltz v3, :cond_12

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v2, v3

    if-gtz v3, :cond_12

    cmpg-float v3, v1, v4

    if-ltz v3, :cond_12

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v1, v3

    if-lez v3, :cond_10

    goto :goto_e

    :cond_10
    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v3, v6}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    iget-object v6, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v2, v1, v3, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget v6, Lcom/baikal/offline/MainActivity;->TEAL:I

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v6, 0x41180000    # 9.5f

    invoke-virtual {v3, v6}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    iget-object v6, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v2, v1, v3, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    iget-object v6, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v6, v7}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    if-nez v0, :cond_11

    const-string v3, "\u2708"

    goto :goto_d

    :cond_11
    const-string v3, "\u2605"

    :goto_d
    iget-object v6, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-virtual {v6, v7}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v1, v6

    iget-object v6, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v3, v2, v1, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_12
    :goto_e
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_8

    .line 233
    :cond_13
    move v13, v2

    move-object/from16 v20, v5

    move v12, v6

    move/from16 v22, v15

    const/high16 v5, 0x40000000    # 2.0f

    move v15, v4

    move v4, v0

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/baikal/offline/MainActivity$Poi;

    iget v1, v0, Lcom/baikal/offline/MainActivity$Poi;->x:F

    invoke-virtual {v8, v1}, Lcom/baikal/offline/MainActivity$MapView;->sx(F)F

    move-result v3

    iget v1, v0, Lcom/baikal/offline/MainActivity$Poi;->y:F

    invoke-virtual {v8, v1}, Lcom/baikal/offline/MainActivity$MapView;->sy(F)F

    move-result v6

    cmpg-float v1, v3, v4

    if-ltz v1, :cond_1a

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, v3, v1

    if-gtz v1, :cond_1a

    cmpg-float v1, v6, v4

    if-ltz v1, :cond_1a

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, v6, v1

    if-lez v1, :cond_14

    move v0, v4

    move v10, v5

    move v6, v12

    move v2, v13

    move v4, v15

    move-object/from16 v5, v20

    move/from16 v15, v22

    goto/16 :goto_11

    .line 234
    :cond_14
    iget-object v1, v0, Lcom/baikal/offline/MainActivity$Poi;->cat:Ljava/lang/String;

    const-string v2, "place"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v2, v0, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    iget-object v10, v0, Lcom/baikal/offline/MainActivity$Poi;->en:Ljava/lang/String;

    iget-object v11, v0, Lcom/baikal/offline/MainActivity$Poi;->zh:Ljava/lang/String;

    invoke-virtual {v1, v2, v10, v11}, Lcom/baikal/offline/MainActivity;->name(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget v0, v0, Lcom/baikal/offline/MainActivity$Poi;->rank:I

    const/4 v10, 0x7

    if-lt v0, v10, :cond_15

    const/16 v0, 0x11

    goto :goto_f

    :cond_15
    const/16 v0, 0xd

    :goto_f
    int-to-float v0, v0

    invoke-virtual {v1, v0}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v10

    sget v11, Lcom/baikal/offline/MainActivity;->INK:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v19, v4

    move v4, v6

    move/from16 v23, v5

    move v5, v10

    move v6, v11

    move v10, v7

    move-object/from16 v7, v20

    invoke-virtual/range {v0 .. v7}, Lcom/baikal/offline/MainActivity$MapView;->drawLabel(Landroid/graphics/Canvas;Ljava/lang/String;FFIILjava/util/ArrayList;)V

    move v7, v10

    move v6, v12

    move v2, v13

    move v4, v15

    move/from16 v0, v19

    move-object/from16 v5, v20

    move/from16 v15, v22

    move/from16 v10, v23

    const/16 v12, 0xb

    const/16 v13, 0x8

    goto/16 :goto_4

    .line 235
    :cond_16
    move/from16 v19, v4

    move/from16 v23, v5

    iget v1, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    const/high16 v2, 0x41b00000    # 22.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_17

    iget v1, v0, Lcom/baikal/offline/MainActivity$Poi;->rank:I

    if-ge v1, v13, :cond_17

    goto :goto_10

    :cond_17
    iget-object v1, v0, Lcom/baikal/offline/MainActivity$Poi;->cat:Ljava/lang/String;

    invoke-virtual {v8, v1}, Lcom/baikal/offline/MainActivity$MapView;->poiColor(Ljava/lang/String;)I

    move-result v5

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v1, v7}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v3, v6, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {v1, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v3, v6, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v1, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    const/high16 v2, 0x40c00000    # 6.0f

    cmpg-float v1, v1, v2

    if-lez v1, :cond_18

    iget v1, v0, Lcom/baikal/offline/MainActivity$Poi;->rank:I

    if-lt v1, v13, :cond_19

    :cond_18
    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v2, v0, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    iget-object v4, v0, Lcom/baikal/offline/MainActivity$Poi;->en:Ljava/lang/String;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity$Poi;->zh:Ljava/lang/String;

    invoke-virtual {v1, v2, v4, v0}, Lcom/baikal/offline/MainActivity;->name(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v0, v15}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    sub-float v4, v6, v0

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v0, v11}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v10, v5

    move v5, v6

    move v6, v10

    move v10, v7

    move-object/from16 v7, v20

    invoke-virtual/range {v0 .. v7}, Lcom/baikal/offline/MainActivity$MapView;->drawLabel(Landroid/graphics/Canvas;Ljava/lang/String;FFIILjava/util/ArrayList;)V

    move v7, v10

    :cond_19
    :goto_10
    move v6, v12

    move v2, v13

    move v4, v15

    move/from16 v0, v19

    move-object/from16 v5, v20

    move/from16 v15, v22

    move/from16 v10, v23

    const/16 v12, 0xb

    const/16 v13, 0x8

    goto/16 :goto_4

    .line 233
    :cond_1a
    move/from16 v19, v4

    move/from16 v23, v5

    move v10, v7

    move v6, v12

    move v2, v13

    move v4, v15

    move/from16 v0, v19

    move-object/from16 v5, v20

    move/from16 v15, v22

    move/from16 v10, v23

    :goto_11
    const/16 v12, 0xb

    const/16 v13, 0x8

    goto/16 :goto_4

    .line 231
    :cond_1b
    move/from16 v19, v0

    move-object/from16 v20, v5

    move v12, v6

    move/from16 v23, v10

    move/from16 v22, v15

    move v15, v4

    move v10, v7

    sget-object v0, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Lcom/baikal/offline/TripData$Pin;->x()F

    move-result v1

    invoke-virtual {v8, v1}, Lcom/baikal/offline/MainActivity$MapView;->sx(F)F

    move-result v11

    invoke-virtual {v0}, Lcom/baikal/offline/TripData$Pin;->y()F

    move-result v1

    invoke-virtual {v8, v1}, Lcom/baikal/offline/MainActivity$MapView;->sy(F)F

    move-result v13

    cmpg-float v1, v11, v19

    if-ltz v1, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, v11, v1

    if-gtz v1, :cond_1d

    cmpg-float v1, v13, v19

    if-ltz v1, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, v13, v1

    if-lez v1, :cond_1c

    move/from16 v17, v3

    move-object/from16 v2, v20

    goto :goto_12

    :cond_1c
    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget v1, v1, Lcom/baikal/offline/MainActivity;->lang:I

    invoke-virtual {v0, v1}, Lcom/baikal/offline/TripData$Pin;->label(I)Ljava/lang/String;

    move-result-object v2

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v0, v1}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    sub-float v4, v13, v0

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v5

    sget v6, Lcom/baikal/offline/MainActivity;->TEAL:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v17, v3

    move v3, v11

    move-object/from16 v7, v20

    invoke-virtual/range {v0 .. v7}, Lcom/baikal/offline/MainActivity$MapView;->drawLabel(Landroid/graphics/Canvas;Ljava/lang/String;FFIILjava/util/ArrayList;)V

    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v11, v1

    iget-object v3, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v3, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v13, v3

    iget-object v4, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v4, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v11, v4

    iget-object v4, v8, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v4, v2}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v13, v2

    invoke-direct {v0, v1, v3, v11, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v2, v20

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_1d
    move/from16 v17, v3

    move-object/from16 v2, v20

    :goto_12
    add-int/lit8 v3, v17, 0x1

    move-object v5, v2

    move v7, v10

    move v6, v12

    move v4, v15

    move/from16 v15, v22

    move/from16 v10, v23

    const/16 v12, 0xb

    const/16 v13, 0x8

    goto/16 :goto_3

    .line 223
    :cond_1e
    move/from16 v23, v10

    move/from16 v22, v15

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/baikal/offline/MainActivity$Feature;

    iget v10, v7, Lcom/baikal/offline/MainActivity$Feature;->kind:I

    if-gt v10, v1, :cond_1f

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->colors:[I

    aget v1, v1, v10

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v7, Lcom/baikal/offline/MainActivity$Feature;->p:Landroid/graphics/Path;

    iget-object v1, v8, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    move/from16 v10, v23

    goto/16 :goto_0

    .line 224
    :cond_1f
    const/16 v0, 0x8

    if-lt v10, v0, :cond_21

    const/16 v1, 0xb

    if-gt v10, v1, :cond_21

    iget-object v2, v7, Lcom/baikal/offline/MainActivity$Feature;->p:Landroid/graphics/Path;

    if-ne v10, v0, :cond_20

    const v0, -0x343b49

    goto :goto_13

    :cond_20
    const v0, -0x385583

    :goto_13
    move v3, v0

    invoke-virtual {v8, v10}, Lcom/baikal/offline/MainActivity$MapView;->width(I)F

    move-result v0

    const v1, 0x3fb33333    # 1.4f

    add-float/2addr v0, v1

    iget v1, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float v4, v0, v1

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object v1, v9

    invoke-virtual/range {v0 .. v5}, Lcom/baikal/offline/MainActivity$MapView;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;IFZ)V

    .line 225
    :cond_21
    iget-object v2, v7, Lcom/baikal/offline/MainActivity$Feature;->p:Landroid/graphics/Path;

    iget-object v0, v8, Lcom/baikal/offline/MainActivity$MapView;->colors:[I

    aget v3, v0, v10

    invoke-virtual {v8, v10}, Lcom/baikal/offline/MainActivity$MapView;->width(I)F

    move-result v0

    iget v1, v8, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float v4, v0, v1

    const/4 v0, 0x6

    if-eq v10, v0, :cond_22

    const/4 v0, 0x7

    if-eq v10, v0, :cond_22

    const/16 v0, 0xc

    if-eq v10, v0, :cond_22

    move v5, v14

    goto :goto_14

    :cond_22
    move/from16 v5, v22

    :goto_14
    move-object/from16 v0, p0

    move-object v1, v9

    invoke-virtual/range {v0 .. v5}, Lcom/baikal/offline/MainActivity$MapView;->stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;IFZ)V

    move/from16 v10, v23

    goto/16 :goto_0
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 188
    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->schedule()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-static/range {p0 .. p1}, Lcom/baikal/offline/Enhance;->touch(Lcom/baikal/offline/MainActivity$MapView;Landroid/view/MotionEvent;)V


    .line 205
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->tap:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 206
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/baikal/offline/MainActivity$MapView;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/baikal/offline/MainActivity$MapView;->downY:F

    iput-boolean v1, p0, Lcom/baikal/offline/MainActivity$MapView;->moved:Z

    return v2

    .line 207
    :cond_0
    const/4 v3, 0x6

    if-ne v0, v3, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    if-nez v0, :cond_1

    move v1, v2

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ge v1, v0, :cond_2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/baikal/offline/MainActivity$MapView;->downX:F

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/baikal/offline/MainActivity$MapView;->downY:F

    :cond_2
    iput-boolean v2, p0, Lcom/baikal/offline/MainActivity$MapView;->moved:Z

    return v2

    .line 208
    :cond_3
    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-ne v1, v2, :cond_5

    iget-object v1, p0, Lcom/baikal/offline/MainActivity$MapView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/baikal/offline/MainActivity$MapView;->downX:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v3, p0, Lcom/baikal/offline/MainActivity$MapView;->downY:F

    sub-float/2addr v1, v3

    iget v3, p0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    iget v4, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    iput v3, p0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    iget v3, p0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    iget v4, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    iput v3, p0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iput v3, p0, Lcom/baikal/offline/MainActivity$MapView;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/baikal/offline/MainActivity$MapView;->downY:F

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->limit()V

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    add-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_4

    iput-boolean v2, p0, Lcom/baikal/offline/MainActivity$MapView;->moved:Z

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->schedule()V

    :cond_4
    return v2

    .line 209
    :cond_5
    if-ne v0, v2, :cond_6

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->schedule()V

    :cond_6
    return v2
.end method

.method poiColor(Ljava/lang/String;)I
    .locals 1

    .line 250
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :goto_0
    goto :goto_1

    :sswitch_0
    const-string v0, "transport"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const p1, -0xc7927b

    return p1

    :sswitch_1
    const-string v0, "sight"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const p1, -0x75a75b

    return p1

    :sswitch_2
    const-string v0, "stay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const p1, -0xeb906a

    return p1

    :sswitch_3
    const-string v0, "shop"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const p1, -0xcb7ba2

    return p1

    :sswitch_4
    const-string v0, "food"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const p1, -0x419dc8

    return p1

    :sswitch_5
    const-string v0, "health"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const p1, -0x3ebbb3

    return p1

    :goto_1
    const p1, -0x98828d

    return p1

    :sswitch_data_0
    .sparse-switch
        -0x48cafda4 -> :sswitch_5
        0x300c5e -> :sswitch_4
        0x35daf6 -> :sswitch_3
        0x360659 -> :sswitch_2
        0x685d99d -> :sswitch_1
        0x3ec2f729 -> :sswitch_0
    .end sparse-switch
.end method

.method requestData()V
    .locals 12

    .line 192
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-boolean v0, v0, Lcom/baikal/offline/MainActivity;->ready:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v0

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->map:Lcom/baikal/offline/MainActivity$MapView;

    if-eq v0, p0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->seq:I

    add-int/lit8 v4, v0, 0x1

    iput v4, p0, Lcom/baikal/offline/MainActivity$MapView;->seq:I

    iget v9, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    .line 193
    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v9

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v1, v2

    sub-float v5, v0, v1

    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v9

    mul-float/2addr v1, v2

    add-float v6, v0, v1

    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v9

    mul-float/2addr v1, v2

    sub-float v7, v0, v1

    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v9

    mul-float/2addr v1, v2

    add-float v8, v0, v1

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const v11, 0x3f3851ec    # 0.72f

    mul-float/2addr v11, v9

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    filled-new-array {v0, v1, v2, v3, v10}, [Ljava/lang/String;

    move-result-object v10

    .line 195
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda2;

    move-object v2, v1

    move-object v3, p0

    invoke-direct/range {v2 .. v10}, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda2;-><init>(Lcom/baikal/offline/MainActivity$MapView;IFFFFF[Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 203
    return-void

    .line 192
    :cond_1
    :goto_0
    return-void
.end method

.method schedule()V
    .locals 4

    .line 190
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity$MapView;->reload:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object v0, v0, Lcom/baikal/offline/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity$MapView;->reload:Ljava/lang/Runnable;

    const-wide/16 v2, 0x8c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method select(FF)V
    .locals 17

    invoke-static/range {p0 .. p2}, Lcom/baikal/offline/Enhance;->select(Lcom/baikal/offline/MainActivity$MapView;FF)Z
    move-result v0
    if-eqz v0, :baikal_not_custom
    return-void
    :baikal_not_custom


    .line 212
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iget-boolean v2, v2, Lcom/baikal/offline/MainActivity;->chooseStart:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual/range {p0 .. p1}, Lcom/baikal/offline/MainActivity$MapView;->wx(F)F

    move-result v4

    iput v4, v2, Lcom/baikal/offline/MainActivity;->startX:F

    iget-object v2, v0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v0, v1}, Lcom/baikal/offline/MainActivity$MapView;->wy(F)F

    move-result v1

    iput v1, v2, Lcom/baikal/offline/MainActivity;->startY:F

    iget-object v1, v0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    iput-boolean v3, v1, Lcom/baikal/offline/MainActivity;->chooseStart:Z

    iget-object v1, v0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v1}, Lcom/baikal/offline/MainActivity;->updateFooter()V

    iget-object v1, v0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v1}, Lcom/baikal/offline/MainActivity;->modeMenu()V

    return-void

    .line 213
    :cond_0
    iget-object v2, v0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    const/high16 v4, 0x41e80000    # 29.0f

    invoke-virtual {v2, v4}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v2

    iget-object v5, v0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v5, v4}, Lcom/baikal/offline/MainActivity;->dp(F)I

    move-result v4

    mul-int/2addr v2, v4

    int-to-float v2, v2

    const/4 v4, 0x0

    move v5, v3

    :goto_0
    const/4 v6, 0x3

    if-lt v5, v6, :cond_5

    if-eqz v4, :cond_1

    iget-object v1, v0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v1, v4, v3}, Lcom/baikal/offline/MainActivity;->showPoi(Lcom/baikal/offline/MainActivity$Poi;Z)V

    return-void

    :cond_1
    iget-object v5, v0, Lcom/baikal/offline/MainActivity$MapView;->layer:Lcom/baikal/offline/MainActivity$Layer;

    iget-object v5, v5, Lcom/baikal/offline/MainActivity$Layer;->p:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_4

    .line 214
    if-nez v4, :cond_3

    invoke-virtual/range {p0 .. p1}, Lcom/baikal/offline/MainActivity$MapView;->wx(F)F

    move-result v10

    invoke-virtual {v0, v1}, Lcom/baikal/offline/MainActivity$MapView;->wy(F)F

    move-result v11

    new-instance v4, Lcom/baikal/offline/MainActivity$Poi;

    const-string v15, ""

    const/16 v16, 0x0

    const-wide/16 v8, -0x1

    const-string v12, "pin"

    const-string v13, ""

    const-string v14, ""

    move-object v7, v4

    invoke-direct/range {v7 .. v16}, Lcom/baikal/offline/MainActivity$Poi;-><init>(JFFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_3
    iget-object v1, v0, Lcom/baikal/offline/MainActivity$MapView;->this$0:Lcom/baikal/offline/MainActivity;

    invoke-virtual {v1, v4, v3}, Lcom/baikal/offline/MainActivity;->showPoi(Lcom/baikal/offline/MainActivity$Poi;Z)V

    .line 215
    return-void

    .line 213
    :cond_4
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/baikal/offline/MainActivity$Poi;

    iget v7, v5, Lcom/baikal/offline/MainActivity$Poi;->x:F

    invoke-virtual {v0, v7}, Lcom/baikal/offline/MainActivity$MapView;->sx(F)F

    move-result v7

    sub-float v7, v7, p1

    iget v8, v5, Lcom/baikal/offline/MainActivity$Poi;->y:F

    invoke-virtual {v0, v8}, Lcom/baikal/offline/MainActivity$MapView;->sy(F)F

    move-result v8

    sub-float/2addr v8, v1

    mul-float/2addr v7, v7

    mul-float/2addr v8, v8

    add-float/2addr v7, v8

    cmpg-float v8, v7, v2

    if-gez v8, :cond_2

    move-object v4, v5

    move v2, v7

    goto :goto_1

    :cond_5
    sget-object v6, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    aget-object v6, v6, v5

    invoke-virtual {v6}, Lcom/baikal/offline/TripData$Pin;->x()F

    move-result v7

    invoke-virtual {v0, v7}, Lcom/baikal/offline/MainActivity$MapView;->sx(F)F

    move-result v7

    sub-float v7, v7, p1

    invoke-virtual {v6}, Lcom/baikal/offline/TripData$Pin;->y()F

    move-result v8

    invoke-virtual {v0, v8}, Lcom/baikal/offline/MainActivity$MapView;->sy(F)F

    move-result v8

    sub-float/2addr v8, v1

    mul-float/2addr v7, v7

    mul-float/2addr v8, v8

    add-float/2addr v7, v8

    cmpg-float v8, v7, v2

    if-gez v8, :cond_6

    invoke-virtual {v6}, Lcom/baikal/offline/TripData$Pin;->poi()Lcom/baikal/offline/MainActivity$Poi;

    move-result-object v2

    move-object v4, v2

    move v2, v7

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0
.end method

.method stroke(Landroid/graphics/Canvas;Landroid/graphics/Path;IFZ)V
    .locals 4

    .line 218
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p3, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p3, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p3, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object p3, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    if-eqz p5, :cond_0

    new-instance p5, Landroid/graphics/DashPathEffect;

    const/high16 v0, 0x40a00000    # 5.0f

    iget v1, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float/2addr v1, v0

    const/high16 v0, 0x40800000    # 4.0f

    iget v2, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float/2addr v2, v0

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v3, 0x0

    aput v1, v0, v3

    const/4 v1, 0x1

    aput v2, v0, v1

    const/4 v1, 0x0

    invoke-direct {p5, v0, v1}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    goto :goto_0

    :cond_0
    move-object p5, p4

    :goto_0
    invoke-virtual {p3, p5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    iget-object p3, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/baikal/offline/MainActivity$MapView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    return-void
.end method

.method sx(F)F
    .locals 2

    .line 181
    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    div-float/2addr p1, v0

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr p1, v0

    return p1
.end method

.method sy(F)F
    .locals 2

    .line 182
    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    sub-float/2addr v0, p1

    iget p1, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    div-float/2addr v0, p1

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method width(I)F
    .locals 0

    .line 217
    packed-switch p1, :pswitch_data_0

    const/high16 p1, 0x40000000    # 2.0f

    return p1

    :pswitch_0
    const p1, 0x40b33333    # 5.6f

    return p1

    :pswitch_1
    const p1, 0x4099999a    # 4.8f

    return p1

    :pswitch_2
    const p1, 0x40733333    # 3.8f

    return p1

    :pswitch_3
    const p1, 0x40333333    # 2.8f

    return p1

    :pswitch_4
    const p1, 0x3fcccccd    # 1.6f

    return p1

    :pswitch_5
    const p1, 0x3fe66666    # 1.8f

    return p1

    :pswitch_6
    const p1, 0x40133333    # 2.3f

    return p1

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method wx(F)F
    .locals 3

    .line 183
    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method wy(F)F
    .locals 3

    .line 184
    iget v0, p0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    invoke-virtual {p0}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float/2addr p1, v1

    sub-float/2addr v0, p1

    return v0
.end method
