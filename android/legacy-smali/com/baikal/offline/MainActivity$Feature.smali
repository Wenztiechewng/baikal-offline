.class Lcom/baikal/offline/MainActivity$Feature;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/baikal/offline/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Feature"
.end annotation


# instance fields
.field en:Ljava/lang/String;

.field kind:I

.field labelX:F

.field labelY:F

.field p:Landroid/graphics/Path;

.field ru:Ljava/lang/String;

.field zh:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 7

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/baikal/offline/MainActivity$Feature;->kind:I

    iput-object p2, p0, Lcom/baikal/offline/MainActivity$Feature;->ru:Ljava/lang/String;

    iput-object p3, p0, Lcom/baikal/offline/MainActivity$Feature;->en:Ljava/lang/String;

    iput-object p4, p0, Lcom/baikal/offline/MainActivity$Feature;->zh:Ljava/lang/String;

    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    iput-object p2, p0, Lcom/baikal/offline/MainActivity$Feature;->p:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/baikal/offline/MainActivity$Feature;->p:Landroid/graphics/Path;

    sget-object p3, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {p2, p3}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    invoke-static {p5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    sget-object p3, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p3

    const/4 p4, 0x0

    move p5, p4

    :goto_0
    if-lt p5, p3, :cond_0

    return-void

    :cond_0
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    move v1, p4

    :goto_1
    if-lt v1, v0, :cond_2

    const/4 v0, 0x4

    if-gt p1, v0, :cond_1

    iget-object v0, p0, Lcom/baikal/offline/MainActivity$Feature;->p:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    :cond_1
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    iget-object v4, p0, Lcom/baikal/offline/MainActivity$Feature;->p:Landroid/graphics/Path;

    int-to-float v5, v2

    int-to-float v6, v3

    if-nez v1, :cond_3

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    :cond_3
    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2
    if-nez p5, :cond_4

    div-int/lit8 v4, v0, 0x2

    if-ne v1, v4, :cond_4

    int-to-float v2, v2

    iput v2, p0, Lcom/baikal/offline/MainActivity$Feature;->labelX:F

    int-to-float v2, v3

    iput v2, p0, Lcom/baikal/offline/MainActivity$Feature;->labelY:F

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method
