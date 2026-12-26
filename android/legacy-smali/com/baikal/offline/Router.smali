.class final Lcom/baikal/offline/Router;
.super Ljava/lang/Object;
.source "Router.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/baikal/offline/Router$Q;,
        Lcom/baikal/offline/Router$Result;
    }
.end annotation


# instance fields
.field final flags:[B

.field final offset:[I

.field final speed:[B

.field final to:[I

.field final x:[I

.field final y:[I


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    const/high16 v2, 0x100000

    invoke-direct {v1, p1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 8
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p1

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    const/4 v2, 0x1

    if-lt p1, v2, :cond_3

    const v3, 0x4c4b40

    if-gt p1, v3, :cond_3

    if-lt v1, v2, :cond_3

    const v2, 0x1312d00

    if-gt v1, v2, :cond_3

    .line 9
    new-array v2, p1, [I

    iput-object v2, p0, Lcom/baikal/offline/Router;->x:[I

    new-array v2, p1, [I

    iput-object v2, p0, Lcom/baikal/offline/Router;->y:[I

    add-int/lit8 v2, p1, 0x1

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/baikal/offline/Router;->offset:[I

    new-array v2, v1, [I

    iput-object v2, p0, Lcom/baikal/offline/Router;->to:[I

    new-array v2, v1, [B

    iput-object v2, p0, Lcom/baikal/offline/Router;->flags:[B

    new-array v2, v1, [B

    iput-object v2, p0, Lcom/baikal/offline/Router;->speed:[B

    .line 10
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-lt v3, p1, :cond_2

    .line 11
    move v3, v2

    :goto_1
    if-le v3, p1, :cond_1

    .line 12
    nop

    :goto_2
    if-lt v2, v1, :cond_0

    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 13
    return-void

    .line 12
    :cond_0
    iget-object p1, p0, Lcom/baikal/offline/Router;->to:[I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    aput v3, p1, v2

    iget-object p1, p0, Lcom/baikal/offline/Router;->flags:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v3

    aput-byte v3, p1, v2

    iget-object p1, p0, Lcom/baikal/offline/Router;->speed:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v3

    aput-byte v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 11
    :cond_1
    iget-object v4, p0, Lcom/baikal/offline/Router;->offset:[I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 10
    :cond_2
    iget-object v4, p0, Lcom/baikal/offline/Router;->x:[I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    aput v5, v4, v3

    iget-object v4, p0, Lcom/baikal/offline/Router;->y:[I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 8
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Bad graph"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method heur(III)F
    .locals 3

    .line 34
    iget-object v0, p0, Lcom/baikal/offline/Router;->x:[I

    aget v0, v0, p1

    iget-object v1, p0, Lcom/baikal/offline/Router;->x:[I

    aget v1, v1, p2

    sub-int/2addr v0, v1

    int-to-double v0, v0

    iget-object v2, p0, Lcom/baikal/offline/Router;->y:[I

    aget p1, v2, p1

    iget-object v2, p0, Lcom/baikal/offline/Router;->y:[I

    aget p2, v2, p2

    sub-int/2addr p1, p2

    int-to-double p1, p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    double-to-float p1, p1

    const/high16 p2, 0x447a0000    # 1000.0f

    div-float/2addr p1, p2

    const/4 p2, 0x1

    if-ne p3, p2, :cond_0

    const/high16 p2, 0x40900000    # 4.5f

    goto :goto_0

    :cond_0
    const/high16 p2, 0x42c80000    # 100.0f

    :goto_0
    div-float/2addr p1, p2

    const/high16 p2, 0x42700000    # 60.0f

    mul-float/2addr p1, p2

    return p1
.end method

.method nearest(FFI)I
    .locals 11

    .line 14
    const/4 v0, -0x1

    const-wide v1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    const/4 v3, 0x0

    move v4, v0

    :goto_0
    iget-object v5, p0, Lcom/baikal/offline/Router;->x:[I

    array-length v5, v5

    if-lt v3, v5, :cond_1

    .line 17
    const-wide p1, 0x41612a8800000000L    # 9000000.0

    cmpg-double p1, v1, p1

    if-gtz p1, :cond_0

    move v0, v4

    :cond_0
    return v0

    .line 15
    :cond_1
    iget-object v5, p0, Lcom/baikal/offline/Router;->x:[I

    aget v5, v5, v3

    int-to-float v5, v5

    sub-float/2addr v5, p1

    float-to-double v5, v5

    iget-object v7, p0, Lcom/baikal/offline/Router;->x:[I

    aget v7, v7, v3

    int-to-float v7, v7

    sub-float/2addr v7, p1

    float-to-double v7, v7

    mul-double/2addr v5, v7

    iget-object v7, p0, Lcom/baikal/offline/Router;->y:[I

    aget v7, v7, v3

    int-to-float v7, v7

    sub-float/2addr v7, p2

    float-to-double v7, v7

    iget-object v9, p0, Lcom/baikal/offline/Router;->y:[I

    aget v9, v9, v3

    int-to-float v9, v9

    sub-float/2addr v9, p2

    float-to-double v9, v9

    mul-double/2addr v7, v9

    add-double/2addr v5, v7

    cmpl-double v7, v5, v1

    if-ltz v7, :cond_2

    goto :goto_2

    .line 16
    :cond_2
    iget-object v7, p0, Lcom/baikal/offline/Router;->offset:[I

    aget v7, v7, v3

    :goto_1
    iget-object v8, p0, Lcom/baikal/offline/Router;->offset:[I

    add-int/lit8 v9, v3, 0x1

    aget v8, v8, v9

    if-lt v7, v8, :cond_3

    goto :goto_2

    :cond_3
    iget-object v8, p0, Lcom/baikal/offline/Router;->flags:[B

    aget-byte v8, v8, v7

    and-int/2addr v8, p3

    if-eqz v8, :cond_4

    move v4, v3

    move-wide v1, v5

    .line 14
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 16
    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1
.end method

.method plan(FFFFI)Lcom/baikal/offline/Router$Result;
    .locals 17

    .line 21
    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-virtual {v0, v2, v3, v1}, Lcom/baikal/offline/Router;->nearest(FFI)I

    move-result v2

    move/from16 v3, p3

    move/from16 v4, p4

    invoke-virtual {v0, v3, v4, v1}, Lcom/baikal/offline/Router;->nearest(FFI)I

    move-result v3

    const/4 v4, 0x0

    if-ltz v2, :cond_e

    if-gez v3, :cond_0

    goto/16 :goto_b

    .line 22
    :cond_0
    iget-object v5, v0, Lcom/baikal/offline/Router;->x:[I

    array-length v5, v5

    new-array v5, v5, [F

    const/high16 v6, 0x7f800000    # Float.POSITIVE_INFINITY

    invoke-static {v5, v6}, Ljava/util/Arrays;->fill([FF)V

    iget-object v6, v0, Lcom/baikal/offline/Router;->x:[I

    array-length v6, v6

    new-array v6, v6, [I

    const/4 v7, -0x1

    invoke-static {v6, v7}, Ljava/util/Arrays;->fill([II)V

    .line 23
    iget-object v8, v0, Lcom/baikal/offline/Router;->x:[I

    array-length v8, v8

    new-array v8, v8, [Z

    new-instance v9, Ljava/util/PriorityQueue;

    invoke-direct {v9}, Ljava/util/PriorityQueue;-><init>()V

    const/4 v10, 0x0

    aput v10, v5, v2

    new-instance v11, Lcom/baikal/offline/Router$Q;

    invoke-virtual {v0, v2, v3, v1}, Lcom/baikal/offline/Router;->heur(III)F

    move-result v12

    invoke-direct {v11, v2, v12}, Lcom/baikal/offline/Router$Q;-><init>(IF)V

    invoke-virtual {v9, v11}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    .line 24
    nop

    :goto_0
    invoke-virtual {v9}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result v11

    const/high16 v12, 0x447a0000    # 1000.0f

    const/4 v13, 0x1

    if-eqz v11, :cond_1

    :goto_1
    goto :goto_2

    :cond_1
    invoke-virtual {v9}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/baikal/offline/Router$Q;

    iget v11, v11, Lcom/baikal/offline/Router$Q;->i:I

    aget-boolean v14, v8, v11

    if-eqz v14, :cond_2

    goto :goto_0

    :cond_2
    aput-boolean v13, v8, v11

    if-ne v11, v3, :cond_8

    goto :goto_1

    .line 29
    :goto_2
    aget-boolean v1, v8, v3

    if-nez v1, :cond_3

    return-object v4

    .line 30
    :cond_3
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    move v1, v3

    :goto_3
    if-ne v1, v7, :cond_4

    move v4, v10

    move-object/from16 p2, v14

    goto :goto_5

    :cond_4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    aget v4, v6, v1

    if-ltz v4, :cond_5

    iget-object v4, v0, Lcom/baikal/offline/Router;->x:[I

    aget v4, v4, v1

    iget-object v8, v0, Lcom/baikal/offline/Router;->x:[I

    aget v9, v6, v1

    aget v8, v8, v9

    sub-int/2addr v4, v8

    int-to-double v8, v4

    iget-object v4, v0, Lcom/baikal/offline/Router;->y:[I

    aget v4, v4, v1

    iget-object v11, v0, Lcom/baikal/offline/Router;->y:[I

    aget v15, v6, v1

    aget v11, v11, v15

    sub-int/2addr v4, v11

    move-object/from16 p2, v14

    int-to-double v13, v4

    invoke-static {v8, v9, v13, v14}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v4, v8

    div-float/2addr v4, v12

    add-float/2addr v10, v4

    goto :goto_4

    :cond_5
    move-object/from16 p2, v14

    :goto_4
    if-ne v1, v2, :cond_7

    move v4, v10

    .line 31
    :goto_5
    invoke-static/range {p2 .. p2}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    new-array v8, v1, [F

    const/4 v1, 0x0

    :goto_6
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_6

    .line 32
    new-instance v1, Lcom/baikal/offline/Router$Result;

    aget v2, v5, v3

    invoke-direct {v1, v8, v4, v2}, Lcom/baikal/offline/Router$Result;-><init>([FFF)V

    return-object v1

    .line 31
    :cond_6
    mul-int/lit8 v2, v1, 0x2

    iget-object v6, v0, Lcom/baikal/offline/Router;->x:[I

    move-object/from16 v13, p2

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aget v6, v6, v7

    int-to-float v6, v6

    aput v6, v8, v2

    const/4 v6, 0x1

    add-int/2addr v2, v6

    iget-object v6, v0, Lcom/baikal/offline/Router;->y:[I

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aget v6, v6, v7

    int-to-float v6, v6

    aput v6, v8, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 30
    :cond_7
    move-object/from16 v13, p2

    aget v1, v6, v1

    move-object v14, v13

    const/4 v13, 0x1

    goto/16 :goto_3

    .line 25
    :cond_8
    iget-object v13, v0, Lcom/baikal/offline/Router;->offset:[I

    aget v13, v13, v11

    :goto_7
    iget-object v14, v0, Lcom/baikal/offline/Router;->offset:[I

    add-int/lit8 v15, v11, 0x1

    aget v14, v14, v15

    if-lt v13, v14, :cond_9

    goto/16 :goto_0

    :cond_9
    iget-object v14, v0, Lcom/baikal/offline/Router;->flags:[B

    aget-byte v14, v14, v13

    and-int/2addr v14, v1

    if-nez v14, :cond_a

    :goto_8
    move-object v7, v5

    move v5, v12

    move/from16 v16, v13

    const/4 v10, 0x1

    goto :goto_a

    :cond_a
    iget-object v14, v0, Lcom/baikal/offline/Router;->to:[I

    aget v14, v14, v13

    aget-boolean v15, v8, v14

    if-eqz v15, :cond_b

    goto :goto_8

    .line 26
    :cond_b
    iget-object v15, v0, Lcom/baikal/offline/Router;->x:[I

    aget v15, v15, v11

    iget-object v7, v0, Lcom/baikal/offline/Router;->x:[I

    aget v7, v7, v14

    sub-int/2addr v15, v7

    move-object v7, v5

    int-to-double v4, v15

    iget-object v15, v0, Lcom/baikal/offline/Router;->y:[I

    aget v15, v15, v11

    iget-object v10, v0, Lcom/baikal/offline/Router;->y:[I

    aget v10, v10, v14

    sub-int/2addr v15, v10

    move/from16 v16, v13

    int-to-double v12, v15

    invoke-static {v4, v5, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    const/4 v10, 0x1

    if-ne v1, v10, :cond_c

    const/high16 v12, 0x40900000    # 4.5f

    goto :goto_9

    :cond_c
    iget-object v12, v0, Lcom/baikal/offline/Router;->speed:[B

    aget-byte v12, v12, v16

    and-int/lit16 v12, v12, 0xff

    int-to-float v12, v12

    :goto_9
    div-float/2addr v4, v12

    const/high16 v12, 0x42700000    # 60.0f

    mul-float/2addr v4, v12

    .line 27
    aget v12, v7, v11

    add-float/2addr v12, v4

    aget v13, v7, v14

    cmpg-float v12, v12, v13

    if-gez v12, :cond_d

    aget v12, v7, v11

    add-float/2addr v12, v4

    aput v12, v7, v14

    aput v11, v6, v14

    new-instance v4, Lcom/baikal/offline/Router$Q;

    aget v12, v7, v14

    invoke-virtual {v0, v14, v3, v1}, Lcom/baikal/offline/Router;->heur(III)F

    move-result v13

    add-float/2addr v12, v13

    invoke-direct {v4, v14, v12}, Lcom/baikal/offline/Router$Q;-><init>(IF)V

    invoke-virtual {v9, v4}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    .line 25
    :cond_d
    :goto_a
    add-int/lit8 v13, v16, 0x1

    move v12, v5

    move-object v5, v7

    const/4 v4, 0x0

    const/4 v7, -0x1

    const/4 v10, 0x0

    goto :goto_7

    .line 21
    :cond_e
    :goto_b
    const/4 v1, 0x0

    return-object v1
.end method
