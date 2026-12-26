.class Lcom/baikal/offline/MainActivity$Layer;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/baikal/offline/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Layer"
.end annotation


# instance fields
.field error:Ljava/lang/String;

.field f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/baikal/offline/MainActivity$Feature;",
            ">;"
        }
    .end annotation
.end field

.field mpp:F

.field p:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/baikal/offline/MainActivity$Poi;",
            ">;"
        }
    .end annotation
.end field

.field x0:F

.field x1:F

.field y0:F

.field y1:F


# direct methods
.method constructor <init>()V
    .locals 1

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity$Layer;->f:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/baikal/offline/MainActivity$Layer;->p:Ljava/util/ArrayList;

    const-string v0, ""

    iput-object v0, p0, Lcom/baikal/offline/MainActivity$Layer;->error:Ljava/lang/String;

    return-void
.end method
